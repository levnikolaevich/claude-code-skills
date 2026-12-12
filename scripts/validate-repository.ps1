[CmdletBinding()]
param(
    [string] $RepositoryRoot = (Split-Path -Parent $PSScriptRoot),
    [switch] $SyncDerived
)

$ErrorActionPreference = "Stop"
$repositoryRoot = (Resolve-Path -LiteralPath $RepositoryRoot).Path
$agentPluginsSchema = "https://agent-plugins.org/schemas/1.0.0/plugin.schema.json"

function Assert-Condition {
    param(
        [Parameter(Mandatory)] [bool] $Condition,
        [Parameter(Mandatory)] [string] $Message
    )

    if (-not $Condition) {
        throw $Message
    }
}

function Assert-SequenceEqual {
    param(
        [Parameter(Mandatory)] [object[]] $Actual,
        [Parameter(Mandatory)] [object[]] $Expected,
        [Parameter(Mandatory)] [string] $Message
    )

    Assert-Condition (($Actual -join "|") -ceq ($Expected -join "|")) $Message
}

Push-Location $repositoryRoot
try {
    $claudeCatalog = Get-Content -LiteralPath ".claude-plugin/marketplace.json" -Raw | ConvertFrom-Json
    $codexCatalog = Get-Content -LiteralPath ".agents/plugins/marketplace.json" -Raw | ConvertFrom-Json
    $repositoryMetadata = Get-Content -LiteralPath '.github/repository-metadata.json' -Raw | ConvertFrom-Json
    # Prepare projections in memory. Validation is read-only unless explicitly asked to sync.
    $nl = "`n"
    $updates = [ordered]@{}
    $catalog = [Collections.Generic.List[string]]::new()
    if ($SyncDerived) { $claudeCatalog.description = $repositoryMetadata.description }
    Assert-Condition ($codexCatalog.name -ceq $claudeCatalog.name) 'Marketplace identifiers differ.'
    $claudeNames = @($claudeCatalog.plugins.name)
    $codexNames = @($codexCatalog.plugins.name)
    Assert-SequenceEqual $codexNames $claudeNames "Claude and Codex plugin names or order differ."

    $pluginDirectories = @(Get-ChildItem -LiteralPath "plugins" -Directory | Sort-Object Name)
    Assert-SequenceEqual @($pluginDirectories.Name) @($claudeNames | Sort-Object) "Catalog and plugin directories differ."
    foreach ($pluginDirectory in $pluginDirectories) {
        $executableHooks = @([IO.Directory]::EnumerateFileSystemEntries($pluginDirectory.FullName, '*', [IO.SearchOption]::AllDirectories) | Where-Object { [IO.Path]::GetFileName($_) -cin @('hooks', 'hooks.json') })
        Assert-Condition ($executableHooks.Count -eq 0) "Skill plugin $($pluginDirectory.Name) must not ship hooks or mods: $($executableHooks[0])"
    }

    $codexEntries = @{}
    foreach ($entry in $codexCatalog.plugins) {
        $codexEntries[$entry.name] = $entry
    }

    $skillNames = [Collections.Generic.HashSet[string]]::new([StringComparer]::Ordinal)
    $skillMetadata = @{}
    $templatePath = Join-Path $repositoryRoot 'SKILL_TEMPLATE.md'
    Assert-Condition (Test-Path -LiteralPath $templatePath -PathType Leaf) 'Missing canonical SKILL_TEMPLATE.md.'
    $templateText = [IO.File]::ReadAllText($templatePath).Replace("`r`n", "`n")
    $contractPattern = '(?s)\*\*Execution contract:\*\*.*?(?=\n## Tool Routing)'
    $selfCheckPattern = '(?s)## Self-Check\n.*?(?=\n## Output Contract)'
    $reportPattern = '(?s)## Output Contract\n.*?(?=\*\*Skill-specific evidence:\*\*)'
    $commonBlocks = [ordered]@{}
    foreach ($pattern in $contractPattern, $selfCheckPattern, $reportPattern) {
        $matchesFound = [regex]::Matches($templateText, $pattern)
        Assert-Condition ($matchesFound.Count -eq 1) 'Skill template must define each common contract block once.'
        $commonBlocks[$pattern] = $matchesFound[0].Value
    }
    $sharedRulePattern = '(?m)^- \[ \] \*\*(?<key>[^*]+):\*\*[^\n]*'
    $sharedRules = @{}
    foreach ($rule in [regex]::Matches($templateText, $sharedRulePattern)) {
        $sharedRules[$rule.Groups['key'].Value] = $rule.Value
    }
    Assert-Condition ($sharedRules.ContainsKey('Test value and boundary')) 'Skill template is missing the product-test policy.'

    for ($pluginIndex = 0; $pluginIndex -lt $claudeCatalog.plugins.Count; $pluginIndex++) {
        $entry = $claudeCatalog.plugins[$pluginIndex]
        Assert-Condition ($entry.source -ceq "./plugins/$($entry.name)") "Non-canonical plugin source for $($entry.name)."
        $pluginRoot = Join-Path $repositoryRoot ($entry.source -replace "^\./", "")
        $portableManifestPath = Join-Path $pluginRoot "plugin.json"
        $hostManifestPath = Join-Path $pluginRoot ".codex-plugin/plugin.json"

        foreach ($manifestPath in @($portableManifestPath, $hostManifestPath)) {
            Assert-Condition (Test-Path -LiteralPath $manifestPath -PathType Leaf) "Missing manifest for $($entry.name): $manifestPath"
        }

        $portableManifest = Get-Content -LiteralPath $portableManifestPath -Raw | ConvertFrom-Json
        $portableFields = @($portableManifest.PSObject.Properties.Name)
        Assert-Condition ($portableFields.Count -eq 2 -and $portableFields -contains '$schema' -and $portableFields -contains 'name') "Portable manifest for $($entry.name) must contain exactly `$schema and name."
        Assert-Condition ($portableManifest.'$schema' -ceq $agentPluginsSchema) "Unsupported Agent Plugins schema for $($entry.name)."
        Assert-Condition ($portableManifest.name -ceq $entry.name -and $portableManifest.name -ceq (Split-Path $pluginRoot -Leaf)) "Portable manifest, catalog, and directory names differ for $($entry.name)."
        Assert-Condition ($portableManifest.name.Length -le 64 -and $portableManifest.name -cmatch '^[a-z0-9](?:[a-z0-9.-]*[a-z0-9])?$' -and $portableManifest.name -cnotmatch '(--|\.\.)') "Portable plugin name violates Agent Plugins v1 for $($entry.name)."

        $hostManifest = Get-Content -LiteralPath $hostManifestPath -Raw | ConvertFrom-Json
        Assert-Condition ($hostManifest.name -ceq $portableManifest.name) "Host and portable manifest names differ for $($entry.name)."
        if ($SyncDerived) {
            $entry.description = $hostManifest.description
            $hostManifest.homepage = $repositoryMetadata.homepage
            $hostManifest.interface.longDescription = $hostManifest.description
            $updates[$hostManifestPath] = ($hostManifest | ConvertTo-Json -Depth 20) + $nl
        }
        Assert-Condition ($hostManifest.homepage -ceq $repositoryMetadata.homepage) "Plugin homepage differs from repository metadata for $($entry.name)."
        Assert-Condition ($hostManifest.description -ceq $entry.description) "Manifest description differs for $($entry.name)."
        Assert-Condition ($hostManifest.version -cmatch '^\d+\.\d+\.\d+$') "Manifest version is not SemVer for $($entry.name)."
        Assert-Condition ($hostManifest.skills -ceq './skills/') "Host skill path must be ./skills/ for $($entry.name)."
        foreach ($field in @("license", "homepage", "repository")) {
            Assert-Condition (-not [string]::IsNullOrWhiteSpace($hostManifest.$field)) "Missing $field for $($entry.name)."
        }

        $interface = $hostManifest.interface
        Assert-Condition ($interface.longDescription -ceq $hostManifest.description) "Host longDescription differs from canonical description for $($entry.name)."
        Assert-Condition (-not [string]::IsNullOrWhiteSpace($interface.displayName) -and $interface.displayName.Length -le 30) "displayName must contain at most 30 characters for $($entry.name)."
        Assert-Condition (-not [string]::IsNullOrWhiteSpace($interface.shortDescription) -and $interface.shortDescription.Length -le 30) "shortDescription must contain at most 30 characters for $($entry.name)."
        Assert-Condition (@($interface.defaultPrompt).Count -le 3) "defaultPrompt must contain at most three prompts for $($entry.name)."

        $codexEntry = $codexEntries[$entry.name]
        Assert-Condition ($null -ne $codexEntry) "Missing Codex catalog entry for $($entry.name)."
        Assert-Condition ($codexEntry.source.source -ceq 'local' -and $codexEntry.source.path -ceq $entry.source) "Codex and Claude source paths differ for $($entry.name)."

        $catalog.Add("### $($interface.displayName)$nl$nl$($hostManifest.description)$nl$nl| Index | Skill | Purpose |$nl|---:|---|---|")
        $expectedLeadingIndex = [string]($pluginIndex + 1)
        $skillIds = [Collections.Generic.List[string]]::new()
        $skillsRoot = Join-Path $pluginRoot "skills"
        foreach ($skillDirectory in Get-ChildItem -LiteralPath $skillsRoot -Directory | Sort-Object Name) {
            $skillPath = Join-Path $skillDirectory.FullName "SKILL.md"
            Assert-Condition (Test-Path -LiteralPath $skillPath -PathType Leaf) "Missing SKILL.md in $($skillDirectory.Name)."

            $skillText = [IO.File]::ReadAllText($skillPath).Replace("`r`n", "`n")
            foreach ($pattern in $commonBlocks.Keys) {
                $block = [regex]::Matches($skillText, $pattern)
                Assert-Condition ($block.Count -eq 1) "$skillPath must define each common block once."
                if ($block[0].Value -cne $commonBlocks[$pattern]) {
                    Assert-Condition $SyncDerived.IsPresent "$skillPath common contract, self-check, or report differs from SKILL_TEMPLATE.md."
                    $skillText = $skillText.Remove($block[0].Index, $block[0].Length).Insert($block[0].Index, $commonBlocks[$pattern])
                    $updates[$skillPath] = $skillText
                }
            }
            $lines = $skillText.TrimEnd([char]10).Split([char]10)
            Assert-Condition ($lines.Count -le 200) "$($skillDirectory.Name) has $($lines.Count) lines; maximum is 200."
            Assert-Condition ($lines.Count -gt 3 -and $lines[0] -ceq '---' -and $lines[3] -ceq '---') "$($skillDirectory.Name) frontmatter must contain only name and description."

            $name = ($lines[1] -replace '^name:\s*', '').Trim('"')
            $description = ($lines[2] -replace '^description:\s*', '').Trim('"')
            Assert-Condition ($name -ceq $skillDirectory.Name) "Folder and frontmatter names differ for $($skillDirectory.Name)."
            Assert-Condition ($lines[1] -cmatch '^name:\s+' -and $lines[2] -cmatch '^description:\s+' -and -not [string]::IsNullOrWhiteSpace($description)) "Missing name or description for $skillPath."
            Assert-Condition ($description.Length -le 200) "$name description exceeds 200 characters."
            Assert-Condition ($skillNames.Add($name)) "Duplicate skill name: $name."
            $nameMatch = [regex]::Match($name, '^ln-(\d)([1-9])-[a-z0-9-]+$')
            Assert-Condition $nameMatch.Success "Invalid indexed skill name: $name."
            Assert-Condition ($nameMatch.Groups[1].Value -ceq $expectedLeadingIndex) "$name is assigned to the wrong plugin family."

            $title = [regex]::Match($skillText, '(?m)^# (.+)$').Groups[1].Value
            Assert-Condition (-not [string]::IsNullOrWhiteSpace($title)) "Missing skill title: $name"
            $skillMetadata[$name] = @{ Plugin = $entry.name; Text = $skillText; Path = $skillPath }
            $workflow = [regex]::Match($skillText, '(?s)## Checklist\n(.*?)(?=\n## (?:Verdict|Self-Check))')
            Assert-Condition ($workflow.Success -and $workflow.Groups[1].Value -cmatch '(?m)^- \[ \] ') "$name has no domain checklist."

            $goalPosition = $skillText.IndexOf('**Goal:**')
            $contractPosition = $skillText.IndexOf('**Execution contract:**')
            $routingPosition = $skillText.IndexOf('## Tool Routing')
            Assert-Condition ($goalPosition -ge 0 -and $contractPosition -gt $goalPosition -and $routingPosition -gt $contractPosition) "$name must define Goal and Execution contract before Tool Routing."
            $seenRules = [Collections.Generic.HashSet[string]]::new([StringComparer]::Ordinal)
            foreach ($rule in [regex]::Matches($skillText, $sharedRulePattern)) {
                $key = $rule.Groups['key'].Value
                if (-not $sharedRules.ContainsKey($key)) { continue }
                Assert-Condition ($seenRules.Add($key)) "$name duplicates shared rule: $key."
                Assert-Condition ($rule.Value -ceq $sharedRules[$key]) "$name shared rule differs from SKILL_TEMPLATE.md: $key."
                Assert-Condition ($rule.Index -ge $workflow.Index -and $rule.Index -lt ($workflow.Index + $workflow.Length)) "$name shared rule is outside its domain checklist: $key."
            }

            foreach ($link in [regex]::Matches($skillText, '\[[^\]]+\]\(([^)]+)\)')) {
                $target = $link.Groups[1].Value
                if ($target -match '^[a-zA-Z][a-zA-Z0-9+.-]*:' -or $target.StartsWith('#')) { continue }
                $localTarget = ($target -split '#')[0]
                $resolvedTarget = [IO.Path]::GetFullPath((Join-Path $skillDirectory.FullName $localTarget))
                Assert-Condition ($resolvedTarget.StartsWith($skillDirectory.FullName + [IO.Path]::DirectorySeparatorChar, [StringComparison]::OrdinalIgnoreCase)) "$name reference must stay inside its standalone skill: $target"
                Assert-Condition (Test-Path -LiteralPath $resolvedTarget -PathType Leaf) "$name has a missing local reference: $target"
            }

            $skillId = $nameMatch.Groups[1].Value + $nameMatch.Groups[2].Value
            Assert-Condition (-not $skillIds.Contains($skillId)) "Duplicate skill index: $skillId."
            $skillIds.Add($skillId)
            $relativeSkillPath = [IO.Path]::GetRelativePath($repositoryRoot, $skillPath).Replace('\', '/')
            $catalog.Add("| $skillId | [$title]($relativeSkillPath) | $description |")
        }
        $catalog.Add('')
        Assert-Condition ($skillIds.Count -ge 1 -and $skillIds.Count -le 9) "Plugin must contain one to nine indexed skills: $($entry.name)."
    }

    foreach ($metadata in $skillMetadata.Values) {
        $path = $metadata.Path
        $text = $metadata.Text
        foreach ($reference in [regex]::Matches($text, '\bln-\d{2}-[a-z0-9]+(?:-[a-z0-9]+)*\b')) {
            Assert-Condition ($skillNames.Contains($reference.Value)) "Unknown skill reference in ${path}: $($reference.Value)"
        }
    }

    $vocabularySection = [regex]::Match($templateText, '(?s)\n## Verdict vocabulary\n(.*?)\n## ').Groups[1].Value
    $verdictVocabulary = @([regex]::Matches($vocabularySection, '`([A-Z][A-Z_]+)[ `]') | ForEach-Object { $_.Groups[1].Value })
    Assert-Condition ($verdictVocabulary.Count -gt 0) 'Skill template is missing the verdict vocabulary.'
    $evalCaseCount = 0
    foreach ($pluginName in $claudeNames) {
        $pluginSkills = @($skillMetadata.Keys | Where-Object { $skillMetadata[$_].Plugin -ceq $pluginName })
        $coveredSkills = [Collections.Generic.HashSet[string]]::new([StringComparer]::Ordinal)
        $evalRoot = Join-Path $repositoryRoot "plugins/$pluginName/evals"
        $caseDirectories = if (Test-Path -LiteralPath $evalRoot -PathType Container) { @(Get-ChildItem -LiteralPath $evalRoot -Directory | Where-Object Name -cne 'results' | Sort-Object Name) } else { @() }
        foreach ($caseDirectory in $caseDirectories) {
            $caseId = "$pluginName/$($caseDirectory.Name)"
            $promptPath = Join-Path $caseDirectory.FullName 'prompt.md'
            $firedPath = Join-Path $caseDirectory.FullName 'graders/skill-fired.md'
            Assert-Condition ((Test-Path -LiteralPath $promptPath -PathType Leaf) -and (Test-Path -LiteralPath $firedPath -PathType Leaf)) "Eval case $caseId needs prompt.md and graders/skill-fired.md."
            $prompt = [IO.File]::ReadAllText($promptPath).Replace("`r`n", "`n")
            $invoked = [regex]::Match($prompt, '(?s)\A---\n.*?\n---\n\s*Use the (ln-\d{2}-[a-z0-9-]+) skill\.').Groups[1].Value
            $firedText = [IO.File]::ReadAllText($firedPath)
            $fired = [regex]::Match($firedText, 'ln-\d{2}-[a-z0-9-]+').Value
            $tags = [regex]::Match($prompt, '(?m)^tags:\s*\[([^\]]*)\]').Groups[1].Value -split ',' | ForEach-Object { $_.Trim() }
            $discovery = $tags -ccontains 'discovery'
            $negative = $tags -ccontains 'negative'
            Assert-Condition (-not $negative -or $discovery) "Eval case $caseId negative selection requires discovery."
            if ($discovery) {
                $body = [regex]::Replace($prompt, '(?s)\A---\n.*?\n---\n', '')
                Assert-Condition ($body -cnotmatch 'ln-\d{2}-[a-z0-9-]+' -and $pluginSkills -ccontains $fired) "Discovery case $caseId must use natural wording and grade a skill of its plugin."
                if ($negative) {
                    Assert-Condition ($firedText -match '(?m)^min:\s*0\s*$' -and $firedText -match '(?m)^max:\s*0\s*$') "Negative discovery case $caseId must forbid skill activation."
                } else {
                    Assert-Condition ($firedText -notmatch '(?m)^(?:min|max):\s*0\s*$') "Positive discovery case $caseId must require skill activation."
                }
                Assert-Condition (@(Get-ChildItem -LiteralPath (Join-Path $caseDirectory.FullName 'graders') -Filter '*.md' | Where-Object Name -notin @('skill-fired.md', 'verdict.md')).Count -gt 0) "Discovery case $caseId needs an observable outcome grader."
                $invoked = $fired
            } else {
                Assert-Condition ($invoked -ceq $fired -and $pluginSkills -ccontains $invoked) "Eval case $caseId must invoke and grade the same skill of its plugin."
            }
            $verdictPath = Join-Path $caseDirectory.FullName 'graders/verdict.md'
            $verdictPattern = if (Test-Path -LiteralPath $verdictPath -PathType Leaf) { [regex]::Match([IO.File]::ReadAllText($verdictPath), "(?m)^pattern:\s*'Result:(.*)'\s*$").Groups[1].Value } else { '' }
            $verdictTokens = @([regex]::Matches($verdictPattern, '\b[A-Z][A-Z_]+\b') | ForEach-Object { $_.Value })
            Assert-Condition ($negative -or $verdictTokens.Count -gt 0) "Eval case $caseId needs graders/verdict.md matching the Result verdict token."
            $invokedText = $skillMetadata[$invoked].Text
            foreach ($token in $verdictTokens) {
                Assert-Condition ($verdictVocabulary -ccontains $token -and $invokedText.Contains("``$token")) "Eval case $caseId verdict grader token $token is not a shared vocabulary verdict of $invoked."
            }
            $expectedOutcome = [regex]::Match($prompt, '(?m)^expected_outcome:\s*(.+)$').Groups[1].Value
            foreach ($expectedVerdict in [regex]::Matches($expectedOutcome, '\b(?:[Rr]esult|verdict)(?:\s+is)?\s+([A-Z][A-Z_]+)\b')) {
                $token = $expectedVerdict.Groups[1].Value
                Assert-Condition ($verdictTokens -ccontains $token) "Eval case $caseId expected_outcome verdict $token differs from its verdict grader."
            }
            if (-not $discovery) { [void] $coveredSkills.Add($invoked) }
            $evalCaseCount++
        }
        foreach ($skill in $pluginSkills) {
            Assert-Condition ($coveredSkills.Contains($skill)) "$skill has no eval case."
        }
    }

    $readme = [IO.File]::ReadAllText((Join-Path $repositoryRoot 'README.md')).Replace("`r`n", "`n")
    $section = [regex]::Matches($readme, '(?ms)(?<=^<!-- catalog:start -->\n).*?(?=^<!-- catalog:end -->$)')
    Assert-Condition ($section.Count -eq 1) 'Expected a single marked README catalog.'
    Assert-Condition ([regex]::Matches($readme, '<!-- catalog:(start|end) -->').Count -eq 2) 'Expected a single marked README catalog.'
    $expected = $catalog -join $nl
    $outside = $readme.Remove($section[0].Index, $section[0].Length)
    Assert-Condition ($outside -cnotmatch 'plugins/[^/)]+/skills/[^/)]+/SKILL\.md') 'Keep README skill entries inside the catalog.'
    if ($section[0].Value -cne $expected) {
        Assert-Condition $SyncDerived.IsPresent 'README catalog differs from canonical plugins or skills.'
        $readme = $readme.Remove($section[0].Index, $section[0].Length).Insert($section[0].Index, $expected)
        $updates['README.md'] = $readme
    }
    if ($SyncDerived) {
        $updates['.claude-plugin/marketplace.json'] = ($claudeCatalog | ConvertTo-Json -Depth 20) + $nl
    }

    $documentationPaths = @('README.md', 'AGENTS.md', 'CLAUDE.md', 'SKILL_TEMPLATE.md','templates/user-instructions/README.md','templates/user-instructions/AGENTS.md') + @(Get-ChildItem -LiteralPath 'docs' -Filter '*.md' -File | ForEach-Object { $_.FullName })
    foreach ($documentationPath in $documentationPaths) {
        $document = Get-Item -LiteralPath $documentationPath
        $text = if ($documentationPath -eq 'README.md') { $readme } else { [IO.File]::ReadAllText($document.FullName) }
        foreach ($link in [regex]::Matches($text, '\[[^\]]+\]\(([^)]+)\)')) {
            $target = $link.Groups[1].Value
            if ($target -match '^[a-zA-Z][a-zA-Z0-9+.-]*:' -or $target.StartsWith('#')) { continue }
            $localTarget = ($target -split '#')[0]
            Assert-Condition (Test-Path -LiteralPath (Join-Path $document.DirectoryName $localTarget) -PathType Leaf) "Missing documentation link in $($document.Name): $target"
        }
    }
    Assert-Condition ($repositoryMetadata.description.Length -gt 0 -and $repositoryMetadata.description.Length -le 350) 'Invalid repository description.'
    Assert-Condition ($claudeCatalog.description -ceq $repositoryMetadata.description) 'Marketplace description differs from repository metadata.'
    Assert-Condition ($readme.Contains($repositoryMetadata.homepage)) 'Repository homepage differs from README.'
    Assert-Condition ($repositoryMetadata.topics.Count -ge 1 -and $repositoryMetadata.topics.Count -le 20) 'Repository must have one to twenty discovery topics.'
    Assert-Condition (@($repositoryMetadata.topics | Sort-Object -Unique).Count -eq $repositoryMetadata.topics.Count) 'Duplicate repository topic.'
    foreach ($topic in $repositoryMetadata.topics) {
        Assert-Condition ($topic -cmatch '^[a-z0-9-]{1,50}$') "Invalid repository topic: $topic"
    }

    foreach ($path in $updates.Keys) {
        $file = Get-Item -LiteralPath $path
        $content = $updates[$path].Replace("`r`n", "`n")
        if ([IO.File]::ReadAllText($file.FullName) -cne $content) {
            [IO.File]::WriteAllText($file.FullName, $content)
            Write-Host "Synced $path"
        }
    }
    Write-Host "Validated $($claudeNames.Count) plugins, $($skillNames.Count) standalone skills, $evalCaseCount eval cases, both catalogs, README, and repository metadata."
} finally {
    Pop-Location
}

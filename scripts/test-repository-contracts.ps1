[CmdletBinding()]
param()

$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
$validator = Join-Path $PSScriptRoot 'validate-repository.ps1'
$temp = [IO.Path]::GetTempPath()
$fixture = Join-Path $temp ("claude-code-skills-contracts-" + [guid]::NewGuid().ToString('N'))

function Assert-Rejection([string] $Expected) {
    try { & $validator -RepositoryRoot $fixture *> $null }
    catch {
        if (-not $_.Exception.Message.Contains($Expected)) { throw "Expected '$Expected', got: $($_.Exception.Message)" }
        return
    }
    throw "Validator accepted a broken fixture. Expected '$Expected'."
}

# Restore only the files changed for this case. No full-tree scan between cases.
function Test-InvalidEdit([string[]] $Paths, [string] $Expected, [scriptblock] $Edit) {
    $original = @{}
    try {
        foreach ($relative in $Paths) {
            $file = Join-Path $fixture $relative
            $original[$file] = [IO.File]::ReadAllText($file)
            $changed = & $Edit $original[$file]
            if ($changed -ceq $original[$file]) { throw "Fixture did not change $relative." }
            [IO.File]::WriteAllText($file, $changed)
        }
        Assert-Rejection $Expected
    } finally {
        foreach ($file in $original.Keys) { [IO.File]::WriteAllText($file, $original[$file]) }
    }
}

try {
    [void][IO.Directory]::CreateDirectory($fixture)
    foreach ($path in @('plugins', '.claude-plugin', '.agents', 'docs', 'templates', '.github', 'scripts', 'README.md', 'SKILL_TEMPLATE.md', 'AGENTS.md', 'CLAUDE.md', 'LICENSE')) {
        Copy-Item -LiteralPath (Join-Path $root $path) -Destination $fixture -Recurse -Force -Exclude 'results'
    }
    # Withhold the only explicit operations case for one skill, leaving its sibling in place.
    $caseRoot = Join-Path $fixture 'plugins/operations-suite/evals'
    $case = Get-ChildItem -LiteralPath $caseRoot -Directory -Filter 'ln-71-*' | Select-Object -First 1
    if (-not $case -or $case.Parent.FullName -ne $caseRoot -or $case.LinkType) { throw 'Unexpected coverage fixture.' }
    Rename-Item -LiteralPath $case.FullName -NewName 'results'
    try { Assert-Rejection 'has no eval case' } finally { Rename-Item -LiteralPath (Join-Path $caseRoot 'results') -NewName $case.Name }
    & $validator -RepositoryRoot $fixture *> $null

    $implementation = 'plugins/implementation-suite/skills/ln-41-surgical-change-implementer/SKILL.md'
    $adapter = 'plugins/product-discovery-suite/.codex-plugin/plugin.json'
    $claude = '.claude-plugin/marketplace.json'
    $codex = '.agents/plugins/marketplace.json'
    $pricing = 'plugins/implementation-suite/evals/ln-41-small-fix'
    $foundation = 'plugins/engineering-foundation-suite/evals'
    $discovery = "$foundation/ln-92-discover-container"

    Test-InvalidEdit $implementation 'has no domain checklist' {
        [regex]::Replace($args[0], '(?s)## Checklist\r?\n.*?(?=\r?\n## Self-Check)', "## Checklist`n")
    }
    Test-InvalidEdit $implementation 'differs from SKILL_TEMPLATE.md' {
        $args[0].Replace('**Execution contract:**', '**Execution contract:** Divergence.')
    }
    Test-InvalidEdit $implementation 'Unknown skill reference' { $args[0] + 'ln-00-missing-skill' }
    Test-InvalidEdit $implementation 'differs from SKILL_TEMPLATE.md' { $args[0] -creplace '(?m)^4\. \*\*Verification:.*\n', '' }
    Test-InvalidEdit @($claude, $codex) 'wrong plugin family' {
        $data = $args[0] | ConvertFrom-Json
        $data.plugins[0], $data.plugins[1] = $data.plugins[1], $data.plugins[0]
        $data | ConvertTo-Json -Depth 20
    }
    Test-InvalidEdit 'README.md' 'README catalog differs' { $args[0].Replace('](plugins/', ' changed](plugins/') }
    Test-InvalidEdit $adapter 'Plugin homepage differs' { $args[0] -replace '"homepage":\s*"', '"homepage": "wrong-' }
    Test-InvalidEdit $adapter 'Host longDescription differs' { $args[0] -replace '"longDescription":\s*"', '"longDescription": "wrong-' }
    Test-InvalidEdit $claude 'Marketplace description differs' {
        $data = $args[0] | ConvertFrom-Json
        $data.description = 'Stale description.'
        $data | ConvertTo-Json -Depth 20
    }
    foreach ($rule in 'Test value and boundary', 'Engineering enforcement') {
        Test-InvalidEdit $implementation "shared rule differs from SKILL_TEMPLATE.md: $rule" {
            $marker = '**' + $rule + ':**'
            $args[0].Replace($marker, "$marker Weakened.")
        }
    }
    Test-InvalidEdit $implementation 'shared rule is outside its domain checklist' {
        $line = [regex]::Match($args[0], '(?m)^- \[ \] \*\*Test value and boundary:\*\*[^\r\n]*').Value
        $args[0].Replace($line, '') + "`n$line`n"
    }
    Test-InvalidEdit "$pricing/prompt.md" 'must invoke and grade the same skill' {
        $args[0].Replace('ln-41-surgical-change-implementer', 'ln-42-dependency-upgrader')
    }
    Test-InvalidEdit "$pricing/graders/verdict.md" 'is not a shared vocabulary verdict' { $args[0].Replace('DELIVERED', 'SHIPPED') }
    Test-InvalidEdit 'plugins/architecture-suite/evals/ln-25-stale-diagram-element/prompt.md' 'expected_outcome verdict READY differs' {
        $args[0].Replace('Result INCOMPLETE', 'Result READY')
    }
    Test-InvalidEdit "$discovery/prompt.md" 'must use natural wording' { $args[0] + 'Use the ln-92-container-engineer skill.' }
    Test-InvalidEdit "$foundation/ln-92-discovery-unrelated-copy/graders/skill-fired.md" 'must forbid skill activation' { $args[0].Replace('max: 0', 'max: 1') }
    Test-InvalidEdit "$discovery/graders/skill-fired.md" 'must require skill activation' { $args[0] + "`nmin: 0`n" }
    Test-InvalidEdit 'docs/token-efficiency.md' 'Missing documentation link' { $args[0] + '[Missing evidence](missing-evidence.md)' }

    # Change authoritative inputs and check propagation, including preservation of domain text.
    $source = Join-Path $fixture $adapter
    $manifest = Get-Content -LiteralPath $source -Raw | ConvertFrom-Json
    $manifest.description = 'Distinct fixture description.'
    $manifest | ConvertTo-Json -Depth 20 | Set-Content -LiteralPath $source
    $skill = Join-Path $fixture $implementation
    $saved = [IO.File]::ReadAllText($skill)
    [IO.File]::WriteAllText($skill, $saved.Replace('**Execution contract:**', '**Execution contract:** Stale.'))
    & $validator -RepositoryRoot $fixture -SyncDerived *> $null
    if ([IO.File]::ReadAllText($skill) -cne $saved) { throw 'Synchronization lost domain text or failed to repair the shared block.' }
    foreach ($path in $claude, 'README.md', $adapter) {
        if (-not [IO.File]::ReadAllText((Join-Path $fixture $path)).Contains($manifest.description)) { throw "Missing projection in $path." }
    }
    & $validator -RepositoryRoot $fixture *> $null

    $hooks = Join-Path $fixture 'plugins/implementation-suite/hooks'
    [void][IO.Directory]::CreateDirectory($hooks)
    [IO.File]::WriteAllText((Join-Path $hooks 'hooks.json'), '{}')
    Assert-Rejection 'must not ship hooks or mods'
    Write-Host 'Repository contracts and derived content checks passed.'
} finally {
    if (Test-Path -LiteralPath $fixture) {
        $resolved = (Resolve-Path -LiteralPath $fixture).Path
        if ([IO.Path]::GetDirectoryName($resolved) -ne [IO.Path]::TrimEndingDirectorySeparator($temp)) { throw 'Unexpected fixture path.' }
        Remove-Item -LiteralPath $resolved -Recurse -Force
    }
}

[CmdletBinding(DefaultParameterSetName='Record')]
param(
    [Parameter(Mandatory, ParameterSetName='Record')] [string[]] $CaseDirectory,
    [Parameter(ParameterSetName='Record')] [ValidateSet('plugin', 'repository')] [string] $CatalogScope = 'plugin',
    [Parameter(Mandatory, ParameterSetName='Check')] [switch] $CheckResults
)

# Both recording and freshness checks derive inputs from the checkout, never from paths in a report.
$ErrorActionPreference = 'Stop'
$repositoryRoot = Split-Path -Parent $PSScriptRoot
if ($CheckResults) {
    $recorded = [Console]::In.ReadToEnd() | ConvertFrom-Json -AsHashtable
    $CaseDirectory = @(Get-ChildItem -Path "$repositoryRoot/plugins/*/evals/*" -Directory |
        Where-Object { $_.Name -ne 'results' -and $recorded.Contains($_.Name) } | ForEach-Object FullName)
}

$provenance = [ordered]@{}
$inputs = [Collections.Generic.HashSet[string]]::new([StringComparer]::Ordinal)
foreach ($directory in $CaseDirectory) {
    $case = Get-Item -LiteralPath $directory
    $plugin = $case.Parent.Parent
    $skill = [regex]::Match([IO.File]::ReadAllText((Join-Path $directory 'graders/skill-fired.md')), 'ln-\d{2}-[a-z0-9-]+').Value
    if (-not $skill) { throw "Eval case $($case.Name) does not name its skill in graders/skill-fired.md." }
    $scope = if ($CheckResults) { $recorded[$case.Name].scope } else { $CatalogScope }
    $promptText = [IO.File]::ReadAllText((Join-Path $directory 'prompt.md'))
    $skills = if ($scope -eq 'repository') {
        Get-ChildItem -Path "$repositoryRoot/plugins/*/skills/*" -Directory
    } elseif ($promptText -match '(?m)^tags:\s*\[[^\]]*\bdiscovery\b') {
        Get-ChildItem -LiteralPath (Join-Path $plugin.FullName 'skills') -Directory
    } else { Get-Item -LiteralPath (Join-Path $plugin.FullName "skills/$skill") }

    $files = [ordered]@{}
    foreach ($folder in @($case) + @($skills)) {
        foreach ($item in Get-ChildItem -LiteralPath $folder.FullName -Recurse -File) {
            $path = [IO.Path]::GetRelativePath($repositoryRoot, $item.FullName).Replace('\', '/')
            if ($path -match '/evals/[^/]+/results/') { continue }
            [void]$inputs.Add($path)
            $files[$path] = $null
        }
    }
    $provenance[$case.Name] = [ordered]@{ plugin = $plugin.Name; skill = $skill; files = $files }
}

# Hash shared candidates once across the batch.
$byPath = @{}
if ($inputs.Count) {
    $paths = @($inputs | Sort-Object -CaseSensitive)
    $hashes = @($paths | git -C $repositoryRoot hash-object --stdin-paths)
    if ($LASTEXITCODE -ne 0 -or $hashes.Count -ne $paths.Count) { throw 'git hash-object returned incomplete evidence.' }
    for ($i = 0; $i -lt $paths.Count; $i++) { $byPath[$paths[$i]] = $hashes[$i].Trim() }
}

$current = [Collections.Generic.List[string]]::new()
foreach ($name in $provenance.Keys) {
    $files = $provenance[$name].files
    if ($CheckResults) {
        $prior = $recorded[$name].files
        if ($prior -isnot [Collections.IDictionary] -or $prior.Count -ne $files.Count) { continue }
        $matchesAll = $true
        foreach ($path in $files.Keys) {
            if ($prior[$path] -cne $byPath[$path]) { $matchesAll = $false; break }
        }
        if ($matchesAll) { $current.Add($name) }
    } else {
        foreach ($path in @($files.Keys)) { $files[$path] = $byPath[$path] }
    }
}
if ($CheckResults) { ConvertTo-Json -InputObject $current -Compress }
else { $provenance | ConvertTo-Json -Depth 5 }

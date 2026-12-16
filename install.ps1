param(
    [switch]$Force
)

$ErrorActionPreference = 'Stop'

$repoRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
$sourceRoot = Join-Path $repoRoot 'skills'
$targetRoot = Join-Path $HOME '.copilot\skills'

New-Item -ItemType Directory -Path $targetRoot -Force | Out-Null

foreach ($skillDir in Get-ChildItem -Path $sourceRoot -Directory) {
    $linkPath = Join-Path $targetRoot $skillDir.Name

    if (Test-Path -LiteralPath $linkPath) {
        $existing = Get-Item -LiteralPath $linkPath -Force
        if ($existing.LinkType -in @('Junction', 'SymbolicLink')) {
            $existing.Delete()
        }
        elseif ($Force) {
            Remove-Item -LiteralPath $linkPath -Recurse -Force
        }
        else {
            Write-Warning "Skipping '$($skillDir.Name)': '$linkPath' already exists as a regular directory. Re-run with -Force to replace it."
            continue
        }
    }

    New-Item -ItemType Junction -Path $linkPath -Target $skillDir.FullName | Out-Null
    Write-Host "Linked $($skillDir.Name) -> $($skillDir.FullName)"
}

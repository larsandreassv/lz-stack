$ErrorActionPreference = 'Stop'
$target = Join-Path $HOME '.copilot\skills'
New-Item -ItemType Directory -Path $target -Force | Out-Null

foreach ($dir in Get-ChildItem (Join-Path $PSScriptRoot 'skills') -Directory) {
    $link = Join-Path $target $dir.Name
    if (Test-Path -LiteralPath $link) {
        $item = Get-Item -LiteralPath $link -Force
        if ($item.LinkType -notin @('Junction', 'SymbolicLink')) {
            Write-Warning "Skipping $($dir.Name): $link already exists"
            continue
        }
        $item.Delete()
    }
    New-Item -ItemType Junction -Path $link -Target $dir.FullName | Out-Null
    Write-Host "Linked $($dir.Name)"
}

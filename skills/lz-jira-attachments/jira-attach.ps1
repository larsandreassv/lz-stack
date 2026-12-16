#requires -Version 5.1
<#
.SYNOPSIS
  Uploads files to a Jira issue and prints a Markdown link for each attachment.
.EXAMPLE
  .\jira-attach.ps1 -Issue PROJ-123 -Path .\before.png, .\after.mp4
#>
param(
    [Parameter(Mandatory)][string]$Issue,
    [Parameter(Mandatory)][string[]]$Path,
    [string]$SiteUrl = $env:JIRA_SITE_URL,
    # Scoped API tokens only work through the Atlassian API gateway. Set JIRA_CLOUD_ID (or pass -CloudId) when using a scoped token.
    [string]$CloudId = $env:JIRA_CLOUD_ID,
    [string]$ApiBase
)

$ErrorActionPreference = 'Stop'

if (-not $env:JIRA_EMAIL -or -not $env:JIRA_API_TOKEN) {
    throw "Set JIRA_EMAIL and JIRA_API_TOKEN. See $PSScriptRoot\SETUP.md."
}

if (-not $SiteUrl) {
    throw "Set JIRA_SITE_URL (e.g. https://your-site.atlassian.net) or pass -SiteUrl. See $PSScriptRoot\SETUP.md."
}

$SiteUrl = $SiteUrl.TrimEnd('/')

if (-not $ApiBase) {
    if ($CloudId) {
        $ApiBase = "https://api.atlassian.com/ex/jira/$CloudId"
    } else {
        $ApiBase = $SiteUrl
    }
}

$ApiBase = $ApiBase.TrimEnd('/')
$auth = 'Basic ' + [Convert]::ToBase64String([Text.Encoding]::UTF8.GetBytes("$($env:JIRA_EMAIL):$($env:JIRA_API_TOKEN)"))

foreach ($p in $Path) {
    $file = Resolve-Path -LiteralPath $p | Select-Object -ExpandProperty ProviderPath
    $out = & curl.exe -sS --fail-with-body -X POST "$ApiBase/rest/api/3/issue/$Issue/attachments" `
        -H "Authorization: $auth" -H 'X-Atlassian-Token: no-check' -H 'Accept: application/json' `
        -F "file=@`"$file`""
    if ($LASTEXITCODE -ne 0) { throw "Upload of '$file' failed: $out" }
    foreach ($a in @($out | ConvertFrom-Json)) {
        "[$($a.filename)]($SiteUrl/rest/api/3/attachment/content/$($a.id))"
    }
}

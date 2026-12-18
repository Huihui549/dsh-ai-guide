param(
    [Parameter(Mandatory=$true)][string]$LogFile,
    [Parameter(Mandatory=$true)][string]$Phase,
    [Parameter(Mandatory=$true)][string]$Decision,
    [Parameter(Mandatory=$true)][string]$Why,
    [Parameter(Mandatory=$true)][string]$Evidence,
    [Parameter(Mandatory=$true)][string]$Result
)

$ErrorActionPreference = 'Stop'

function Clean-Cell([string]$value) {
    $v = $value -replace "[`t`r`n]+", ' '
    $v = $v.Trim()
    if ($v -match '^[=+\-@]') { $v = "'" + $v }
    return $v
}

$dir = Split-Path -Parent $LogFile
if ($dir -and -not (Test-Path -LiteralPath $dir)) {
    New-Item -ItemType Directory -Path $dir -Force | Out-Null
}
if (-not (Test-Path -LiteralPath $LogFile)) {
    $header = "ts`tphase`tdecision`twhy`tevidence`tresult"
    Set-Content -LiteralPath $LogFile -Value $header -Encoding UTF8
}

$ts = (Get-Date).ToUniversalTime().ToString('yyyy-MM-ddTHH:mm:ssZ')
$row = @($ts, (Clean-Cell $Phase), (Clean-Cell $Decision), (Clean-Cell $Why), (Clean-Cell $Evidence), (Clean-Cell $Result)) -join "`t"
Add-Content -LiteralPath $LogFile -Value $row -Encoding UTF8

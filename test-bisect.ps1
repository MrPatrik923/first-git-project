$ErrorActionPreference = 'Stop'
$target = Join-Path $PSScriptRoot 'bisect-demo.txt'

if (-not (Test-Path -LiteralPath $target)) {
    Write-Output 'TEST: BAD - file not found'
    exit 1
}

$content = Get-Content -LiteralPath $target -Raw

if ($content -match '(?m)^status=OK\r?$') {
    Write-Output 'TEST: GOOD - status=OK'
    exit 0
}

Write-Output 'TEST: BAD - expected status=OK'
exit 1
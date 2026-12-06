# Build chestlock datapack -> chestlock-26.1.2.zip
$root = Split-Path -Parent $MyInvocation.MyCommand.Path
$zip = Join-Path $root "chestlock-26.1.2.zip"
if (Test-Path -LiteralPath $zip) { Remove-Item -LiteralPath $zip -Force }

$py = (Get-Command python -ErrorAction SilentlyContinue).Source
if (-not $py) { $py = (Get-Command py -ErrorAction SilentlyContinue).Source }
if ($py) {
    & $py (Join-Path $root "tools\check_datapack.py")
    if ($LASTEXITCODE -ne 0) { Write-Host "check failed, abort" -ForegroundColor Red; exit 1 }
} else {
    Write-Host "python not found, skip check" -ForegroundColor Yellow
}

Compress-Archive -Path (Join-Path $root "pack.mcmeta"), (Join-Path $root "data") -DestinationPath $zip
$kb = [math]::Round((Get-Item -LiteralPath $zip).Length / 1KB, 1)
Write-Host "built: $zip ($kb KB)" -ForegroundColor Green

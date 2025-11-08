# Restart Cosmic Server to reload NX cache from database
Write-Host "=== RESTARTING COSMIC SERVER ===" -ForegroundColor Cyan

# Find and kill existing Cosmic/Java processes
Write-Host "`nStopping existing Cosmic server processes..." -ForegroundColor Yellow
Get-Process | Where-Object {$_.ProcessName -like "*java*" -and $_.MainWindowTitle -like "*Cosmic*"} | Stop-Process -Force -ErrorAction SilentlyContinue
Get-Process | Where-Object {$_.Path -like "*mapestory*"} | Stop-Process -Force -ErrorAction SilentlyContinue

Start-Sleep -Seconds 2

Write-Host "Processes stopped." -ForegroundColor Green

Write-Host "`n⚠️  To start the server again:" -ForegroundColor Magenta
Write-Host "  cd g:\mapestory\backup-zips\Cosmic-master" -ForegroundColor White
Write-Host "  .\launch.bat" -ForegroundColor White

Write-Host "`n✅ Server processes terminated!" -ForegroundColor Green
Write-Host "NX cache will be refreshed on next server start." -ForegroundColor Cyan

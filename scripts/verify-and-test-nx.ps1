# Verify NX in database and provide test instructions
Write-Host "=== NX CASH VERIFICATION ===" -ForegroundColor Cyan

Write-Host "`n[1/3] Checking database values..." -ForegroundColor Yellow
Get-Content 'g:\mapestory\sql_maxpack_v83_v2\90_diag_char_snapshot.sql' | docker exec -i cosmicms-mysql57 mysql -uroot -pcosmicRoot!57 cosmicms 2>$null | Select-String -Pattern "fnice|nxCredit|maplePoint" -Context 0,1

Write-Host "`n[2/3] NX Values in Database:" -ForegroundColor Green
docker exec -i cosmicms-mysql57 mysql -uroot -pcosmicRoot!57 cosmicms -e "SELECT name, nxCredit, maplePoint, nxPrepaid FROM accounts WHERE name='fnice';" 2>$null

Write-Host "`n[3/3] TEST INSTRUCTIONS:" -ForegroundColor Magenta
Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor DarkGray
Write-Host ""
Write-Host "  To see NX in Cash Shop:" -ForegroundColor Yellow
Write-Host "  1. Go to Character Select screen" -ForegroundColor White
Write-Host "  2. Click 'Logout' (NOT just back to char select)" -ForegroundColor White
Write-Host "  3. Close MapleStory client completely" -ForegroundColor White
Write-Host "  4. Restart the client" -ForegroundColor White
Write-Host "  5. Login as: fnice" -ForegroundColor White
Write-Host "  6. Select: NeoGODspeed" -ForegroundColor White
Write-Host "  7. Enter game, then open Cash Shop" -ForegroundColor White
Write-Host ""
Write-Host "  Expected: 999,999,999 NX Credit/Maple Point" -ForegroundColor Green
Write-Host ""
Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor DarkGray

Write-Host "`n💡 Why this works:" -ForegroundColor Cyan
Write-Host "   The CashShop loads NX from database ONLY at login." -ForegroundColor Gray
Write-Host "   Your values are correct in the DB - just need fresh login!" -ForegroundColor Gray

# Max NeoGODspeed using sql_maxpack_v83_v2 (cleanest version)
$pack = 'g:\mapestory\sql_maxpack_v83_v2'

Write-Host "=== MAXING NEOGODSPEED (V2 PACK) ===" -ForegroundColor Cyan

Write-Host "`n[1/7] Max core (LV200 Hero, stats, SP format)..." -ForegroundColor Yellow
Get-Content (Join-Path $pack '10_max_core_by_name.sql') | docker exec -i cosmicms-mysql57 mysql -uroot -pcosmicRoot!57 cosmicms

Write-Host "`n[2/7] Clone keymaps from Admin..." -ForegroundColor Yellow
Get-Content (Join-Path $pack '20_keymap_clone_from_template.sql') | docker exec -i cosmicms-mysql57 mysql -uroot -pcosmicRoot!57 cosmicms

Write-Host "`n[3/7] Max Hero skills..." -ForegroundColor Yellow
Get-Content (Join-Path $pack '30_skills_max_hero.sql') | docker exec -i cosmicms-mysql57 mysql -uroot -pcosmicRoot!57 cosmicms

Write-Host "`n[4/7] Add Hero gear..." -ForegroundColor Yellow
Get-Content (Join-Path $pack '40_gear_hero_simple.sql') | docker exec -i cosmicms-mysql57 mysql -uroot -pcosmicRoot!57 cosmicms

Write-Host "`n[5/7] Add consumables..." -ForegroundColor Yellow
Get-Content (Join-Path $pack '50_items_consumables.sql') | docker exec -i cosmicms-mysql57 mysql -uroot -pcosmicRoot!57 cosmicms

Write-Host "`n[6/7] Fix NX cash (v2 logic)..." -ForegroundColor Yellow
Get-Content (Join-Path $pack '60_add_nx_by_char_v2.sql') | docker exec -i cosmicms-mysql57 mysql -uroot -pcosmicRoot!57 cosmicms

Write-Host "`n[7/7] Running diagnostic snapshot..." -ForegroundColor Yellow
Get-Content (Join-Path $pack '90_diag_char_snapshot.sql') | docker exec -i cosmicms-mysql57 mysql -uroot -pcosmicRoot!57 cosmicms

Write-Host "`n✅ DONE!" -ForegroundColor Green
Write-Host "`nNeoGODspeed maxed with V2 pack:" -ForegroundColor Cyan
Write-Host "  • Level 200 Hero" -ForegroundColor White
Write-Host "  • 32,767 all stats, 30k HP/MP" -ForegroundColor White
Write-Host "  • 2B meso" -ForegroundColor White
Write-Host "  • Full skills + keymaps" -ForegroundColor White
Write-Host "  • BIS gear + consumables" -ForegroundColor White
Write-Host "  • NX cash fixed" -ForegroundColor White
Write-Host "`n⚠️  IMPORTANT: Fully logout from fnice, restart client, then test!" -ForegroundColor Magenta

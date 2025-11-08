# Documentation Index - CosmicMS Character Maxing Project ✅

**Project Status:** COMPLETE AND WORKING  
**Last Updated:** November 8, 2025

---

## 📚 **Documentation Structure**

### 🚀 **Start Here**
- **[README.md](../README.md)** - Project overview, quick start, features list
  - What the project does
  - Quick one-command setup
  - Project structure
  - Success criteria

### 📖 **Complete Guides**
1. **[COMPLETE_SETUP_GUIDE.md](COMPLETE_SETUP_GUIDE.md)** - Full setup from scratch
   - Prerequisites
   - Step-by-step installation
   - Complete workflow
   - Troubleshooting for every issue
   - **Best for:** New users setting up for first time

2. **[PROJECT_SUMMARY.md](PROJECT_SUMMARY.md)** - All challenges and solutions
   - 6 major challenges solved
   - Technical details for each
   - Investigation process
   - Final verified results
   - **Best for:** Understanding how everything works

### 🔧 **Specialized Topics**
3. **[NX_CASH_SHOP_FIX.md](NX_CASH_SHOP_FIX.md)** - NX Cash deep dive
   - Root cause analysis (CashShop.java)
   - Cache lifecycle explanation
   - Why server restart ISN'T needed
   - Complete troubleshooting steps
   - **Best for:** NX Cash showing 0 in game

4. **[sql_maxpack_v83_v2/README.md](../sql_maxpack_v83_v2/README.md)** - SQL scripts reference
   - Complete script-by-script documentation
   - Schema details for each table
   - Configuration options
   - Troubleshooting per script
   - **Best for:** Customizing SQL scripts

### 📋 **This Document**
5. **[INDEX.md](INDEX.md)** - This file
   - Documentation roadmap
   - Quick reference links
   - **Best for:** Finding the right document

---

## 🎯 **Find What You Need**

### I Want To...

#### Max a Character (Quick)
→ **[README.md](../README.md)** - Quick Start section
```powershell
cd g:\mapestory\scripts
.\max-neogodspeed-v2.ps1
```

#### Understand All The Challenges
→ **[PROJECT_SUMMARY.md](PROJECT_SUMMARY.md)**
- 6 challenges documented
- Root causes explained
- Solutions with code

#### Fix NX Showing 0 in Cash Shop
→ **[NX_CASH_SHOP_FIX.md](NX_CASH_SHOP_FIX.md)**
- Complete troubleshooting
- Cache explanation
- Step-by-step fix

#### Customize SQL Scripts
→ **[sql_maxpack_v83_v2/README.md](../sql_maxpack_v83_v2/README.md)**
- Edit `@CHAR_NAME` variables
- Modify stats/items
- Add different job classes

#### Troubleshoot Crashes
→ **[COMPLETE_SETUP_GUIDE.md](COMPLETE_SETUP_GUIDE.md)** - Troubleshooting section
- Keymap crash → Run `20_keymap_clone_from_template.sql`
- SP string crash → Check `sp` column format
- Equipment errors → Verify schema columns

#### Verify Everything Works
→ **[sql_maxpack_v83_v2/README.md](../sql_maxpack_v83_v2/README.md)** - Verification section
```powershell
.\verify-and-test-nx.ps1
.\run-sql.ps1 -File '..\sql_maxpack_v83_v2\90_diag_char_snapshot.sql'
```

---

## 📊 **Document Comparison**

| Document | Length | Depth | Best For |
|----------|--------|-------|----------|
| README.md | Short | Overview | Quick reference |
| COMPLETE_SETUP_GUIDE.md | Long | Deep | First-time setup |
| PROJECT_SUMMARY.md | Long | Deep | Understanding internals |
| NX_CASH_SHOP_FIX.md | Medium | Deep | NX troubleshooting |
| sql_maxpack_v83_v2/README.md | Long | Deep | SQL customization |
| INDEX.md | Short | Overview | Finding docs |

---

## 🗂️ **File Locations**

### Documentation
```
g:\mapestory\docs\
├── INDEX.md                      ← This file
├── COMPLETE_SETUP_GUIDE.md       ← Full setup guide
├── PROJECT_SUMMARY.md            ← All challenges & solutions
└── NX_CASH_SHOP_FIX.md           ← NX troubleshooting
```

### SQL Scripts
```
g:\mapestory\sql_maxpack_v83_v2\
├── README.md                     ← SQL reference
├── 00_schema_check.sql
├── 10_max_core_by_name.sql
├── 20_keymap_clone_from_template.sql
├── 30_skills_max_hero.sql
├── 40_gear_hero_simple.sql
├── 50_items_consumables.sql
├── 60_add_nx_by_char_v2.sql
└── 90_diag_char_snapshot.sql
```

### PowerShell Scripts
```
g:\mapestory\scripts\
├── max-neogodspeed-v2.ps1        ← One-command maxing
├── verify-and-test-nx.ps1        ← NX verification
├── run-sql.ps1                   ← SQL execution helper
└── restart-cosmic-server.ps1     ← Server management
```

---

## 🔍 **Quick Reference**

### Essential Commands
```powershell
# Max character (all 7 steps)
cd g:\mapestory\scripts
.\max-neogodspeed-v2.ps1

# Verify NX values in database
.\verify-and-test-nx.ps1

# Run any SQL script
.\run-sql.ps1 -File '..\sql_maxpack_v83_v2\90_diag_char_snapshot.sql'

# MySQL direct access
docker exec -it cosmicms-mysql57 mysql -uroot -pcosmicRoot!57 cosmicms
```

### Key Values
- **MySQL Container:** cosmicms-mysql57
- **Database:** cosmicms
- **Root Password:** cosmicRoot!57
- **Max Stats:** 32,767
- **Max HP/MP:** 30,000
- **Max Meso:** 2,000,000,000
- **Max NX:** 999,999,999

### Test Character
- **Name:** NeoGODspeed
- **ID:** 76
- **Account:** fnice (ID 3)
- **Job:** 112 (Hero)
- **Level:** 200

---

## 📝 **Memories Saved**

### Project Overview
1. **CosmicMS Character Maxing - Complete Working Project**
   - Full project summary
   - All features working
   - Quick start guide

### Individual Challenges
2. **Keymap Crash Prevention**
   - 0 keymaps = instant crash
   - Solution: Clone 40 from template

3. **SP String Format**
   - Must be exactly 10 zeros
   - Solution: `0,0,0,0,0,0,0,0,0,0`

4. **Equipment Schema Columns**
   - `vicious` not `vicioushammers`
   - Solution: Use correct column names

5. **Item Schema giftFrom**
   - Missing column = INSERT failure
   - Solution: Include all 12 columns

6. **MySQL 5.7 Compatibility**
   - No SIGNAL/DO in plain SQL
   - Solution: Use SET/SELECT/CASE

7. **NX Cash Shop Cache**
   - Database updates don't show
   - Solution: Client logout/restart

### Automation
8. **PowerShell Automation and Docker**
   - Docker SQL execution patterns
   - Automation best practices
   - No interactive prompts

---

## ✅ **Completeness Checklist**

### Documentation
- [x] README.md - Project overview
- [x] COMPLETE_SETUP_GUIDE.md - Full setup guide
- [x] PROJECT_SUMMARY.md - All challenges documented
- [x] NX_CASH_SHOP_FIX.md - NX troubleshooting
- [x] sql_maxpack_v83_v2/README.md - SQL reference
- [x] INDEX.md - This navigation guide

### SQL Scripts
- [x] 00_schema_check.sql - Schema verification
- [x] 10_max_core_by_name.sql - Core stats
- [x] 20_keymap_clone_from_template.sql - Crash fix
- [x] 30_skills_max_hero.sql - Skills
- [x] 40_gear_hero_simple.sql - Equipment
- [x] 50_items_consumables.sql - Consumables
- [x] 60_add_nx_by_char_v2.sql - NX Cash
- [x] 90_diag_char_snapshot.sql - Verification

### PowerShell Scripts
- [x] max-neogodspeed-v2.ps1 - Complete automation
- [x] verify-and-test-nx.ps1 - NX verification
- [x] run-sql.ps1 - SQL helper
- [x] restart-cosmic-server.ps1 - Server management

### Memories
- [x] Project complete summary
- [x] All 6 challenges documented
- [x] PowerShell automation patterns
- [x] All tagged for future retrieval

---

## 🎉 **Project Complete**

**All documentation complete.**  
**All scripts working.**  
**All challenges solved.**  
**All memories saved.**

**Status:** ✅ COMPLETE AND WORKING

**Last Updated:** November 8, 2025  
**Tested On:** CosmicMS/HeavenMS v83 + MySQL 5.7.44

---

## 🚀 **Where To Go From Here**

### For New Users
1. Read **[README.md](../README.md)** for overview
2. Follow **[COMPLETE_SETUP_GUIDE.md](COMPLETE_SETUP_GUIDE.md)** for setup
3. Run `max-neogodspeed-v2.ps1` to max a character
4. Test in-game following the guide

### For Troubleshooting
1. Check **[COMPLETE_SETUP_GUIDE.md](COMPLETE_SETUP_GUIDE.md)** Troubleshooting section
2. For NX issues, see **[NX_CASH_SHOP_FIX.md](NX_CASH_SHOP_FIX.md)**
3. Run `90_diag_char_snapshot.sql` to verify data

### For Customization
1. Read **[sql_maxpack_v83_v2/README.md](../sql_maxpack_v83_v2/README.md)**
2. Edit `@CHAR_NAME` in SQL files
3. Modify stats/items as needed
4. Test on non-critical character first

### For Deep Understanding
1. Read **[PROJECT_SUMMARY.md](PROJECT_SUMMARY.md)**
2. Review each challenge and solution
3. Examine SQL script internals
4. Check saved memories for details

---

**Happy character maxing!** 🎮✨

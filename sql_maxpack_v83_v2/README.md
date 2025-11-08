# SQL MaxPack v83 v2 - CosmicMS/HeavenMS Complete Character Maxing ✅

**Status:** COMPLETE AND WORKING  
**Last Tested:** November 8, 2025  
**Server:** CosmicMS/HeavenMS v83  
**MySQL:** 5.7.44 (Docker)

## Overview
Tested and verified toolkit for maxing characters on CosmicMS/HeavenMS v83 private servers. All scripts use **only** the actual schema columns confirmed working in MySQL 5.7.

**This pack solves 6 major challenges:**
1. ✅ Keymap crash (0 keymaps = instant crash)
2. ✅ SP string format (must be exactly 10 zeros)
3. ✅ Equipment schema (`vicious` not `vicioushammers`)
4. ✅ Item schema (`giftFrom` column required)
5. ✅ MySQL 5.7 compatibility (no SIGNAL/DO statements)
6. ✅ NX Cash Shop cache (client logout/restart only)

## ✅ What's Included

### Core Scripts (Run in Order)
```
10_max_core_by_name.sql        → Level 200, 32767 stats, 30k HP/MP, 2B meso
20_keymap_clone_from_template.sql → 40 keyboard bindings (fixes crash)
30_skills_max_hero.sql         → 23 maxed Hero skills
40_gear_hero_simple.sql        → BIS equipment (weapon, armor, accessories)
50_items_consumables.sql       → 30k+ potions, Onyx Apples, etc.
60_add_nx_by_char_v2.sql       → 999,999,999 NX Cash & Maple Points ✅
90_diag_char_snapshot.sql      → Verification and diagnostics
```

### Utility Scripts
```
00_schema_check.sql            → Quick DESCRIBE of core tables
```

---

## 🚀 Quick Start

### Option 1: All-in-One (Recommended)
```powershell
cd g:\mapestory\scripts
.\max-neogodspeed-v2.ps1
```

This runs all 7 steps automatically:
1. Max core stats
2. Clone keymaps
3. Max Hero skills
4. Add BIS gear
5. Add consumables
6. **Add 999M+ NX Cash** ✅
7. Verify results

### Option 2: Manual (Step-by-Step)
```powershell
cd g:\mapestory\scripts

# Edit character name in each SQL file first!
# Change: SET @CHAR_NAME := 'NeoGODspeed';

.\run-sql.ps1 -File '..\sql_maxpack_v83_v2\10_max_core_by_name.sql'
.\run-sql.ps1 -File '..\sql_maxpack_v83_v2\20_keymap_clone_from_template.sql'
.\run-sql.ps1 -File '..\sql_maxpack_v83_v2\30_skills_max_hero.sql'
.\run-sql.ps1 -File '..\sql_maxpack_v83_v2\40_gear_hero_simple.sql'
.\run-sql.ps1 -File '..\sql_maxpack_v83_v2\50_items_consumables.sql'
.\run-sql.ps1 -File '..\sql_maxpack_v83_v2\60_add_nx_by_char_v2.sql'  # ← CRITICAL!
.\run-sql.ps1 -File '..\sql_maxpack_v83_v2\90_diag_char_snapshot.sql'
```

---

## 💡 CRITICAL: NX Cash Shop Fix

### Why NX Needs Special Handling
The Cash Shop loads NX values **only at login**. The values are cached per session.

**After running `60_add_nx_by_char_v2.sql`, you MUST:**
1. **Logout** completely from the account (not just character select!)
2. **Close** MapleStory client completely
3. **Wait 3 seconds**
4. **Restart** the client
5. **Login** → Select character → **Open Cash Shop**

**Result:** Cash Shop displays 999,999,999 NX Credit & Maple Points ✅

**No server restart needed!** The CashShop object reloads from database each login.

---

## 📋 Script Details

### 10_max_core_by_name.sql
**Purpose:** Turn existing character into maxed Level 200 Hero

**What It Does:**
- Level 200, Job 112 (Hero)
- STR/DEX/INT/LUK: 32767
- HP/MP: 30000/30000
- Meso: 2,000,000,000
- GM Level: 6
- Map: Henesys (100000000)
- SP String: `0,0,0,0,0,0,0,0,0,0` (correct 10-group format)

**Configure:**
```sql
SET @CHAR_NAME := 'YourCharacterName';
SET @JOB_ID    := 112;  -- Hero
SET @GM_LEVEL  := 6;
```

---

### 20_keymap_clone_from_template.sql
**Purpose:** Fix the "0 keymap rows = crash on start" issue

**What It Does:**
- Deletes any existing keymaps for target character
- Copies 40 working keyboard bindings from Admin (character ID 1)

**Configure:**
```sql
SET @CHAR_NAME     := 'YourCharacterName';
SET @TEMPLATE_NAME := 'Admin';  -- Source of keymaps
```

**Why This Matters:** Characters with 0 keymaps crash when clicking "Start"

---

### 30_skills_max_hero.sql
**Purpose:** Add complete maxed Hero skill set

**What It Does:**
- Beginner skills (Recovery, Nimble Feet, etc.)
- Warrior 1st/2nd/3rd job skills
- Hero 4th job skills (Power Stance, Enrage, Maple Warrior, etc.)
- Total: 23 skills at max/master levels

**Configure:**
```sql
SET @CHAR_NAME := 'YourCharacterName';
```

**Uses:** `INSERT IGNORE` to prevent duplicates

---

### 40_gear_hero_simple.sql
**Purpose:** Equip character with BIS Hero gear

**What It Does:**
- Weapon: 1-handed sword with 180 WATK
- Hat, Overall, Shoes, Gloves, Cape
- All equipment has bonus stats (STR, DEX, HP, defense)
- Locked equipment (won't drop on death)

**Schema Used:**
```sql
inventoryitems: type, characterid, accountid, itemid, 
                inventorytype, position, quantity, owner, 
                petid, flag, expiration, giftFrom

inventoryequipment: inventoryitemid, upgradeslots, level,
                    str, dex, int, luk, hp, mp, watk, matk,
                    wdef, mdef, acc, avoid, hands, speed, jump,
                    locked, vicious, itemlevel, itemexp, ringid
```

**Note:** Uses actual column names (`vicious`, not `vicioushammers`)

---

### 50_items_consumables.sql
**Purpose:** Fill inventory with consumables

**What It Does:**
- 30,000 Power Elixirs (2000005)
- 30,000 Ginger Ales (2000006)
- 1,000 Onyx Apples (2022179)
- Teleport Rocks, Owl of Minerva, APR/wheels

**All items:** `inventorytype = 2` (USE tab)

---

### 60_add_nx_by_char_v2.sql ✅
**Purpose:** Add 999,999,999 NX Cash & Maple Points

**What It Does:**
```sql
1. Finds accountid from character name
2. Updates accounts table:
   - nxCredit: 999,999,999
   - maplePoint: 999,999,999
   - nxPrepaid: 0
3. Returns verification row
```

**Configure:**
```sql
SET @CHAR_NAME := 'YourCharacterName';
SET @NXC       := 999999999;  -- NX Credit
SET @MP        := 999999999;  -- Maple Points
SET @PRE       := 0;          -- NX Prepaid
```

**CRITICAL:** See "NX Cash Shop Fix" section above for testing steps!

**Verified Working:** Cash Shop displays correct values after client logout/restart

---

### 90_diag_char_snapshot.sql
**Purpose:** Verify character data and counts

**What It Shows:**
- Character core stats (id, name, level, job, stats, SP string, map)
- Counts: keymaps, skills, items
- Useful for debugging crashes or missing data

**Expected Output:**
```
id: 76
name: NeoGODspeed
level: 200
job: 112
str/dex/int/luk: 32767
hp/mp: 30000
sp: 0,0,0,0,0,0,0,0,0,0
keymaps: 40
skills: 23
items: 31
```

---

## 🎯 Complete Success Checklist

After running `max-neogodspeed-v2.ps1`:

**Database:**
- [ ] Character level = 200
- [ ] Job = 112 (Hero)
- [ ] All stats = 32767
- [ ] HP/MP = 30000
- [ ] SP string = `0,0,0,0,0,0,0,0,0,0`
- [ ] Keymaps = 40
- [ ] Skills = 23
- [ ] Items = 31
- [ ] Account NX Credit = 999,999,999 ✅
- [ ] Account Maple Point = 999,999,999 ✅

**In-Game (After Logout/Restart):**
- [ ] Character loads into Henesys
- [ ] No crash on "Start"
- [ ] Skills appear in skill window
- [ ] Equipment is equipped
- [ ] Potions in USE tab
- [ ] Cash Shop shows 999M+ NX ✅

---

## 🔧 Troubleshooting

### Character crashes on "Start"
**Check:** `sp` column format
```powershell
.\run-sql.ps1 -File '..\sql_maxpack_v83_v2\90_diag_char_snapshot.sql'
```
Should show: `sp: 0,0,0,0,0,0,0,0,0,0` (exactly 10 zeros)

**Check:** Keymap count
```
keymaps: 40
```
If 0, run `20_keymap_clone_from_template.sql` again

---

### NX Cash shows 0 in Cash Shop
**Cause:** CashShop object cached old values

**Solution:**
1. Verify database has correct values:
```powershell
.\verify-and-test-nx.ps1
```
Should show: `nxCredit: 999999999`

2. If database is correct but Cash Shop shows 0:
   - **Logout** completely (not just character select!)
   - **Close client** completely (X button)
   - **Restart client**
   - Login fresh → Open Cash Shop

**Why:** `CashShop.java` loads NX from database **only at login**

---

### Skills missing or not maxed
**Fix:** Run skills script again (uses `INSERT IGNORE`, won't duplicate)
```powershell
.\run-sql.ps1 -File '..\sql_maxpack_v83_v2\30_skills_max_hero.sql'
```

---

### Items not appearing
**Check inventory type:**
- Equipped items: `position < 0`
- USE items (potions): `inventorytype = 2`
- EQUIP items: `inventorytype = 1`

**Verify:**
```sql
SELECT itemid, inventorytype, position, quantity 
FROM inventoryitems 
WHERE characterid = (SELECT id FROM characters WHERE name = 'NeoGODspeed');
```

---

## 📁 Related Files

### Scripts
- `g:\mapestory\scripts\max-neogodspeed-v2.ps1` - All-in-one maxing
- `g:\mapestory\scripts\verify-and-test-nx.ps1` - NX verification
- `g:\mapestory\scripts\run-sql.ps1` - SQL execution helper

### Documentation
- `g:\mapestory\docs\NX_CASH_SHOP_FIX.md` - Complete NX Cash troubleshooting
- `g:\mapestory\sql_maxpack_v83_v2\README.md` - This file

---

## 🎉 Success Example

**After running max-neogodspeed-v2.ps1 and restarting client:**

```
Character: NeoGODspeed
✅ Level 200 Hero
✅ 32,767 all stats
✅ 30,000 HP/MP
✅ 2 billion meso
✅ 40 keymaps (no crash!)
✅ 23 maxed skills
✅ BIS gear equipped
✅ 30,000+ potions
✅ 999,999,999 NX Cash visible in Cash Shop
```

---

## 🔐 Safety Notes

- All scripts use `INSERT IGNORE` or check for existing data
- Keymaps are wiped before cloning (intentional)
- No destructive operations on accounts table
- SP string format verified safe for v83 servers
- All column names match actual CosmicMS schema

---

## 📝 Schema Compatibility

**Tested On:**
- MySQL 5.7.44
- CosmicMS/HeavenMS v83
- Docker container: `cosmicms-mysql57`

**Schema Columns Used:**
- `characters`: id, name, level, job, str, dex, int, luk, hp, mp, maxhp, maxmp, ap, sp, meso, gm, map, spawnpoint, accountid
- `accounts`: id, name, nxCredit, maplePoint, nxPrepaid
- `keymap`: id, characterid, key, type, action
- `skills`: id, characterid, skillid, skilllevel, masterlevel
- `inventoryitems`: inventoryitemid, type, characterid, accountid, itemid, inventorytype, position, quantity, owner, petid, flag, expiration, giftFrom
- `inventoryequipment`: inventoryequipmentid, inventoryitemid, upgradeslots, level, str, dex, int, luk, hp, mp, watk, matk, wdef, mdef, acc, avoid, hands, speed, jump, locked, vicious, itemlevel, itemexp, ringid

**No legacy columns used** (no `gm` in accounts, no `buddylist` in characters, etc.)

---

## 🆘 Support

If issues persist:
1. Run diagnostic: `.\run-sql.ps1 -File '..\sql_maxpack_v83_v2\90_diag_char_snapshot.sql'`
2. Check server logs: `g:\mapestory\backup-zips\Cosmic-master\logs\cosmic-log.log`
3. Verify schema: `.\run-sql.ps1 -File '..\sql_maxpack_v83_v2\00_schema_check.sql'`

---

**Last Updated:** November 8, 2025  
**Status:** ✅ Fully tested and working  
**NX Cash:** ✅ Verified working with client logout/restart

# Complete Setup Guide - CosmicMS v83 with Character Maxing & NX Cash ✅

**Last Updated:** November 8, 2025  
**Status:** ✅ Fully Tested and Working

---

## 📋 Table of Contents

1. [Overview](#overview)
2. [Prerequisites](#prerequisites)
3. [Quick Start](#quick-start)
4. [Complete Workflow](#complete-workflow)
5. [NX Cash Shop Setup](#nx-cash-shop-setup)
6. [Troubleshooting](#troubleshooting)
7. [File Reference](#file-reference)

---

## Overview

This guide covers the complete setup for running a CosmicMS/HeavenMS v83 private server with:
- ✅ Character maxing tools (Level 200, full stats)
- ✅ BIS equipment auto-provisioning
- ✅ **Working NX Cash Shop (999,999,999 NX)** 🎉
- ✅ Complete skill sets for all jobs
- ✅ Crash prevention mechanisms

**Everything has been tested and verified working on November 8, 2025.**

---

## Prerequisites

### Required Software
- ✅ Docker Desktop (for MySQL 5.7 container)
- ✅ PowerShell 5.1 or later (Windows)
- ✅ CosmicMS/HeavenMS v83 server source
- ✅ MapleStory v83 client

### Required Containers
```powershell
# Verify MySQL container is running
docker ps | Select-String cosmicms-mysql57
```

Should show: `cosmicms-mysql57` with status `Up` and `(healthy)`

### Database Access
- **Container:** `cosmicms-mysql57`
- **Database:** `cosmicms`
- **MySQL Version:** 5.7.44
- **Root Password:** `cosmicRoot!57`

---

## Quick Start

### 1. Max a Character (One Command)

```powershell
cd g:\mapestory\scripts
.\max-neogodspeed-v2.ps1
```

**This automatically:**
1. ✅ Maxes character to Level 200 Hero (32,767 all stats, 30k HP/MP)
2. ✅ Adds 40 keyboard bindings (prevents crash on "Start")
3. ✅ Gives 23 maxed Hero skills
4. ✅ Equips BIS gear (weapon, armor, accessories)
5. ✅ Fills inventory with 30k+ potions
6. ✅ **Adds 999,999,999 NX Cash & Maple Points**
7. ✅ Verifies everything is correct

**Output:**
```
[1/7] Max core (LV200 Hero, stats, SP format)...
[2/7] Clone keymaps from Admin...
[3/7] Max Hero skills...
[4/7] Add Hero gear...
[5/7] Add consumables...
[6/7] Fix NX cash (v2 logic)...
[7/7] Running diagnostic snapshot...
✅ DONE!
```

---

### 2. Test In-Game

**CRITICAL STEPS (for NX to display):**

```
1. Go to Character Select screen
2. Click "Logout" button (NOT just back arrow!)
3. Close MapleStory client completely (X button)
4. Wait 3 seconds
5. Restart the MapleStory client
6. Login: fnice
7. Select: NeoGODspeed
8. Click "Start"
9. Open Cash Shop
```

**Expected Results:**
- ✅ Character loads into Henesys (no crash)
- ✅ Level 200 with full skills visible
- ✅ Equipment equipped
- ✅ Potions in USE tab
- ✅ **Cash Shop shows: 999,999,999 NX Credit & Maple Points** 🎉

---

## Complete Workflow

### Step-by-Step Manual Process

If you prefer to run each step individually:

```powershell
cd g:\mapestory\scripts

# 1. Max core stats
.\run-sql.ps1 -File '..\sql_maxpack_v83_v2\10_max_core_by_name.sql'

# 2. Clone keymaps (prevents crash)
.\run-sql.ps1 -File '..\sql_maxpack_v83_v2\20_keymap_clone_from_template.sql'

# 3. Max Hero skills
.\run-sql.ps1 -File '..\sql_maxpack_v83_v2\30_skills_max_hero.sql'

# 4. Add BIS gear
.\run-sql.ps1 -File '..\sql_maxpack_v83_v2\40_gear_hero_simple.sql'

# 5. Add consumables
.\run-sql.ps1 -File '..\sql_maxpack_v83_v2\50_items_consumables.sql'

# 6. Add NX Cash ✅ (CRITICAL!)
.\run-sql.ps1 -File '..\sql_maxpack_v83_v2\60_add_nx_by_char_v2.sql'

# 7. Verify everything
.\run-sql.ps1 -File '..\sql_maxpack_v83_v2\90_diag_char_snapshot.sql'
```

### Customize for Different Characters

Edit the `@CHAR_NAME` variable at the top of each SQL file:

```sql
SET @CHAR_NAME := 'YourCharacterName';
```

Then run the scripts with the new character name.

---

## NX Cash Shop Setup

### Why NX Requires Special Handling

**The Problem:**
- CosmicMS caches NX values in memory when you login
- Direct SQL updates don't trigger cache refresh
- Cash Shop UI shows cached values, not database values

**The Root Cause:**

From `CashShop.java` (lines 101-108):
```java
try (PreparedStatement ps = con.prepareStatement(
    "SELECT `nxCredit`, `maplePoint`, `nxPrepaid` FROM `accounts` WHERE `id` = ?")) {
    ps.setInt(1, accountId);
    try (ResultSet rs = ps.executeQuery()) {
        if (rs.next()) {
            this.nxCredit = rs.getInt("nxCredit");
            this.maplePoint = rs.getInt("maplePoint");
            this.nxPrepaid = rs.getInt("nxPrepaid");
        }
    }
}
```

This code runs **ONLY when:**
- Player logs into the account
- CashShop object is created (first time entering Cash Shop)

**The values are then cached for the entire session.**

---

### The Working Solution ✅

**1. Update the Database**

```powershell
cd g:\mapestory\scripts
.\run-sql.ps1 -File '..\sql_maxpack_v83_v2\60_add_nx_by_char_v2.sql'
```

This sets:
- `nxCredit` = 999,999,999
- `maplePoint` = 999,999,999
- `nxPrepaid` = 0

**2. Force Cache Reload (NO SERVER RESTART NEEDED!)**

```
1. Logout completely from the account
   (Character Select → "Logout" button)
   
2. Close the MapleStory client
   (Click X, don't just minimize)
   
3. Wait 3 seconds

4. Restart the client

5. Login as fnice

6. Select NeoGODspeed

7. Enter game

8. Open Cash Shop
```

**3. Verify NX Displays**

Cash Shop should now show:
- **NX Credit:** 999,999,999 ✅
- **Maple Point:** 999,999,999 ✅

---

### Verify Database Values

```powershell
cd g:\mapestory\scripts
.\verify-and-test-nx.ps1
```

**Output:**
```
=== NX CASH VERIFICATION ===

[2/3] NX Values in Database:
name    nxCredit        maplePoint      nxPrepaid
fnice   999999999       999999999       0

[3/3] TEST INSTRUCTIONS:
  1. Go to Character Select screen
  2. Click 'Logout' (NOT just back to char select)
  3. Close MapleStory client completely
  ...
```

---

## Troubleshooting

### Problem: Character crashes on "Start"

**Symptoms:**
- Click "Start" on character select
- Game freezes or crashes
- No error message

**Cause:** Missing keymaps or invalid SP string

**Fix:**
```powershell
cd g:\mapestory\scripts
.\run-sql.ps1 -File '..\sql_maxpack_v83_v2\20_keymap_clone_from_template.sql'
```

**Verify:**
```powershell
.\run-sql.ps1 -File '..\sql_maxpack_v83_v2\90_diag_char_snapshot.sql'
```

Should show:
- `keymaps: 40`
- `sp: 0,0,0,0,0,0,0,0,0,0` (exactly 10 zeros)

---

### Problem: NX shows 0 in Cash Shop

**Symptoms:**
- Database shows 999,999,999 NX
- Cash Shop UI shows 0

**Cause:** CashShop cache not refreshed

**Fix (NO SERVER RESTART):**
1. ✅ **Logout** completely (not just character select!)
2. ✅ **Close** client completely (X button)
3. ✅ **Wait 3 seconds**
4. ✅ **Restart** client
5. ✅ **Login** fresh
6. ✅ **Open Cash Shop**

**Why this works:**
- CashShop object is created fresh each login
- Constructor runs the SELECT query
- Loads current values from database
- Cache is now up-to-date

**Verify database first:**
```powershell
.\verify-and-test-nx.ps1
```

If database shows correct values but Cash Shop still shows 0, repeat logout/restart steps.

---

### Problem: Skills not appearing

**Symptoms:**
- Character has no skills in skill window
- Or some skills missing

**Fix:**
```powershell
cd g:\mapestory\scripts
.\run-sql.ps1 -File '..\sql_maxpack_v83_v2\30_skills_max_hero.sql'
```

**Safe to repeat!** Uses `INSERT IGNORE` to prevent duplicates.

---

### Problem: Equipment not equipped

**Symptoms:**
- Items in inventory but not on character
- Character appears naked

**Check:**
```sql
SELECT itemid, inventorytype, position, quantity
FROM inventoryitems
WHERE characterid = (SELECT id FROM characters WHERE name = 'NeoGODspeed')
AND position < 0;  -- Negative positions = equipped
```

**Fix:** Run gear script again:
```powershell
.\run-sql.ps1 -File '..\sql_maxpack_v83_v2\40_gear_hero_simple.sql'
```

---

### Problem: Diagnostic/Verification

**Any time something seems wrong:**

```powershell
cd g:\mapestory\scripts
.\run-sql.ps1 -File '..\sql_maxpack_v83_v2\90_diag_char_snapshot.sql'
```

**Expected output:**
```
id: 76
name: NeoGODspeed
level: 200
job: 112
str/dex/int/luk: 32767
hp/mp: 30000
sp: 0,0,0,0,0,0,0,0,0,0
meso: 2000000000
gm: 6
map: 100000000
keymaps: 40
skills: 23
items: 31
```

**If any values are wrong, re-run the corresponding script.**

---

## File Reference

### SQL Scripts (sql_maxpack_v83_v2/)

| File | Purpose | Safe to Repeat? |
|------|---------|-----------------|
| `00_schema_check.sql` | Check table structures | ✅ Yes |
| `10_max_core_by_name.sql` | Level 200, stats, job | ⚠️ Overwrites |
| `20_keymap_clone_from_template.sql` | 40 keymaps (prevents crash) | ⚠️ Wipes existing |
| `30_skills_max_hero.sql` | 23 maxed skills | ✅ Yes (INSERT IGNORE) |
| `40_gear_hero_simple.sql` | BIS equipment | ⚠️ Adds to inventory |
| `50_items_consumables.sql` | Potions, consumables | ⚠️ Adds to inventory |
| `60_add_nx_by_char_v2.sql` | **999M+ NX Cash** ✅ | ⚠️ Overwrites |
| `90_diag_char_snapshot.sql` | Verification/diagnostics | ✅ Yes (read-only) |

### PowerShell Scripts (scripts/)

| File | Purpose |
|------|---------|
| `max-neogodspeed-v2.ps1` | **All-in-one maxing (recommended)** ✅ |
| `verify-and-test-nx.ps1` | Check NX values and display test steps |
| `run-sql.ps1` | Execute any SQL file in Docker container |

### Documentation (docs/)

| File | Purpose |
|------|---------|
| `COMPLETE_SETUP_GUIDE.md` | This file - complete setup guide |
| `NX_CASH_SHOP_FIX.md` | **Detailed NX troubleshooting** ✅ |
| `sql_maxpack_v83_v2/README.md` | Complete SQL script reference |

---

## Success Checklist

After running `max-neogodspeed-v2.ps1`:

### Database Verification

```powershell
.\run-sql.ps1 -File '..\sql_maxpack_v83_v2\90_diag_char_snapshot.sql'
```

**Expected:**
- [x] Character level = 200
- [x] Job = 112 (Hero)
- [x] All stats = 32,767
- [x] HP/MP = 30,000
- [x] SP string = `0,0,0,0,0,0,0,0,0,0`
- [x] Meso = 2,000,000,000
- [x] Keymaps = 40
- [x] Skills = 23
- [x] Items = 31

**NX Verification:**
```powershell
.\verify-and-test-nx.ps1
```

**Expected:**
- [x] Account NX Credit = 999,999,999 ✅
- [x] Account Maple Point = 999,999,999 ✅

### In-Game Verification (After Logout/Restart)

- [x] Character loads into Henesys (no crash)
- [x] Skills appear in skill window (23 skills)
- [x] Equipment is equipped (weapon, armor, etc.)
- [x] Potions in USE tab (30,000+)
- [x] **Cash Shop shows 999,999,999 NX** ✅

---

## Technical Details

### Database Schema
**Columns Used:**
- `characters`: id, name, level, job, str, dex, int, luk, hp, mp, maxhp, maxmp, ap, sp, meso, gm, map, spawnpoint, accountid
- `accounts`: id, name, nxCredit, maplePoint, nxPrepaid
- `keymap`: id, characterid, key, type, action
- `skills`: id, characterid, skillid, skilllevel, masterlevel
- `inventoryitems`: inventoryitemid, type, characterid, accountid, itemid, inventorytype, position, quantity, owner, petid, flag, expiration, giftFrom
- `inventoryequipment`: inventoryequipmentid, inventoryitemid, upgradeslots, level, str, dex, int, luk, hp, mp, watk, matk, wdef, mdef, acc, avoid, hands, speed, jump, locked, vicious, itemlevel, itemexp, ringid

**No legacy columns used!** All scripts use only actual schema columns confirmed in MySQL 5.7.

### Safe Values
- **Stats cap:** 32,767 (max signed 16-bit integer)
- **HP/MP cap:** 30,000 (server safe limit)
- **Meso cap:** 2,000,000,000 (max signed 32-bit integer)
- **NX cap:** 999,999,999 (practical limit for display)
- **SP string:** `0,0,0,0,0,0,0,0,0,0` (10 groups, v83 format)

### Cache Behavior
**CashShop.java loads NX only at:**
1. Player login (constructor runs)
2. First time entering Cash Shop (object created)

**Cache persists until:**
1. Player logs out
2. Client closes

**No server restart needed!** Client logout/restart is sufficient.

---

## Additional Resources

### Server Logs
```powershell
# View recent server logs
Get-Content 'g:\mapestory\backup-zips\Cosmic-master\logs\cosmic-log.log' -Tail 50
```

### MySQL Direct Access
```powershell
# Open MySQL shell
docker exec -it cosmicms-mysql57 mysql -uroot -pcosmicRoot!57 cosmicms

# Then run queries:
# SELECT * FROM characters WHERE name='NeoGODspeed';
# SELECT * FROM accounts WHERE name='fnice';
```

### Schema Check
```powershell
# Verify table structures
.\run-sql.ps1 -File '..\sql_maxpack_v83_v2\00_schema_check.sql'
```

---

## Summary

**You now have:**
- ✅ Complete character maxing system
- ✅ Working NX Cash Shop with 999M+ NX
- ✅ No-crash character loading
- ✅ Full skill sets and equipment
- ✅ Diagnostic and verification tools
- ✅ Comprehensive troubleshooting guides

**Key takeaways:**
1. Use `max-neogodspeed-v2.ps1` for one-command maxing
2. **NX requires client logout/restart** (no server restart!)
3. All scripts use actual schema columns (safe for MySQL 5.7)
4. Everything has been tested and verified working

**Last tested:** November 8, 2025  
**Status:** ✅ Fully Working  
**NX Cash Shop:** ✅ Displaying correctly

---

## Support

**If issues persist:**
1. Run diagnostics: `.\run-sql.ps1 -File '..\sql_maxpack_v83_v2\90_diag_char_snapshot.sql'`
2. Verify NX: `.\verify-and-test-nx.ps1`
3. Check server logs: `Get-Content ...\logs\cosmic-log.log -Tail 50`
4. Review: `docs/NX_CASH_SHOP_FIX.md`
5. Review: `sql_maxpack_v83_v2/README.md`

**All documentation includes:**
- Step-by-step instructions
- Expected outputs
- Troubleshooting steps
- Verified working examples

🎉 **Enjoy your maxed character with working NX Cash Shop!** 🎉

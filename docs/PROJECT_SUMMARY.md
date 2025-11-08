# CosmicMS Character Maxing - Complete Project Summary ✅

**Project Status:** COMPLETE AND WORKING  
**Last Updated:** November 8, 2025  
**Server:** CosmicMS/HeavenMS v83  
**Database:** MySQL 5.7.44 (Docker: cosmicms-mysql57)

---

## 🎯 **Project Objective**

Create a complete, automated toolkit for maxing characters on CosmicMS/HeavenMS v83 private servers with:
- Level 200 with maxed stats
- Full skill sets
- BIS equipment
- 30k+ consumables
- **999,999,999 NX Cash in working Cash Shop**
- Zero crashes
- One-command execution

---

## ✅ **What Was Built**

### SQL Script Suite (sql_maxpack_v83_v2/)
```
00_schema_check.sql              - Verify table structures
10_max_core_by_name.sql          - Level 200, stats, job, meso
20_keymap_clone_from_template.sql - 40 keymaps (crash prevention)
30_skills_max_hero.sql           - 23 maxed Hero skills
40_gear_hero_simple.sql          - BIS equipment with proper schema
50_items_consumables.sql         - Potions and utility items
60_add_nx_by_char_v2.sql         - NX Cash (999,999,999)
90_diag_char_snapshot.sql        - Complete verification
```

### PowerShell Automation (scripts/)
```
max-neogodspeed-v2.ps1    - One-command complete maxing (7 steps)
verify-and-test-nx.ps1    - NX verification and testing guide
run-sql.ps1               - SQL execution helper for Docker
restart-cosmic-server.ps1 - Server process management
```

### Documentation (docs/)
```
COMPLETE_SETUP_GUIDE.md   - Full setup with troubleshooting
NX_CASH_SHOP_FIX.md       - Complete NX cache solution
PROJECT_SUMMARY.md        - This file - complete overview
```

---

## 🔧 **Challenges Solved**

### Challenge 1: Keymap Crash (0 Keymaps = Instant Crash)

**Problem:**
- Characters with 0 keymap rows crash immediately when clicking "Start"
- No error message shown
- Game freezes or crashes instantly

**Root Cause:**
- CosmicMS requires keyboard bindings (keymaps) to initialize controls
- Client cannot start without at least some keymaps defined
- Empty keymap table = uninitialized control scheme = crash

**Solution:**
```sql
-- Clone 40 working keymaps from Admin character
DELETE FROM keymap WHERE characterid = @TARGET_ID;

INSERT INTO keymap (characterid, `key`, `type`, `action`)
SELECT @TARGET_ID, k.`key`, k.`type`, k.`action`
FROM keymap k
WHERE k.characterid = @TEMPLATE_ID;
```

**Script:** `20_keymap_clone_from_template.sql`  
**Result:** ✅ Character starts without crashing

---

### Challenge 2: SP String Format (Must Be Exactly 10 Zeros)

**Problem:**
- Characters crash on login or show corrupted skill points
- Skill point allocation fails
- Invalid SP format breaks game client

**Root Cause:**
- CosmicMS v83 uses comma-separated string: `0,0,0,0,0,0,0,0,0,0`
- Exactly 10 groups required (Beginner + 3×1st + 3×2nd + 3×3rd job)
- Wrong format = parse error = crash

**Common Mistakes:**
- ❌ Empty string: `''`
- ❌ Single zero: `0`
- ❌ Wrong count: `0,0,0` (only 3)
- ❌ Extra zeros: `0,0,0,0,0,0,0,0,0,0,0` (11)
- ❌ Spaces: `0, 0, 0, 0, 0, 0, 0, 0, 0, 0`

**Solution:**
```sql
SET @SP_STRING := '0,0,0,0,0,0,0,0,0,0';
UPDATE characters SET sp = @SP_STRING WHERE name = @CHAR_NAME;
```

**Script:** `10_max_core_by_name.sql`  
**Result:** ✅ Correct SP format, no crashes

---

### Challenge 3: Equipment Schema (vicious vs vicioushammers)

**Problem:**
- SQL INSERT for equipment fails with "Unknown column 'vicioushammers'"
- Gear doesn't appear in inventory
- Scripts abort with column errors

**Root Cause:**
- CosmicMS uses `vicious` as column name
- Many outdated guides reference wrong name `vicioushammers`
- Column name mismatch = INSERT failure

**Actual Schema:**
```sql
inventoryequipment:
- locked (TINYINT)
- vicious (SMALLINT)  ← CORRECT NAME
- itemlevel (TINYINT)
- itemexp (INT)
```

**Solution:**
```sql
INSERT INTO inventoryequipment (
    inventoryitemid, upgradeslots, level, str, dex, int, luk,
    hp, mp, watk, matk, wdef, mdef, acc, avoid, hands,
    speed, jump, locked, vicious, itemlevel, itemexp, ringid
) VALUES (...);
```

**Prevention:** Always run `DESCRIBE inventoryequipment;` first

**Script:** `40_gear_hero_simple.sql`  
**Result:** ✅ Equipment inserts successfully

---

### Challenge 4: Item Schema (giftFrom Column Required)

**Problem:**
- INSERT for inventory items fails: "Column count doesn't match value count"
- Items don't appear in inventory
- Consumables missing from USE tab

**Root Cause:**
- `inventoryitems` table has `giftFrom` VARCHAR(13) column
- Must be explicitly included in INSERT even if empty
- Missing column = count mismatch = error

**Complete Required Columns:**
```sql
inventoryitems:
- type, characterid, accountid, itemid
- inventorytype, position, quantity
- owner, petid, flag, expiration
- giftFrom  ← MUST INCLUDE!
```

**Solution:**
```sql
INSERT INTO inventoryitems (
    `type`, characterid, accountid, itemid, 
    inventorytype, position, quantity, 
    owner, petid, flag, expiration, giftFrom
) VALUES (
    1, @CHAR_ID, @ACC_ID, 1302081, 
    1, -11, 1, 
    '', -1, 0, -1, ''
);
```

**Scripts:** `40_gear_hero_simple.sql`, `50_items_consumables.sql`  
**Result:** ✅ All items insert correctly

---

### Challenge 5: MySQL 5.7 Compatibility (No SIGNAL/DO)

**Problem:**
- Scripts with SIGNAL and DO statements fail on MySQL 5.7
- Syntax errors even though scripts work on MySQL 8.0+
- Error handling doesn't work as expected

**Root Cause:**
MySQL 5.7.44 limitations:
- **SIGNAL** - Only in stored procedures/triggers, not plain SQL
- **DO** - Not available for variable assignment
- **IF/THEN** - Requires stored procedures
- **Anonymous blocks** - Not supported

**What Doesn't Work:**
```sql
-- ❌ SIGNAL in plain SQL
SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Error';

-- ❌ DO statements
DO @result := some_expression;

-- ❌ IF/THEN
IF @var IS NULL THEN SELECT 'Error'; END IF;
```

**What Does Work:**
```sql
-- ✅ SET for variables
SET @var := (SELECT value FROM table);

-- ✅ SELECT with CASE
SELECT CASE WHEN @var IS NULL THEN 'Error' ELSE 'OK' END AS status;

-- ✅ WHERE for conditional logic
UPDATE accounts SET nxCredit = 999999999 WHERE id = @ACC_ID;
```

**Solution Pattern:**
```sql
USE cosmicms;
SET @CHAR_NAME := 'NeoGODspeed';
SET @ACCID := (SELECT accountid FROM characters WHERE name = @CHAR_NAME);
SELECT @ACCID AS target_account_id;  -- Diagnostic
UPDATE accounts SET nxCredit = 999999999 WHERE id = @ACCID;
SELECT * FROM accounts WHERE id = @ACCID;  -- Verify
```

**All Scripts:** MySQL 5.7 compatible  
**Result:** ✅ All SQL runs successfully on MySQL 5.7.44

---

### Challenge 6: NX Cash Shop Cache (Database Updates Don't Show)

**Problem:**
- NX values updated in MySQL successfully
- Database query shows 999,999,999
- Cash Shop UI still displays 0
- No server restart helps

**Root Cause:**
`CashShop.java` constructor (lines 101-108):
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

**Cache Lifecycle:**
1. Player logs in → CashShop created → SELECT runs → Values loaded
2. Values cached in memory (`this.nxCredit`, etc.)
3. Cache persists entire session
4. SQL UPDATEs don't trigger refresh

**Initial Assumption:** ❌ Must restart Cosmic server
**Reality:** ✅ CashShop object created per login session, not server startup

**Solution (NO SERVER RESTART NEEDED):**

**Step 1: Update Database**
```powershell
.\run-sql.ps1 -File '..\sql_maxpack_v83_v2\60_add_nx_by_char_v2.sql'
```

**Step 2: Force Cache Reload**
```
1. Character Select → Click "Logout" (NOT back arrow!)
2. Close MapleStory client completely (X button)
3. Wait 3 seconds
4. Restart client
5. Login → Select Character → Open Cash Shop
```

**Why It Works:**
- Logout ends session
- Client close destroys CashShop object
- Restart creates new session
- New CashShop object runs SELECT query
- Fresh values loaded from database

**Common Mistakes:**
- ❌ Just going to character select (doesn't end session)
- ❌ Minimizing client (session still active)
- ❌ Restarting server (unnecessary, wastes time)
- ✅ Full logout + client restart (correct!)

**Script:** `60_add_nx_by_char_v2.sql`  
**Helper:** `verify-and-test-nx.ps1`  
**Result:** ✅ Cash Shop displays 999,999,999 NX correctly

---

## 📊 **Final Verified Results**

### Character: NeoGODspeed (ID 76)
```
Level: 200
Job: 112 (Hero)
Stats: 32,767 (STR/DEX/INT/LUK)
HP: 30,000
MP: 30,000
Meso: 2,000,000,000
SP String: 0,0,0,0,0,0,0,0,0,0
GM Level: 6
Map: 100000000 (Henesys)

Keymaps: 40
Skills: 23
Items: 31 (equipped + inventory)
```

### Account: fnice (ID 3)
```
nxCredit: 999,999,999
maplePoint: 999,999,999
nxPrepaid: 0
```

### In-Game Verification
- ✅ Character loads into Henesys (no crash)
- ✅ All 23 skills visible in skill window
- ✅ Equipment equipped and visible
- ✅ 30,000+ potions in USE tab
- ✅ **Cash Shop displays 999,999,999 NX Credit & Maple Points**

---

## 🚀 **Quick Start Workflow**

### One Command to Rule Them All
```powershell
cd g:\mapestory\scripts
.\max-neogodspeed-v2.ps1
```

**Output:**
```
=== MAXING NEOGODSPEED (V2 PACK) ===

[1/7] Max core (LV200 Hero, stats, SP format)...
[2/7] Clone keymaps from Admin...
[3/7] Max Hero skills...
[4/7] Add Hero gear...
[5/7] Add consumables...
[6/7] Fix NX cash (v2 logic)...
[7/7] Running diagnostic snapshot...

✅ DONE!
```

### Test In-Game
```
1. Logout completely from account
2. Close MapleStory client
3. Restart client
4. Login → NeoGODspeed → Start
5. Open Cash Shop
6. Verify 999,999,999 NX displayed
```

---

## 🛠️ **Technical Stack**

### Database
- **MySQL:** 5.7.44
- **Container:** cosmicms-mysql57 (Docker)
- **Database:** cosmicms
- **Access:** `docker exec -it cosmicms-mysql57 mysql -uroot -pcosmicRoot!57 cosmicms`

### Automation
- **PowerShell:** 5.1+
- **Docker:** Desktop with MySQL container
- **Piping:** `Get-Content | docker exec -i` pattern

### Server
- **Source:** CosmicMS/HeavenMS v83
- **Location:** `g:\mapestory\backup-zips\Cosmic-master`
- **Config:** `config.yaml` with database settings

---

## 📚 **Documentation Hierarchy**

### Quick Reference
- **README.md** - Project overview, quick start, features

### Complete Guides
- **docs/COMPLETE_SETUP_GUIDE.md** - Step-by-step full setup
- **docs/PROJECT_SUMMARY.md** - This file - all challenges & solutions

### Specialized Topics
- **docs/NX_CASH_SHOP_FIX.md** - NX troubleshooting deep dive
- **sql_maxpack_v83_v2/README.md** - SQL script complete reference

### Scripts
Each PowerShell script has inline documentation and color-coded output

---

## 🎓 **Key Learnings**

### 1. Always Verify Schema
- Never trust documentation or guides
- Run `DESCRIBE table_name` before writing SQL
- Column names change between server versions
- Schema check script: `00_schema_check.sql`

### 2. Test on Target MySQL Version
- MySQL 5.7 vs 8.0 have different syntax support
- What works on 8.0 may fail on 5.7
- Avoid SIGNAL/DO/IF in plain SQL for 5.7
- Use SET/SELECT/CASE instead

### 3. Understand Server-Side Caching
- Not all database changes reflect immediately in-game
- Some values cached at login/session start
- NX Cash = cached per login session
- Solution: Client logout/restart, not server restart

### 4. Automate Everything
- Manual processes = human error
- PowerShell + Docker = reliable execution
- No interactive prompts = unattended operation
- Progress indicators = clear status

### 5. Document for Future Self
- Challenges will repeat
- Solutions need to be findable
- Markdown files = searchable knowledge base
- Memories = persistent context

---

## 📦 **Deliverables Summary**

### SQL Scripts: 8 files
- All MySQL 5.7 compatible
- Proper schema column names
- Safe stat caps (32,767, 30,000, 2B)
- Complete verification included

### PowerShell Scripts: 4 files
- Fully automated execution
- Docker container integration
- No user prompts required
- Color-coded progress output

### Documentation: 4 Markdown files
- Quick start guide
- Complete setup guide
- NX troubleshooting guide
- This project summary

### Memories: 7 saved
- Project complete overview
- Keymap crash solution
- SP string format solution
- Equipment schema solution
- Item schema solution
- MySQL 5.7 compatibility solution
- NX Cash Shop cache solution
- PowerShell automation patterns

---

## ✅ **Success Criteria Met**

- [x] One-command character maxing
- [x] Level 200 with maxed stats
- [x] No crashes on character start
- [x] Complete Hero skill set
- [x] BIS equipment equipped
- [x] 30k+ consumables in inventory
- [x] **999,999,999 NX Cash in working Cash Shop**
- [x] No server restart required
- [x] PowerShell automation complete
- [x] Docker integration working
- [x] Comprehensive documentation
- [x] All challenges solved and documented
- [x] Memories saved for future reference

---

## 🔮 **Future Enhancements**

### Possible Additions
- Support for other job classes (Mage, Archer, Thief, Pirate)
- Multi-character batch maxing
- Web UI for character management
- Database backup/restore automation
- Server health monitoring
- Automated testing suite

### Not Needed (Working As-Is)
- ✅ Current implementation fully functional
- ✅ All requirements met
- ✅ No critical bugs
- ✅ Documentation complete

---

## 🏆 **Project Status**

**STATUS: COMPLETE AND FULLY WORKING**

**Last Tested:** November 8, 2025  
**Test Character:** NeoGODspeed (ID 76)  
**Test Account:** fnice (ID 3)  
**Server:** CosmicMS/HeavenMS v83  
**Database:** MySQL 5.7.44 (Docker)  

**All 6 challenges solved.**  
**All features working.**  
**All documentation complete.**  
**All memories saved.**  

**Project complete.** ✅

---

## 📞 **Quick Reference**

### Essential Commands
```powershell
# Max character (all 7 steps)
cd g:\mapestory\scripts
.\max-neogodspeed-v2.ps1

# Verify NX values
.\verify-and-test-nx.ps1

# Run any SQL script
.\run-sql.ps1 -File '..\sql_maxpack_v83_v2\90_diag_char_snapshot.sql'

# MySQL direct access
docker exec -it cosmicms-mysql57 mysql -uroot -pcosmicRoot!57 cosmicms
```

### File Locations
- Project: `g:\mapestory`
- SQL Pack: `g:\mapestory\sql_maxpack_v83_v2\`
- Scripts: `g:\mapestory\scripts\`
- Docs: `g:\mapestory\docs\`
- Server: `g:\mapestory\backup-zips\Cosmic-master\`

### Key Values
- MySQL Root Password: `cosmicRoot!57`
- Container: `cosmicms-mysql57`
- Database: `cosmicms`
- Max Stats: 32,767
- Max HP/MP: 30,000
- Max Meso: 2,000,000,000
- Max NX: 999,999,999

---

**End of Project Summary**

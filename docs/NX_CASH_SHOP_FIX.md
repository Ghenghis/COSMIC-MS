# NX Cash Shop - Complete Working Solution ✅

## Problem
NX values updated in MySQL (`accounts.nxCredit`, `maplePoint`, `nxPrepaid`) don't appear in the Cash Shop UI because CosmicMS/HeavenMS caches Cash Shop balances in memory.

## Root Cause
The `CashShop.java` constructor (lines 101-108) loads NX from the `accounts` table **ONLY when a player logs in:**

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

**Key Points:**
1. NX values load **once per login session** when CashShop object is created
2. Values are cached in memory for the entire session
3. Direct SQL updates don't trigger cache refresh
4. **No server restart needed!** Client logout/restart is sufficient

## ✅ Working Solution (Recommended)

**After updating NX via SQL:**

```powershell
cd g:\mapestory\scripts
.\run-sql.ps1 -File '..\sql_maxpack_v83_v2\60_add_nx_by_char_v2.sql'
```

**Then (CRITICAL STEPS):**
1. **Logout** completely from account (Character Select → Logout button)
2. **Close** MapleStory client completely (X button, not minimize)
3. **Wait 3 seconds**
4. **Restart** the client
5. **Login** → Select Character → **Open Cash Shop**

**Result:** Cash Shop displays correct NX values (999,999,999) ✅

**No server restart required!** The CashShop object is created fresh each login.

---

### ✅ Option 2: Use GM Command (Fastest)

If you're running as a GM (level 6), use in-game:

```
!nx 999999999
```

This updates the server cache **and** the database immediately.

**To enable this command** (if not present):
1. Edit `Cosmic-master/src/net/server/channel/handlers/commands/gm6/NxCommand.java`
2. Add:
```java
@Override
public void execute(MapleClient c, String[] params) {
    int amount = Integer.parseInt(params[0]);
    c.getPlayer().getCashShop().gainCash(1, amount); // NX Credit
    c.getPlayer().getCashShop().gainCash(2, amount); // Maple Points
    c.getPlayer().message("NX updated to: " + amount);
}
```
3. Rebuild and restart the server

---

### ✅ Option 3: Auto-Load NX on Login (Dev Mode)

For permanent localhost testing, patch the server to auto-load NX:

**Edit:** `Cosmic-master/src/net/server/channel/handlers/PlayerLoggedinHandler.java`

Add after character loads:
```java
// Auto-load NX for test accounts
if (chr.getName().equalsIgnoreCase("NeoGODspeed") || chr.isGM()) {
    chr.getCashShop().gainCash(1, 999999999); // NX Credit
    chr.getCashShop().gainCash(2, 999999999); // Maple Points
}
```

Rebuild → restart server → every login auto-tops up NX.

---

## Verification Steps

### 1. Confirm DB has NX values:
```powershell
cd g:\mapestory\scripts
.\run-sql.ps1 -File '..\sql_maxpack_v83_v2\90_diag_char_snapshot.sql'
```

Look for:
```
name    nxCredit        maplePoint      nxPrepaid
fnice   999999999       999999999       999999999
```

### 2. Check for separate Cash Shop config:

```powershell
Get-ChildItem -Path 'g:\mapestory\backup-zips\Cosmic-master' -Recurse -Filter '*cashshop*.properties' -File
```

If found, ensure it points to `cosmicms` database, not a separate SQLite/H2 file.

### 3. Test in-game:
1. Logout completely
2. Restart client
3. Login as fnice / NeoGODspeed
4. Open Cash Shop
5. NX should display: **999,999,999**

---

## Scripts Created

- **`scripts/restart-cosmic-server.ps1`** - Stop server processes (manual restart needed)
- **`sql_maxpack_v83_v2/60_add_nx_by_char_v2.sql`** - Update NX in database
- **`sql_maxpack_v83_v2/90_diag_char_snapshot.sql`** - Verify NX values

---

## Troubleshooting

### NX still shows 0 after restart?

**Check for alternative NX storage:**
```sql
SHOW TABLES LIKE '%cash%';
SHOW TABLES LIKE '%nx%';
SHOW TABLES LIKE '%prepaid%';
```

If you find tables like `cashshop_items` or `nx_log`, the server might be using those instead.

**Check server logs:**
```powershell
Get-Content 'g:\mapestory\backup-zips\Cosmic-master\logs\cosmic-log.log' -Tail 50 | Select-String -Pattern "cash|nx"
```

Look for errors loading Cash Shop data.

### Character crashes after NX update?

The NX update itself won't cause crashes. Check:
```powershell
.\run-sql.ps1 -File '..\sql_maxpack_v83_v2\90_diag_char_snapshot.sql'
```

Ensure:
- `sp` = `0,0,0,0,0,0,0,0,0,0` (10 zeros)
- `keymaps` > 0
- `skills` > 0

---

## ✅ Complete Character Max + NX Workflow

### Quick Start (All-in-One)
```powershell
cd g:\mapestory\scripts

# 1. Max character + add NX (includes all 7 steps)
.\max-neogodspeed-v2.ps1

# 2. Verify everything is correct
.\verify-and-test-nx.ps1

# 3. Test in-game (NO SERVER RESTART NEEDED!)
# - Logout from account completely
# - Close MapleStory client
# - Restart client
# - Login → NeoGODspeed → Open Cash Shop
# - Verify: 999,999,999 NX Credit & Maple Points
```

### What max-neogodspeed-v2.ps1 Does:
```
[1/7] Max core stats (LV200 Hero, 32767 all stats, 30k HP/MP)
[2/7] Clone keymaps (40 bindings from Admin)
[3/7] Max Hero skills (23 skills)
[4/7] Add Hero BIS gear (weapon, armor, accessories)
[5/7] Add consumables (30k potions, Onyx Apples)
[6/7] Fix NX cash (999,999,999 NX Credit & Maple Points) ✅
[7/7] Diagnostic snapshot (verification)
```

### Manual Step-by-Step (If Needed)
```powershell
cd g:\mapestory\scripts

# Core stats
.\run-sql.ps1 -File '..\sql_maxpack_v83_v2\10_max_core_by_name.sql'

# Keymaps
.\run-sql.ps1 -File '..\sql_maxpack_v83_v2\20_keymap_clone_from_template.sql'

# Skills
.\run-sql.ps1 -File '..\sql_maxpack_v83_v2\30_skills_max_hero.sql'

# Gear
.\run-sql.ps1 -File '..\sql_maxpack_v83_v2\40_gear_hero_simple.sql'

# Consumables
.\run-sql.ps1 -File '..\sql_maxpack_v83_v2\50_items_consumables.sql'

# NX Cash ✅ (CRITICAL STEP)
.\run-sql.ps1 -File '..\sql_maxpack_v83_v2\60_add_nx_by_char_v2.sql'

# Verify
.\run-sql.ps1 -File '..\sql_maxpack_v83_v2\90_diag_char_snapshot.sql'
```

### Expected Database Results:
```
Character: NeoGODspeed (ID 76)
- Level: 200
- Job: 112 (Hero)
- Stats: 32767 (all)
- HP/MP: 30000/30000
- Meso: 2000000000
- Keymaps: 40
- Skills: 23
- Items: 31

Account: fnice (ID 3)
- nxCredit: 999999999 ✅
- maplePoint: 999999999 ✅
- nxPrepaid: 0
```

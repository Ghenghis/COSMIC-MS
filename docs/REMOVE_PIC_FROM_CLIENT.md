# Remove PIC/PIN from MapleStory Client

## Problem
The PIC (Picture password) popup appears CLIENT-SIDE, not controlled by server config.
Even with `ENABLE_PIC: false` in server config, the client still shows the popup.

## Why?
- **Server config** controls validation (whether server accepts/rejects PIC)
- **Client executable** controls UI (whether popup appears)
- You need to modify BOTH for full removal

## Solution 1: Use Pre-Patched Client ✅ EASIEST

Download a v83 client that already has PIC/PIN removed:
- Search GitHub for "v83 no pic client"
- Look for "localhost client no pin"
- Try modified HeavenMS clients

### Where to Look:
1. https://github.com/topics/maplestory-v83
2. UnknownDev Discord servers (private server community)
3. RageZone forums (MapleStory private server section)

## Solution 2: Hex Edit Client Yourself

### Tools Needed:
- **HxD Hex Editor**: https://mh-nexus.de/en/hxd/
- **MapleStory.exe** or **HeavenMS-localhost-WINDOW.exe**

### Steps:

#### Step 1: Backup Client
```
1. Copy your client exe
2. Rename copy to "MapleStory_BACKUP.exe"
```

#### Step 2: Open in HxD
```
1. Launch HxD
2. File → Open → Select your client exe
```

#### Step 3: Find PIC Check
Search for these hex patterns (Ctrl+F):

**Pattern 1 - PIC Check:**
```
Search Type: Hex-values
Search: 74 ?? 8B ?? ?? ?? ?? ?? 85
```

**Pattern 2 - PIN Check:**
```
Search Type: Hex-values  
Search: 75 ?? 8D ?? ?? ?? ?? ?? 50
```

#### Step 4: Patch Instructions
When you find the pattern:
```
74 XX → Change to: EB XX  (JE to JMP - always skip)
75 XX → Change to: EB XX  (JNZ to JMP - always skip)
```

This changes conditional jumps to unconditional jumps, skipping PIC/PIN validation.

#### Step 5: Save
```
File → Save
```

### Common PIC/PIN Hex Addresses (v83):
These vary by client version, but try searching around:
```
Offset: 0x004xxxxx range
Look for: 74 ?? 8B or 75 ?? 8D patterns
Common: 0x004A2B30, 0x004D5F20 (varies!)
```

## Solution 3: Use WZ Editing

Some clients read PIC/PIN settings from .wz files.

### Tools:
- **HaRepacker**: WZ file editor

### Steps:
1. Open `UI.wz` in HaRepacker
2. Navigate to: UIWindow.img → PICinput
3. Delete or modify the PIC input window
4. Save and replace UI.wz

**Note:** This doesn't always work as PIC logic is often hardcoded in exe.

## Solution 4: Code Injection (Advanced)

Use a DLL injector to hook and bypass PIC/PIN checks at runtime.

**Tools:**
- Cheat Engine
- x64dbg debugger

**Process:**
1. Find PIC validation function
2. NOP out the check (replace with 0x90)
3. Inject on game start

⚠️ **Warning:** This is advanced and can crash the client if done wrong.

## Solution 5: Recompile Client (Most Reliable)

If you have access to client source code:

### For HeavenMS-based clients:
1. Clone client repo
2. Find PIC/PIN validation code
3. Comment out or remove
4. Recompile with Visual Studio

**Search for in source:**
```cpp
// Look for functions like:
CheckPIC()
ValidatePIN()
ShowPICDialog()

// And remove or return early:
bool CheckPIC() {
    return true;  // Always pass
}
```

## What You Already Did (Server-Side) ✅

```yaml
# config.yaml
ENABLE_PIC: false
ENABLE_PIN: false
```

This prevents SERVER from requiring/validating PIC/PIN, but **client still shows popup!**

## Recommended Approach

**For quick fix:**
1. Download pre-patched v83 client with PIC/PIN disabled
2. Replace your current `HeavenMS-localhost-WINDOW.exe`
3. Done!

**For permanent solution:**
1. Get v83 client source code
2. Remove PIC/PIN code
3. Compile your own client
4. Distribute to players

## Testing After Patch

1. Launch client
2. Login with username/password
3. **Character selection should appear with NO PIC popup!**
4. Click character → Should load immediately

## Client Download Resources

### Trusted Sources:
- **Cosmic Client Repo**: https://github.com/P0nk/Cosmic-client
- **HeavenMS Client**: https://github.com/ronancpl/HeavenMS
- **RageZone Forums**: https://forum.ragezone.com/

### Search Terms:
- "MapleStory v83 localhost client"
- "v83 no pic pin client"
- "HeavenMS modified client"
- "v83 developer client"

## Still Not Working?

If PIC popup persists:
1. Make sure you're using the patched exe
2. Delete client cache files (delete Cosmic folder in My Documents)
3. Try different v83 client builds
4. Check if client has additional .dll files controlling PIC

## Alternative: Just Click "CANCEL"

If you can't patch the client:
- Click **CANCEL** on PIC popup
- If server has `ENABLE_PIC: false`, it should let you through anyway
- This works if server doesn't validate, but client shows popup

## Summary

| Method | Difficulty | Success Rate |
|--------|------------|--------------|
| Pre-patched client | ⭐ Easy | ✅ High |
| Hex editing | ⭐⭐⭐ Hard | ⚠️ Medium |
| WZ editing | ⭐⭐ Medium | ⚠️ Low |
| Code injection | ⭐⭐⭐⭐ Expert | ✅ High |
| Recompile source | ⭐⭐⭐⭐ Expert | ✅ Highest |

**Best bet:** Find a pre-patched client or ask in Cosmic Discord for recommended client build.

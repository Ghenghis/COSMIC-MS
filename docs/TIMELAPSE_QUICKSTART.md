# Timelapse - Quick Start Guide

**Type**: MapleStory v83 Trainer/Hack Tool  
**Language**: C++/CLI (managed + native)  
**Status**: 🟡 Ready to Build

---

## 🚀 Quick Start (5 Steps)

### Step 1: Open Solution
Run the PowerShell script:
```powershell
cd g:\mapestory\scripts
.\open-timelapse.ps1
```

**Or manually:**
```
Open: g:\mapestory\backup-zips\Timelapse-master\Timelapse.sln
```

### Step 2: Configure Build Settings
1. In Visual Studio, set build configuration:
   - **Configuration**: `Release`
   - **Platform**: `x86` (32-bit)
   - Location: Top toolbar dropdown

2. If prompted, upgrade the project to your VS version (optional)

### Step 3: Restore Dependencies
- Right-click solution in Solution Explorer
- Click **"Restore NuGet Packages"**
- Wait for completion

### Step 4: Build Solution
- Press `Ctrl + Shift + B`
- **Or**: Menu → Build → Build Solution
- Check Output window for errors

### Step 5: Locate EXE
Built executable will be at:
```
g:\mapestory\backup-zips\Timelapse-master\Release\Timelapse.exe
```

---

## 🎮 Using Timelapse

### Launch MapleStory First
1. Start your MapleStory v83 client
2. Log in to a character
3. **Then** launch Timelapse.exe

### Attach to Process
- Timelapse should auto-detect MapleStory process
- If not, manually select the process

### Basic Features

#### Auto-Login Tab
- ✅ Auto-login with credentials
- ✅ PIN/PIC bypass
- ✅ Skip logo screen

#### Bots Tab
- ✅ **Auto Attack**: Spam skills automatically
- ✅ **Auto Loot**: Pick up items
- ✅ **Auto CC/CS**: Change channel/cash shop
- ✅ **FMA Bot**: Full map attack
- ✅ **Kami Bot**: Teleport to mobs

#### Hacks Tab
- ✅ **Fly**: Move through air
- ✅ **Speed**: Walk/attack speed
- ✅ **God Mode**: No damage
- ✅ **No Breath**: Unlimited underwater
- ✅ **Mob Count**: Increase spawn

#### Vacs Tab
- ✅ **Item Vac**: Pull items to you
- ✅ **Mob Vac**: Pull mobs to you
- ✅ **Wall Vac**: Vac through walls

#### Packets Tab
- ✅ **Send Packet**: Manual packet injection
- ✅ **Block Recv**: Block incoming packets
- ✅ **Block Send**: Block outgoing packets

---

## ⚠️ Important Warnings

### Safety
1. **Use on private servers only**
2. **Test on low-level characters first**
3. **Don't use with valuable characters**
4. **Backup your database** before testing

### Stability
- Some features may crash the client
- FMA/Kami unstable on large maps
- Start with low delay values (200ms+)
- Auto CC helps with stability

### Detection
- These are **detectable hacks**
- Use on private servers where allowed
- GMs can see unusual behavior
- Packet manipulation most risky

---

## 🔧 Troubleshooting

### Build Errors

#### "Missing detours.lib"
- Already included in project folder
- Check: `Timelapse/detours.lib`

#### "Cannot open Windows.h"
- Install Windows SDK
- Visual Studio Installer → Modify → Add Windows SDK

#### "CLR Version Mismatch"
- Project → Properties → .NET Target Framework
- Set to .NET Framework 4.7.2 or higher

### Runtime Errors

#### "Failed to attach to process"
- Run Visual Studio **as Administrator**
- Run Timelapse.exe **as Administrator**
- MapleStory must be running first

#### "Memory read failed"
- Memory offsets may need updating
- Check `Addresses.h` file
- v83 address changes between builds

#### "Hacks not working"
- Ensure correct process attached
- Check if feature is implemented (see README TODO list)
- Some features incomplete (see TODO)

---

## 📝 Next Steps After Building

### 1. Test Basic Features
```
✅ Launch Timelapse
✅ Attach to MapleStory
✅ Try Auto Attack (200ms delay)
✅ Try Auto Loot
```

### 2. Configure Settings
- **Auto CC Timer**: Start with 30 seconds
- **Attack Delay**: 200ms (adjust based on skill)
- **Loot Delay**: 200ms minimum

### 3. Create Shortcuts
After successful build:
```powershell
# Create desktop shortcut to Release\Timelapse.exe
```

---

## 🛠️ Advanced Configuration

### Memory Offsets (Addresses.h)
If hacks don't work, you may need to update memory addresses:
```cpp
// Located in: Timelapse/Addresses.h
// v83 specific offsets
#define ADDR_PLAYER_BASE 0x00XXXXXX
#define ADDR_HP 0x00XXXXXX
#define ADDR_MP 0x00XXXXXX
// etc...
```

### Custom Packets
Learn packet structure for your server:
```
Packets Tab → Send Packet → Format: "XX XX XX XX"
Example: "1D 00" (Change Channel)
```

### Hotkeys
Edit keyboard mappings:
```
File: Keyboard.cpp
Modify key codes for custom hotkeys
```

---

## 📚 Documentation Files

Located in `Timelapse-master/`:
- **README.md**: Full TODO list and feature status
- **Addresses.h**: Memory offsets (may need updating)
- **Hooks.h**: Hook implementations
- **MainForm.h**: UI and feature code

---

## 🎯 Feature Status

### ✅ Working Features
- Auto Attack
- Auto Loot
- Item/Mob filters
- Basic packet send/recv
- Speed hacks
- Position manipulation

### ⚠️ Partial/Unstable
- FMA Bot (unstable on large maps)
- Kami Bot (unstable with flying mobs)
- Auto CC/CS (can hang trainer)
- Map Rusher (incomplete)

### ❌ Not Implemented (See TODO)
- Auto-login routines
- Advanced bots (climbing ladders)
- Many packet blocks
- Mouse emulation
- Pet item vac

---

## 🔐 Injection Method (Alternative)

If you want to use DLL injection instead:

1. Build as DLL (change project settings)
2. Download **Extreme Injector**
3. Enable "Stealth Inject" option
4. Inject `Timelapse.dll` into MapleStory process

**Note**: Current project configured as EXE (standalone trainer)

---

## 💡 Tips

### Performance
- Lower delays = more responsive
- Higher delays = more stable
- Start at 200ms, adjust down

### Stability
- Use Auto CC every 30-60 seconds
- Avoid FMA on huge maps
- Test features on small maps first

### Farming
- Combine Auto Attack + Auto Loot
- Set up spawn points in bot config
- Use item filters to auto-sell junk

---

## ✅ Checklist

Before using Timelapse:
- [ ] Visual Studio 2022 installed
- [ ] Timelapse.sln opened
- [ ] Configuration set to Release | x86
- [ ] Solution built successfully
- [ ] Timelapse.exe found in Release folder
- [ ] MapleStory v83 running
- [ ] Admin rights (both MapleStory & Timelapse)
- [ ] Tested on low-level character
- [ ] Database backed up

---

**Ready to build?** Run: `g:\mapestory\scripts\open-timelapse.ps1`  
**Questions?** Check the README.md for detailed TODO list and known issues.

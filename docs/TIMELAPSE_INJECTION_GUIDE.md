# Timelapse DLL Injection Guide

**Important**: Timelapse is a **32-bit DLL** that must be injected into MapleStory v83

---

## 🔧 Build Output

After building with Win32:
```
g:\mapestory\backup-zips\Timelapse-master\Release\Timelapse.dll
```

---

## 📥 Download Extreme Injector

**Recommended Tool**: Extreme Injector v3

1. Download from: https://github.com/master131/ExtremeInjector/releases
2. Extract to a folder (e.g., `g:\mapestory\tools\ExtremeInjector\`)
3. Run `Extreme Injector v3.exe`

**Alternative Tools**:
- Process Hacker (DLL injection feature)
- Xenos Injector
- Dll Injector by adamhlt

---

## 🚀 Injection Steps

### Step 1: Launch MapleStory
1. Start your MapleStory v83 client
2. **Log in to a character**
3. Leave game running

### Step 2: Open Extreme Injector
1. Run `Extreme Injector v3.exe` **as Administrator**
2. Main window should appear

### Step 3: Select Process
1. Click **"Select Process"** button
2. Find **"MapleStory.exe"** in the list
3. Click it and press **"Select"**

### Step 4: Select DLL
1. Click **"Select DLL"** button
2. Navigate to: `g:\mapestory\backup-zips\Timelapse-master\Release\`
3. Select **"Timelapse.dll"**
4. Click **"Open"**

### Step 5: Configure Injection Settings
**Important Settings**:
- ✅ **Enable "Stealth Inject"** (avoids detection)
- ✅ Injection Method: **"Standard"** or **"LdrLoadDll"**
- ✅ Leave other options default

### Step 6: Inject!
1. Click the **"Inject"** button
2. Wait for success message
3. Check in-game for Timelapse UI

---

## ✅ Verify Injection Success

### Signs of Success:
1. **Extreme Injector** shows: "Injection successful!"
2. **In MapleStory**: Timelapse window appears
3. **No crash**: Game continues running normally

### If Nothing Appears:
1. Check if MapleStory is 32-bit (not 64-bit)
2. Verify DLL is in Release folder (not Debug)
3. Try different injection method in Extreme Injector
4. Run both MapleStory and Injector as Administrator

---

## ⚠️ Troubleshooting

### "Injection Failed" Error

**Cause 1**: Not running as Administrator
- **Solution**: Right-click → Run as Administrator (both MapleStory & Injector)

**Cause 2**: Wrong process selected
- **Solution**: Make sure "MapleStory.exe" is selected, not a launcher

**Cause 3**: Anti-virus blocking
- **Solution**: Temporarily disable AV or add exception

### MapleStory Crashes After Injection

**Cause 1**: Using Debug build instead of Release
- **Solution**: Build Release configuration

**Cause 2**: Memory protection in MapleStory
- **Solution**: Use "Stealth Inject" option in Extreme Injector

**Cause 3**: Incompatible MapleStory version
- **Solution**: Timelapse is for v83, verify client version

### Timelapse UI Doesn't Appear

**Cause 1**: DLL injected but hooks not installed
- **Solution**: Check MapleStory console output for errors

**Cause 2**: UI thread issue
- **Solution**: Try pressing hotkeys (check Timelapse docs for hotkeys)

---

## 🎮 Using Timelapse After Injection

Once injected, Timelapse should display its interface in-game or as a separate window.

### Basic Controls:
- **Auto Attack**: Enable in Bots tab, set 200ms delay
- **Auto Loot**: Enable in Bots tab, set 200ms delay
- **Speed Hack**: Hacks tab, adjust walk/attack speed
- **Mob Vac**: Vacs tab, pull mobs to character

### Recommended Settings for First Use:
```
Bots Tab:
- Auto Attack: ON, Delay: 200ms
- Auto Loot: ON, Delay: 200ms
- Auto CC: OFF (until comfortable)

Hacks Tab:
- Speed: Start at 1.5x (slowly increase)
- God Mode: OFF (for testing)

Vacs Tab:
- Mob Vac: OFF (test other features first)
```

---

## 🔐 Security Notes

1. **Private Server Only**: Do not use on official servers
2. **Admin Rights**: Always run as Administrator
3. **Anti-Virus**: May flag as false positive (memory manipulation)
4. **Backups**: Backup your database before testing
5. **Test Character**: Use low-level character for testing

---

## 📝 Injection Checklist

Pre-Injection:
- [ ] MapleStory v83 running (logged into character)
- [ ] Timelapse.dll built (Release\Timelapse.dll exists)
- [ ] Extreme Injector downloaded
- [ ] Both running as Administrator
- [ ] Anti-virus disabled or exception added

Injection:
- [ ] Process selected: MapleStory.exe
- [ ] DLL selected: Timelapse.dll
- [ ] Stealth Inject enabled
- [ ] Injection method: Standard or LdrLoadDll
- [ ] Inject button clicked

Post-Injection:
- [ ] Success message appeared
- [ ] Game didn't crash
- [ ] Timelapse UI visible (or hotkeys work)
- [ ] Test auto-attack feature
- [ ] Test auto-loot feature

---

## 🛠️ Alternative: Standalone EXE Method

**Note**: The Win32 build creates a DLL, not an EXE. For standalone functionality:

1. Modify project configuration (advanced)
2. Change `ConfigurationType` from `DynamicLibrary` to `Application`
3. Add `int main()` entry point
4. Rebuild

Or use the DLL injection method (recommended for trainers).

---

## 📚 Additional Resources

- **Extreme Injector**: https://github.com/master131/ExtremeInjector
- **Timelapse README**: `g:\mapestory\backup-zips\Timelapse-master\README.md`
- **Memory Addresses**: `Timelapse\Addresses.h` (may need updating for your build)

---

**Ready to inject?** Build the DLL first with `.\build-timelapse.ps1` 🚀

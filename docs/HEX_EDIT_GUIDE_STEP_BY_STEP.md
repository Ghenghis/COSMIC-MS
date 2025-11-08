# Safe Hex Editing Guide - MapleStory v83 Client
## Test After EACH Edit to Avoid Breaking!

---

## 🎯 **What Can You Hex Edit?**

### **1. PIC/PIN Removal** (What you need now)
- Remove PIC popup at character selection
- Remove PIN popup at login
- Difficulty: ⭐⭐ Medium

### **2. Server IP Address**
- Change from 127.0.0.1 to custom IP
- Difficulty: ⭐ Easy

### **3. Speed Hacks**
- Remove movement speed cap
- Remove attack speed cap
- Difficulty: ⭐⭐⭐ Hard

### **4. Window Mode**
- Force windowed mode
- Difficulty: ⭐ Easy

### **5. Anti-Cheat Bypass**
- Remove HackShield/nProtect checks
- Difficulty: ⭐⭐⭐⭐ Very Hard

### **6. Resolution**
- Change game resolution (800x600 default)
- Difficulty: ⭐⭐ Medium

---

## ⚠️ **CRITICAL: Safe Editing Process**

### **Golden Rules:**
1. ✅ **ALWAYS backup before editing**
2. ✅ **Edit ONE thing at a time**
3. ✅ **Test IMMEDIATELY after each edit**
4. ✅ **If broken, restore backup and try different offset**
5. ✅ **Document what works**

---

## 📋 **Step-by-Step PIC/PIN Removal**

### **Step 0: Setup**

#### **Download Tools:**
1. **HxD Hex Editor**: https://mh-nexus.de/en/hxd/
2. Install it

#### **Create Backups:**
```
1. Copy MapleStory.exe → MapleStory_ORIGINAL.exe
2. Copy MapleStory.exe → MapleStory_WORKING.exe
3. Work on MapleStory.exe
```

---

## 🔧 **EDIT #1: Remove PIC Check (Test First!)**

### **What it does:**
Removes the popup that appears at character selection

### **Steps:**

#### 1. Open Client in HxD
```
File → Open → g:\mapestory\MapleStory.exe
```

#### 2. Search for PIC Pattern
```
Search → Find (Ctrl+F)
Type: Hex-values
Search for: 74 ?? 8B ?? ?? ?? ?? ?? 85

Where ?? = any byte (wildcard)
```

#### 3. What You'll Find
You should see something like:
```
Address: 004A2B30 (varies by client!)
74 0F 8B 45 FC 85 C0 75 ...
^^ This is the conditional jump (JE = Jump if Equal)
```

#### 4. Make the Edit
```
Change: 74 0F
To:     EB 0F

74 = JE (Jump if Equal) - conditional
EB = JMP (Jump) - unconditional (always skip PIC)
```

**Keep the second byte (0F) the same!**

#### 5. Save
```
File → Save (Ctrl+S)
```

#### 6. ✅ **TEST IMMEDIATELY!**
```
1. Close HxD
2. Double-click MapleStory.exe
3. Login to server
4. Try to select a character
5. Does PIC popup appear?
   - NO = ✅ SUCCESS! Continue to Edit #2
   - YES = ❌ FAILED - Restore backup, try different offset
   - CRASH = ❌ BROKE EXE - Restore backup
```

---

## 🔧 **EDIT #2: Remove PIN Check (Only if Edit #1 Worked!)**

### **What it does:**
Removes PIN popup at login screen

### **Steps:**

#### 1. Open WORKING exe (if Edit #1 succeeded)
```
File → Open → g:\mapestory\MapleStory.exe
(The one you just edited successfully)
```

#### 2. Search for PIN Pattern
```
Search → Find (Ctrl+F)
Type: Hex-values
Search for: 75 ?? 8D ?? ?? ?? ?? ?? 50
```

#### 3. What You'll Find
```
Address: 004D5F20 (example, varies!)
75 12 8D 4D F0 50 ...
^^ This is JNZ (Jump if Not Zero)
```

#### 4. Make the Edit
```
Change: 75 12
To:     EB 12

75 = JNZ (Jump if Not Zero) - conditional
EB = JMP (Jump) - unconditional
```

#### 5. Save
```
File → Save (Ctrl+S)
```

#### 6. ✅ **TEST IMMEDIATELY!**
```
1. Close HxD
2. Double-click MapleStory.exe
3. Login to server
4. Does PIN popup appear?
   - NO = ✅ SUCCESS! Both edits work!
   - YES = ❌ This edit failed, but Edit #1 still works
   - CRASH = ❌ Restore to after Edit #1
```

---

## 🔧 **EDIT #3: Change Server IP (Optional)**

### **Only do this if #1 and #2 worked!**

#### 1. Search for IP
```
Search → Find (Ctrl+F)
Type: Text-string
Search for: 127.0.0.1

You'll find 3 occurrences together
```

#### 2. Make the Edit
```
Change all 3 occurrences:
127.0.0.1 → 192.168.1.100 (your IP)

IMPORTANT: 
- New IP must be SAME LENGTH or shorter!
- Pad with NULL bytes (00) if shorter
- Example: 192.168.1.1 (10 chars) vs 127.0.0.1 (9 chars)
  Write: 192.168.1.1 then add 00 at end
```

#### 3. Save and Test
```
1. Save
2. Test connection to your server IP
3. If broken, restore previous working version
```

---

## 📊 **Testing Checklist After Each Edit**

### **Test Matrix:**

| Test | What to Check | Pass/Fail |
|------|---------------|-----------|
| **1. Exe Launches** | Double-click exe, does it start? | ☐ |
| **2. Connects to Server** | Does login screen appear? | ☐ |
| **3. Login Works** | Can you enter username/password? | ☐ |
| **4. Character List** | Can you see character selection? | ☐ |
| **5. No Popups** | PIC/PIN popups gone? | ☐ |
| **6. Character Loads** | Can you enter the game? | ☐ |
| **7. Gameplay** | Can you move/attack? | ☐ |

**If ANY test fails, restore backup and try different approach!**

---

## 🛠️ **Common Hex Patterns**

### **Jump Instructions (Most Important):**
```
74 = JE  (Jump if Equal)        → Change to EB (always jump)
75 = JNZ (Jump if Not Zero)     → Change to EB (always jump)
76 = JBE (Jump if Below/Equal)  → Change to EB (always jump)
77 = JA  (Jump if Above)        → Change to EB (always jump)

EB = JMP (Unconditional jump - always executes)
90 = NOP (No Operation - does nothing, safe filler)
```

### **Text Replacements:**
```
Text strings must:
- Be same length or shorter
- End with 00 (NULL terminator)
- Not break surrounding code
```

---

## 🔍 **How to Find What to Edit**

### **Method 1: Known Patterns (Fastest)**
Search for common hex patterns (like I provided above)

### **Method 2: String Search**
Search for error messages or UI text, then work backwards

### **Method 3: Debugger (Advanced)**
Use x64dbg to find the exact function that shows PIC/PIN

### **Method 4: Community Research**
Check v83 forums/Discord for known offsets

---

## ⚠️ **Signs You Broke Something**

| Symptom | What You Broke | Solution |
|---------|----------------|----------|
| **Exe won't start** | Critical code section | Restore backup |
| **Immediate crash** | Bad jump/instruction | Restore backup |
| **Connects but crashes** | Network validation | Restore backup |
| **Black screen** | Graphics initialization | Restore backup |
| **Weird graphics** | Memory addresses | Restore backup |

---

## 📝 **Document Your Changes**

Create a log file: `g:\mapestory\hex_edit_log.txt`

```
Edit #1: PIC Removal
Date: 2025-11-08
Offset: 004A2B30
Changed: 74 0F → EB 0F
Result: ✅ SUCCESS - No more PIC popup
Tested: Character selection works

Edit #2: PIN Removal  
Date: 2025-11-08
Offset: 004D5F20
Changed: 75 12 → EB 12
Result: ✅ SUCCESS - No more PIN popup
Tested: Login works

Edit #3: Server IP
Date: 2025-11-08
Offset: 00523A40, 00523A50, 00523A60
Changed: 127.0.0.1 → 192.168.1.5
Result: ✅ SUCCESS - Connects to custom IP
Tested: Login successful
```

---

## 🎯 **Your Specific Case: PIC/PIN Removal**

### **Recommended Order:**

1. ✅ **Edit #1: PIC Check** (do first, test)
2. ✅ **Edit #2: PIN Check** (do second, test)
3. ⏸️ **Stop here if both work!**

### **Why This Order:**
- PIC is what you see in the screenshot (character selection)
- PIN is at login (less critical if PIC works)
- Test separately so you know which edit works

---

## 🚀 **Quick Start Commands**

### **Create Backups:**
```powershell
cd g:\mapestory
Copy-Item MapleStory.exe MapleStory_ORIGINAL.exe
Copy-Item MapleStory.exe MapleStory_BACKUP_$(Get-Date -Format 'yyyyMMdd_HHmmss').exe
```

### **Restore if Broken:**
```powershell
cd g:\mapestory
Remove-Item MapleStory.exe
Copy-Item MapleStory_ORIGINAL.exe MapleStory.exe
```

---

## 📚 **Alternative: Use Pre-Patched Client**

If hex editing is too risky, ask in these communities:

1. **Cosmic Discord** - Ask for PIC/PIN disabled client
2. **RageZone Forums** - v83 section
3. **UnknownDev Discord** - Private server community

They often have pre-patched clients ready to go!

---

## ✅ **Summary: Safe Workflow**

```
1. BACKUP original exe
2. Make ONE edit
3. SAVE
4. TEST immediately
5. If WORKS → Document and continue
6. If BROKEN → Restore backup, try different offset
7. Repeat for next edit
```

**Never make multiple edits without testing in between!**

---

## 🎓 **Learning Resources**

- **Hex Editing Basics**: https://en.wikipedia.org/wiki/Hex_editor
- **x86 Assembly**: Learn jump instructions (JE, JNZ, JMP, etc.)
- **MapleStory Modding**: RageZone forums
- **Debugging**: x64dbg tutorials

---

**Good luck with your hex edits! Remember: ONE EDIT, TEST, REPEAT!** 🔧

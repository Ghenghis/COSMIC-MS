# MapleStory Automation Tools Setup Guide

**Status**: 🚧 In Progress  
**Date**: November 7, 2025  
**Priority**: Timelapse → Auto Maple → MapleAITrainer

---

## 📦 Available Tools

### 1. **Timelapse** - MapleStory v83 Trainer (C#)
**Location**: `g:\mapestory\backup-zips\Timelapse-master\`  
**Type**: Memory editing/hacking trainer  
**Platform**: Windows (.NET Framework)

**Features**:
- ✅ Auto-login (bypass PIN/PIC)
- ✅ Bots (auto-attack, auto-loot, auto-CC/CS)
- ✅ Hacks (speed, fly, god mode, mob vac)
- ✅ Packet manipulation
- ✅ Map rusher with pathfinding
- ✅ Item filters

**Tech Stack**:
- C++/CLI (managed + unmanaged code)
- Windows Forms UI
- Memory injection/code caves
- WZ file parsing

**Setup Status**: 🔴 Not Started

---

### 2. **Auto Maple** - AI Bot with ML (Python)
**Location**: `g:\mapestory\backup-zips\auto-maple-main\`  
**Type**: Intelligent automation bot  
**Platform**: Cross-platform Python

**Features**:
- ✅ OpenCV template matching (minimap tracking)
- ✅ TensorFlow rune solver (arrow puzzles)
- ✅ A* pathfinding with quadtree layouts
- ✅ CSV-based routines (user-created farming routes)
- ✅ Command books (class-specific abilities)
- ✅ Automated movement and combat

**Tech Stack**:
- Python 3.x
- TensorFlow (GPU acceleration via CUDA)
- OpenCV (computer vision)
- Custom CSV parser

**Setup Status**: 🔴 Not Started

---

### 3. **MapleAITrainer** - Reinforcement Learning Bot (Python)
**Location**: `g:\mapestory\backup-zips\MapleAITrainer-main\`  
**Type**: RL-based training optimizer  
**Platform**: Python

**Features**:
- ✅ Stable Baselines3 (PPO algorithm)
- ✅ Screen capture + OCR reward system
- ✅ Multi-discrete action space (movement/attack/jump)
- ✅ TensorBoard metrics visualization
- ✅ CNN policy for pixel-based input
- ✅ Self-learning farm optimization

**Tech Stack**:
- Python 3.11
- Stable Baselines3 (RL framework)
- Tesseract OCR
- Gymnasium (OpenAI Gym)
- TensorBoard

**Setup Status**: 🔴 Not Started

---

## 🎯 Setup Plan

### Phase 1: Timelapse (Priority 1)

#### Prerequisites
- [ ] Visual Studio 2019/2022 (C++/CLI workload)
- [ ] .NET Framework 4.7.2+
- [ ] Extreme Injector (for DLL injection)

#### Setup Steps
1. **Extract Timelapse**
   ```powershell
   # Already extracted to:
   g:\mapestory\backup-zips\Timelapse-master\
   ```

2. **Open Solution**
   ```powershell
   # Open Timelapse.sln in Visual Studio
   start "g:\mapestory\backup-zips\Timelapse-master\Timelapse.sln"
   ```

3. **Configure Build**
   - Set configuration to **Release | x86**
   - Restore NuGet packages
   - Build solution

4. **Setup Injection**
   - Download Extreme Injector
   - Configure stealth inject option
   - Test injection into MapleStory client

5. **Configuration**
   - Set MapleStory client path
   - Configure memory offsets (v83 specific)
   - Test basic features

#### Expected Output
- `Timelapse.exe` - Main trainer application
- `Timelapse.dll` - Injectable library (if using DLL mode)

---

### Phase 2: Auto Maple (Priority 2)

#### Prerequisites
- [ ] Python 3.8-3.11
- [ ] NVIDIA CUDA Toolkit (for TensorFlow GPU)
- [ ] Git for Windows

#### Setup Steps
1. **Extract Auto Maple**
   ```powershell
   cd g:\mapestory
   # Already extracted to backup-zips\auto-maple-main\
   
   # Copy to working directory
   Copy-Item -Recurse backup-zips\auto-maple-main\ .\auto-maple\
   ```

2. **Create Virtual Environment**
   ```powershell
   cd g:\mapestory\auto-maple
   python -m venv venv
   .\venv\Scripts\Activate.ps1
   ```

3. **Install Dependencies**
   ```powershell
   python -m pip install --upgrade pip
   pip install -r requirements.txt
   ```

4. **Download TensorFlow Models**
   - Download from: https://drive.google.com/drive/folders/1SPdTNF4KZczoWyWTgfyTBRvLvy7WSGpu
   - Extract "models" folder to `g:\mapestory\auto-maple\assets\`

5. **Configure Settings**
   - Edit `settings.py`
   - Set MapleStory window title
   - Configure key mappings
   - Set resolution/minimap bounds

6. **Create Desktop Shortcut**
   ```powershell
   python setup.py
   ```

7. **Test Basic Features**
   - Run Auto Maple
   - Verify minimap detection
   - Test simple routine

#### Expected Output
- Minimap tracking working
- Character position detected
- Simple movement commands working

---

### Phase 3: MapleAITrainer (Priority 3)

#### Prerequisites
- [ ] Python 3.11
- [ ] Tesseract OCR
- [ ] CUDA Toolkit (optional, for GPU acceleration)

#### Setup Steps
1. **Install Tesseract OCR**
   ```powershell
   # Download from: https://github.com/UB-Mannheim/tesseract/wiki
   # Install to default location: C:\Program Files\Tesseract-OCR\
   
   # Add to PATH
   $env:PATH += ";C:\Program Files\Tesseract-OCR"
   ```

2. **Extract MapleAITrainer**
   ```powershell
   cd g:\mapestory
   Copy-Item -Recurse backup-zips\MapleAITrainer-main\ .\MapleAITrainer\
   ```

3. **Create Virtual Environment**
   ```powershell
   cd g:\mapestory\MapleAITrainer
   python -m venv venv
   .\venv\Scripts\Activate.ps1
   ```

4. **Install Dependencies**
   ```powershell
   pip install -r requirements.txt
   ```

5. **Verify Environment**
   ```powershell
   python check_env.py
   ```

6. **Test Environment**
   ```powershell
   python test_env.py
   ```

7. **Run Training** (Optional)
   ```powershell
   python train.py
   ```

8. **Load Pre-trained Model**
   ```powershell
   python run_latest.py
   ```

9. **Monitor with TensorBoard**
   ```powershell
   tensorboard --logdir .\logs\
   # Open: http://localhost:6006
   ```

#### Expected Output
- Environment validated
- Screen capture working
- OCR reading HP/EXP correctly
- Model training (or running pre-trained)

---

## 🔧 Common Requirements

### All Tools
- **Operating System**: Windows 10/11
- **MapleStory v83 Client**: Must be running
- **Screen Resolution**: 1920x1080 recommended (adjustable)

### Python Tools (Auto Maple + MapleAITrainer)
- **Python**: 3.8-3.11 (3.11 for MapleAITrainer)
- **CUDA Toolkit**: For GPU acceleration
- **Virtual Environment**: Isolated dependencies

### C# Tools (Timelapse)
- **Visual Studio**: 2019 or 2022
- **.NET Framework**: 4.7.2+
- **Injection Tool**: Extreme Injector or similar

---

## ⚠️ Important Notes

### Security Considerations
1. **Anti-virus**: These tools may trigger AV warnings (memory manipulation)
2. **Server Rules**: Check if automation is allowed on your server
3. **Backups**: Always backup characters before testing new tools

### Compatibility
- All tools designed for **MapleStory v83**
- Cosmic server compatibility: ✅ Should work
- Memory offsets may need adjustment for specific builds

### Performance
- **Auto Maple**: CPU-intensive (OpenCV processing)
- **MapleAITrainer**: GPU recommended (TensorFlow training)
- **Timelapse**: Lightweight (direct memory access)

---

## 📝 Next Steps

### Immediate Actions
1. ✅ Document all three projects
2. ⏳ Setup Timelapse (Phase 1)
3. ⏳ Test basic Timelapse features
4. ⏳ Setup Auto Maple (Phase 2)
5. ⏳ Create simple Auto Maple routine
6. ⏳ Setup MapleAITrainer (Phase 3)

### Future Enhancements
- Integrate tools with Cosmic server
- Create custom routines for v83 maps
- Train RL models for specific classes
- Document best farming routes

---

## 📚 Resources

### Documentation
- **Timelapse**: See TODO list in README.md
- **Auto Maple**: [Resources Repository](https://github.com/tanjeffreyz/auto-maple-resources)
- **MapleAITrainer**: Built-in scripts (check_env.py, test_env.py)

### Community
- MapleStory Private Server forums
- Auto Maple GitHub discussions
- v83 trainer communities

---

## ✅ Status Tracker

| Tool | Setup | Testing | Documentation | Status |
|------|-------|---------|---------------|--------|
| Timelapse | ⬜ | ⬜ | ✅ | 🔴 Not Started |
| Auto Maple | ⬜ | ⬜ | ✅ | 🔴 Not Started |
| MapleAITrainer | ⬜ | ⬜ | ✅ | 🔴 Not Started |

**Last Updated**: November 7, 2025  
**Next Milestone**: Timelapse Build & Injection Test

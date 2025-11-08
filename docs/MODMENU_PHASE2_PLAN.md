# 🎨 Phase 2 - Advanced Character Customization

**Status**: 🚀 **READY TO START**  
**Date**: November 2025  
**Version**: 2.0.0  
**Phase 1 Prerequisites**: ✅ Complete

---

## Executive Summary

Phase 2 enhances the ModMenu Registration System with advanced character customization features including appearance options, fame/guild integration, quest completion, map unlocks, and expanded equipment presets.

### Phase 2 Goals
- ✨ Character appearance customization (hair, face, skin color)
- 🌟 Fame and guild system integration
- 📜 Quest completion on character creation
- 🗺️ Map unlock system
- ⚔️ Advanced equipment sets and presets
- 🎯 Enhanced user experience

**Estimated Time**: 20-25 hours across 6 tasks

---

## Task Breakdown

### Task 1: Character Appearance System (5-6 hours) 🎨

**Objective**: Add hair, face, and skin color customization to character creation

#### Subtask 1.1: Database Schema Review
- [ ] Review `characters` table for appearance columns
- [ ] Identify fields: `hair`, `face`, `skincolor`
- [ ] Understand valid ranges for v83
- [ ] Document appearance ID ranges

**Fields**:
- `hair` (INT): Hair style ID
- `face` (INT): Face style ID  
- `skincolor` (TINYINT): Skin color (0-4)

#### Subtask 1.2: Appearance Data Collection
- [ ] Research valid v83 hair IDs by gender
- [ ] Research valid v83 face IDs by gender
- [ ] Create `appearance-data.js` with appearance options
- [ ] Add preview images/thumbnails (optional)

**Data Structure**:
```javascript
const appearanceData = {
  male: {
    hair: [
      { id: 30000, name: "Black Toben", image: "/images/hair/30000.png" },
      { id: 30020, name: "Black Buzz Cut", image: "/images/hair/30020.png" },
      // ... more options
    ],
    face: [
      { id: 20000, name: "Motivated Look", image: "/images/face/20000.png" },
      { id: 20001, name: "Perplexed Stare", image: "/images/face/20001.png" },
      // ... more options
    ]
  },
  female: {
    hair: [
      { id: 31000, name: "Black Toben", image: "/images/hair/31000.png" },
      // ... more options
    ],
    face: [
      { id: 21000, name: "Motivated Look", image: "/images/face/21000.png" },
      // ... more options
    ]
  },
  skinColors: [
    { id: 0, name: "Light", color: "#F5D7B8" },
    { id: 1, name: "Tanned", color: "#DEAD91" },
    { id: 2, name: "Dark", color: "#C78C5F" },
    { id: 3, name: "Pale", color: "#FFE4D6" },
    { id: 4, name: "Ashen", color: "#E8E1CF" }
  ]
};
```

#### Subtask 1.3: Frontend UI - Appearance Step
- [ ] Add new Step 2.5: "Appearance" (between Character Name and Skills)
- [ ] Create appearance selection UI in `index-enhanced.html`
- [ ] Add gender-based hair/face filtering
- [ ] Add skin color selector with visual preview
- [ ] Add preview character sprite (optional enhancement)

**HTML Structure**:
```html
<div id="step2-appearance" class="step-content" style="display: none;">
  <h2>Customize Appearance</h2>
  
  <div class="appearance-section">
    <h3>Hair Style</h3>
    <div id="hair-grid" class="appearance-grid">
      <!-- Dynamic hair options -->
    </div>
  </div>
  
  <div class="appearance-section">
    <h3>Face Style</h3>
    <div id="face-grid" class="appearance-grid">
      <!-- Dynamic face options -->
    </div>
  </div>
  
  <div class="appearance-section">
    <h3>Skin Color</h3>
    <div id="skin-selector" class="skin-colors">
      <!-- Skin color buttons -->
    </div>
  </div>
  
  <div class="character-preview" id="character-preview">
    <!-- Optional: Preview sprite -->
  </div>
</div>
```

#### Subtask 1.4: Frontend JavaScript - Appearance Logic
- [ ] Add `loadAppearanceOptions()` function
- [ ] Add `selectHair(hairId)` function
- [ ] Add `selectFace(faceId)` function
- [ ] Add `selectSkinColor(colorId)` function
- [ ] Filter options by gender from Step 2
- [ ] Update navigation to include appearance step
- [ ] Add appearance data to summary generation

**Functions in `registration-enhanced.js`**:
```javascript
// Load appearance options based on gender
function loadAppearanceOptions(gender) { }

// Handle hair selection
function selectHair(hairId) { }

// Handle face selection  
function selectFace(faceId) { }

// Handle skin color selection
function selectSkinColor(colorId) { }

// Update character preview (optional)
function updateCharacterPreview() { }
```

#### Subtask 1.5: Backend Integration - Appearance
- [ ] Update `server.js` character creation
- [ ] Include `hair`, `face`, `skincolor` in INSERT query
- [ ] Add validation for appearance IDs
- [ ] Test appearance data persistence

**Backend Changes**:
```javascript
// In createCharacter function
const { hair, face, skincolor } = req.body.appearance;

const createCharQuery = `
  INSERT INTO characters (accountid, name, level, job, str, dex, int, luk, 
    hp, mp, maxhp, maxmp, meso, hair, face, skincolor, gender)
  VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
`;
```

#### Subtask 1.6: CSS Styling - Appearance
- [ ] Style appearance grid layout
- [ ] Style hair/face selection cards
- [ ] Style skin color buttons
- [ ] Add hover and selected states
- [ ] Make responsive for mobile

**Deliverables**:
- [ ] `appearance-data.js` created
- [ ] Appearance step added to UI
- [ ] All appearance functions working
- [ ] Backend persists appearance data
- [ ] Visual preview working (optional)
- [ ] Mobile responsive

---

### Task 2: Fame & Guild Integration (3-4 hours) 🌟

**Objective**: Add fame points and optional guild creation/joining

#### Subtask 2.1: Database Schema Review
- [ ] Review `characters` table for `fame` column
- [ ] Review `guilds` table structure
- [ ] Review `guildcharacters` table for membership
- [ ] Document guild system requirements

#### Subtask 2.2: Fame System
- [ ] Add fame input to character customization
- [ ] Add fame presets (0, 100, 500, 1000, Max)
- [ ] Add custom fame input (0-30000)
- [ ] Update backend to set fame value
- [ ] Add fame to summary display

**Frontend**:
```html
<div class="fame-section">
  <h3>Starting Fame</h3>
  <div class="fame-presets">
    <button onclick="setFame(0)">None (0)</button>
    <button onclick="setFame(100)">Low (100)</button>
    <button onclick="setFame(500)">Medium (500)</button>
    <button onclick="setFame(1000)">High (1000)</button>
    <button onclick="setFame(30000)">Max (30000)</button>
  </div>
  <input type="number" id="custom-fame" min="0" max="30000" />
</div>
```

#### Subtask 2.3: Guild System (Optional Feature)
- [ ] Add "Create/Join Guild" option
- [ ] Add guild name input
- [ ] Add guild creation logic (if not exists)
- [ ] Add guild membership logic
- [ ] Handle guild rank assignment
- [ ] Add validation for guild names

**Note**: Guild system is optional and can be Phase 3 if time-constrained

**Deliverables**:
- [ ] Fame system implemented
- [ ] Fame presets working
- [ ] Backend persists fame
- [ ] Guild system designed (implemented if time permits)

---

### Task 3: Quest Completion System (4-5 hours) 📜

**Objective**: Allow marking quests as completed on character creation

#### Subtask 3.1: Database Schema Review
- [ ] Review `queststatuses` table structure
- [ ] Understand quest completion fields
- [ ] Identify key quests to offer
- [ ] Research quest ID ranges

**Table Structure**:
```sql
CREATE TABLE queststatuses (
  queststatusid INT AUTO_INCREMENT PRIMARY KEY,
  characterid INT NOT NULL,
  quest INT NOT NULL,
  status TINYINT NOT NULL,  -- 0=not started, 1=in progress, 2=completed
  time INT NOT NULL,
  forfeited INT DEFAULT 0
);
```

#### Subtask 3.2: Quest Data Collection
- [ ] Create `quest-data.js` with common quests
- [ ] Categorize quests (job, exploration, event, etc.)
- [ ] Add quest descriptions
- [ ] Add quest prerequisites/dependencies

**Data Structure**:
```javascript
const questPresets = {
  beginner: [
    { id: 1000, name: "Becoming a Beginner", status: 2 },
    { id: 1001, name: "First Steps", status: 2 }
  ],
  warrior: [
    { id: 1010, name: "Warrior Job Advancement", status: 2 }
  ],
  explorer: [
    { id: 2000, name: "Victoria Island Explorer", status: 2 },
    { id: 2001, name: "Ellinia Tour", status: 2 }
  ],
  // Preset bundles
  presets: {
    none: [],
    basic: [1000, 1001],
    jobAdvancement: [1000, 1001, 1010, 1020, 1030, 1040],
    explorer: [2000, 2001, 2002, 2003],
    allMainQuests: [/* all major quest IDs */]
  }
};
```

#### Subtask 3.3: Frontend UI - Quest Selection
- [ ] Add quest selection step/section
- [ ] Display quest presets
- [ ] Allow individual quest selection
- [ ] Show quest descriptions
- [ ] Add "Complete All" option
- [ ] Update summary with quest count

**HTML Structure**:
```html
<div class="quest-section">
  <h3>Quest Completion</h3>
  
  <div class="quest-presets">
    <button onclick="applyQuestPreset('none')">None</button>
    <button onclick="applyQuestPreset('basic')">Basic Quests</button>
    <button onclick="applyQuestPreset('jobAdvancement')">Job Advancement</button>
    <button onclick="applyQuestPreset('explorer')">Explorer Quests</button>
    <button onclick="applyQuestPreset('allMainQuests')">All Main Quests</button>
  </div>
  
  <div class="quest-categories">
    <div class="category" data-category="beginner">
      <h4>Beginner Quests</h4>
      <div class="quest-list">
        <!-- Individual quests -->
      </div>
    </div>
  </div>
</div>
```

#### Subtask 3.4: Frontend JavaScript - Quest Logic
- [ ] Add `loadQuestData()` function
- [ ] Add `applyQuestPreset(presetName)` function
- [ ] Add `toggleQuest(questId)` function
- [ ] Add quest validation
- [ ] Add quest summary display

#### Subtask 3.5: Backend Integration - Quest Completion
- [ ] Create `insertQuestCompletion()` function
- [ ] Batch insert completed quests
- [ ] Set completion timestamp
- [ ] Handle quest dependencies
- [ ] Add error handling

**Backend Function**:
```javascript
async function insertQuestCompletions(characterId, questIds, connection) {
  const timestamp = Math.floor(Date.now() / 1000);
  const questValues = questIds.map(questId => 
    [characterId, questId, 2, timestamp, 0]
  );
  
  await connection.query(
    'INSERT INTO queststatuses (characterid, quest, status, time, forfeited) VALUES ?',
    [questValues]
  );
}
```

**Deliverables**:
- [ ] `quest-data.js` created
- [ ] Quest selection UI working
- [ ] Quest presets functional
- [ ] Backend inserts quest completions
- [ ] Quest summary displays correctly

---

### Task 4: Map Unlock System (3-4 hours) 🗺️

**Objective**: Unlock maps (teleport locations) for created characters

#### Subtask 4.1: Database Schema Review
- [ ] Review `keymap` table for saved locations
- [ ] Review `monsterbook` table (if using for map tracking)
- [ ] Research map unlock mechanisms in v83
- [ ] Identify key maps to unlock

**Note**: Map unlocks may use `keymap` table for saved locations or custom table

#### Subtask 4.2: Map Data Collection
- [ ] Create `map-data.js` with major maps
- [ ] Categorize maps (towns, dungeons, training, bosses)
- [ ] Add map descriptions
- [ ] Create map unlock presets

**Data Structure**:
```javascript
const mapPresets = {
  towns: [
    { id: 100000000, name: "Henesys" },
    { id: 101000000, name: "Ellinia" },
    { id: 102000000, name: "Perion" },
    { id: 103000000, name: "Kerning City" },
    { id: 104000000, name: "Lith Harbor" }
  ],
  training: [
    { id: 104040000, name: "Ant Tunnel" },
    { id: 211040300, name: "Temple of Time" }
  ],
  bosses: [
    { id: 280030000, name: "Zakum Altar" },
    { id: 270050100, name: "Horntail Cave" }
  ],
  presets: {
    none: [],
    mainTowns: [100000000, 101000000, 102000000, 103000000, 104000000],
    allTowns: [/* all town map IDs */],
    trainingMaps: [/* training map IDs */],
    everything: [/* all map IDs */]
  }
};
```

#### Subtask 4.3: Frontend UI - Map Selection
- [ ] Add map unlock section
- [ ] Display map presets
- [ ] Show map categories
- [ ] Allow individual map selection
- [ ] Update summary with map count

#### Subtask 4.4: Backend Integration - Map Unlocks
- [ ] Determine map unlock storage method
- [ ] Create unlock function (keymap or custom)
- [ ] Batch insert map unlocks
- [ ] Test map accessibility in-game

**Deliverables**:
- [ ] `map-data.js` created
- [ ] Map unlock UI working
- [ ] Map presets functional
- [ ] Backend unlocks maps
- [ ] In-game verification successful

---

### Task 5: Advanced Equipment Sets (4-5 hours) ⚔️

**Objective**: Expand equipment options with more sets and customization

#### Subtask 5.1: Equipment Set Expansion
- [ ] Add "Godly" equipment set (max stats)
- [ ] Add job-specific optimal sets
- [ ] Add beginner-friendly sets
- [ ] Add boss equipment sets
- [ ] Add PvP-focused sets

**New Equipment Sets**:
```javascript
const advancedEquipmentSets = {
  godly: {
    name: "Godly Set",
    description: "Maximum stats for all equipment",
    items: [
      { id: 1002419, quantity: 1, stats: { str: 127, dex: 127, int: 127, luk: 127, watk: 10, matk: 10, wdef: 500, mdef: 500, hp: 1000, mp: 1000 } },
      // ... all slots with max stats
    ]
  },
  warriorOptimal: {
    name: "Optimal Warrior",
    description: "Best-in-slot for Warriors",
    items: [/* warrior-optimized equipment */]
  },
  mageOptimal: {
    name: "Optimal Mage",
    description: "Best-in-slot for Mages",
    items: [/* mage-optimized equipment */]
  },
  // ... more sets
};
```

#### Subtask 5.2: Equipment Search Enhancement
- [ ] Add advanced filters (job, level, type)
- [ ] Add stat sorting
- [ ] Add equipment comparison
- [ ] Add favorites/bookmarks
- [ ] Improve search performance

#### Subtask 5.3: Custom Equipment Stats
- [ ] Add ability to customize equipment stats
- [ ] Add stat sliders for selected items
- [ ] Add stat presets (low/med/high/max)
- [ ] Add validation for stat ranges
- [ ] Update backend to handle custom stats

**UI for Custom Stats**:
```html
<div class="custom-stats-editor">
  <h4>Customize Stats</h4>
  <div class="stat-slider">
    <label>STR: <span id="str-value">0</span></label>
    <input type="range" min="0" max="127" value="0" oninput="updateStat('str', this.value)" />
  </div>
  <!-- Similar for DEX, INT, LUK, WATK, etc. -->
</div>
```

#### Subtask 5.4: Equipment Templates
- [ ] Allow saving custom equipment sets
- [ ] Add "Save Current Set" button
- [ ] Store templates in localStorage
- [ ] Add "Load Template" functionality
- [ ] Add template sharing (export/import JSON)

**Deliverables**:
- [ ] 5+ new equipment sets added
- [ ] Advanced search/filter working
- [ ] Custom stats editor functional
- [ ] Equipment templates implemented
- [ ] Backend handles custom stats

---

### Task 6: Testing & Documentation (3-4 hours) ✅

**Objective**: Comprehensive testing and documentation for Phase 2

#### Subtask 6.1: Unit Testing
- [ ] Test appearance functions
- [ ] Test fame system
- [ ] Test quest completion
- [ ] Test map unlocks
- [ ] Test equipment sets
- [ ] Test validation rules

#### Subtask 6.2: Integration Testing
- [ ] Test complete registration flow with all features
- [ ] Test database operations
- [ ] Test data persistence
- [ ] Test error handling
- [ ] Test transaction rollback

#### Subtask 6.3: Database Verification
- [ ] Verify appearance data in characters table
- [ ] Verify fame values
- [ ] Verify quest completions in queststatuses
- [ ] Verify map unlocks
- [ ] Verify equipment with custom stats

**SQL Verification Queries**:
```sql
-- Verify character with all Phase 2 features
SELECT c.*, 
  (SELECT COUNT(*) FROM queststatuses WHERE characterid = c.id) as quest_count,
  (SELECT COUNT(*) FROM keymap WHERE characterid = c.id) as map_count
FROM characters c 
WHERE c.name = 'TestCharacter';

-- Verify appearance
SELECT name, hair, face, skincolor, gender FROM characters WHERE name = 'TestCharacter';

-- Verify quests
SELECT quest, status, time FROM queststatuses WHERE characterid = ? ORDER BY quest;

-- Verify equipment stats
SELECT ie.*, ii.itemid 
FROM inventoryequipment ie
JOIN inventoryitems ii ON ie.inventoryitemid = ii.inventoryitemid
WHERE ii.characterid = ?;
```

#### Subtask 6.4: Cross-Browser Testing
- [ ] Test Chrome
- [ ] Test Firefox
- [ ] Test Edge
- [ ] Test Safari (if available)

#### Subtask 6.5: Mobile Testing
- [ ] Test on iPhone
- [ ] Test on Android
- [ ] Test on iPad/tablet
- [ ] Verify touch interactions

#### Subtask 6.6: Performance Testing
- [ ] Measure registration time (target: <3s with all features)
- [ ] Test with multiple equipment sets
- [ ] Test with many quests selected
- [ ] Monitor database query performance

#### Subtask 6.7: Documentation
- [ ] Update `PHASE2_COMPLETE.md`
- [ ] Create Phase 2 testing checklist
- [ ] Update main README
- [ ] Document new features
- [ ] Create user guide for new features

**Deliverables**:
- [ ] All tests passing
- [ ] Zero critical bugs
- [ ] Performance acceptable (<3s)
- [ ] Documentation complete
- [ ] Testing checklist created

---

## Phase 2 Success Criteria

### Must Have ✅
- [ ] Character appearance customization working
- [ ] Fame system implemented
- [ ] Quest completion functional
- [ ] Map unlock system working
- [ ] 5+ new equipment sets added
- [ ] All features tested and verified
- [ ] Database operations successful
- [ ] Mobile responsive
- [ ] Documentation complete

### Nice to Have 🌟
- [ ] Guild system integration
- [ ] Character preview sprite
- [ ] Equipment stat customization
- [ ] Equipment templates
- [ ] Quest dependency handling
- [ ] Map unlock verification UI

---

## Timeline & Milestones

**Week 1: Core Features (12-14 hours)**
- Days 1-2: Task 1 - Appearance System
- Days 3: Task 2 - Fame & Guild
- Days 4-5: Task 3 - Quest Completion

**Week 2: Advanced Features (8-10 hours)**
- Days 1-2: Task 4 - Map Unlocks
- Days 3: Task 5 - Equipment Sets
- Days 4: Task 6 - Testing & Documentation

**Total**: 20-25 hours over 2 weeks

---

## Next Steps

### Immediate Actions
1. ✅ Review this Phase 2 plan
2. [ ] Verify Phase 1 is fully operational
3. [ ] Start Task 1: Character Appearance System
4. [ ] Create feature branch: `feature/phase2-appearance`

### Getting Started
```powershell
# Verify Phase 1 working
cd g:\mapestory\web-registration
npm start
# Visit: http://localhost:3000/index-enhanced.html

# Create Phase 2 branch
git checkout -b feature/phase2-appearance

# Start with Task 1
# Create appearance-data.js
# Update HTML for appearance step
# Implement appearance functions
```

---

## Support & Resources

### Documentation References
- [Phase 1 Complete Report](../web-registration/PHASE1_COMPLETE.md)
- [ModMenu Index](00-MODMENU-INDEX.md)
- [Database Schema](02-DB-Schema-and-Migrations.md)

### Database Credentials
- **Host**: localhost:3306
- **Database**: cosmicms
- **User**: cosmic
- **Password**: cosmicDev!57

### Helpful Commands
```powershell
# Start server
cd g:\mapestory\scripts
.\start_server.ps1

# Check database
docker exec -it cosmicms-mysql57 mysql -ucosmic -pcosmicDev!57 cosmicms

# Verify tables
SHOW TABLES LIKE 'characters';
DESCRIBE characters;
```

---

**Ready to Start Phase 2?** 🚀  
**Begin with Task 1: Character Appearance System**

Let's make an even more amazing ModMenu! ✨

# Task 2: Backend Integration

**File**: `g:\mapestory\web-registration\server.js`  
**Estimated Time**: 3-5 hours  
**Dependencies**: Task 1 (Frontend) complete  
**Priority**: 🔴 CRITICAL

---

## Pre-Flight Checklist

Before starting:
- [ ] Task 1 (Frontend) completed and tested
- [ ] Database backup created
- [ ] Git branch created: `feature/modmenu-backend`
- [ ] Database schema reviewed
- [ ] Test database prepared

---

## Database Schema Review

### Tables Used
```sql
-- Inventory items (equipment, consumables)
inventoryitems (
    inventoryitemid INT PRIMARY KEY AUTO_INCREMENT,
    characterid INT,
    itemid INT,
    inventorytype INT,  -- -1=equipped, 1=equip, 2=use, 3=setup, 4=etc, 5=cash
    position INT,
    quantity INT,
    owner VARCHAR(13),
    expiration BIGINT
)

-- Equipment with stats
inventoryequipment (
    inventoryequipmentid INT PRIMARY KEY AUTO_INCREMENT,
    inventoryitemid INT,
    upgradeslots INT,
    level INT,
    str INT, dex INT, int INT, luk INT,
    hp INT, mp INT,
    watk INT, matk INT, wdef INT, mdef INT,
    acc INT, avoid INT,
    hands INT, speed INT, jump INT
)

-- Character mesos
characters.meso BIGINT

-- Account NX Cash
accounts.nxCredit INT,
accounts.maplePoints INT,
accounts.nxPrepaid INT
```

---

## Subtask 2.1: Equipment Insertion Endpoint ⏱️ 2 hours

### Step 1: Update Registration Endpoint

Add equipment handling to existing `/api/register` endpoint:

```javascript
app.post('/api/register', async (req, res) => {
    try {
        const { account, character, skills, equipment, mesos, nxCash } = req.body;
        
        // GUARD: Validate all required fields
        if (!account || !character) {
            return res.status(400).json({ error: 'Missing required fields' });
        }
        
        const connection = await pool.getConnection();
        
        try {
            await connection.beginTransaction();
            
            // Create account (existing code)
            const accountId = await createAccount(connection, account);
            
            // Create character with mesos (UPDATED)
            const characterId = await createCharacter(
                connection, 
                accountId, 
                character,
                mesos || 0  // NEW: Pass mesos
            );
            
            // Insert skills (existing code)
            await insertSkills(connection, characterId, skills);
            
            // NEW: Insert equipment
            if (equipment && Object.keys(equipment).length > 0) {
                await insertEquipment(connection, characterId, equipment);
            }
            
            // NEW: Set NX Cash
            if (nxCash && nxCash > 0) {
                await setNXCash(connection, accountId, nxCash);
            }
            
            await connection.commit();
            connection.release();
            
            res.json({
                success: true,
                accountId,
                characterId
            });
            
        } catch (error) {
            await connection.rollback();
            connection.release();
            throw error;
        }
        
    } catch (error) {
        console.error('Registration error:', error);
        res.status(500).json({ 
            error: 'Failed to create account',
            details: error.message 
        });
    }
});
```

**Testing Checklist**:
- [ ] Create account without equipment (should work)
- [ ] Create account with equipment (should insert)
- [ ] Test transaction rollback on error
- [ ] Verify all fields saved correctly

---

### Step 2: Create Equipment Insertion Function

```javascript
/**
 * Insert equipment items into character inventory
 * @param {Connection} connection - MySQL connection
 * @param {number} characterId - Character ID
 * @param {Object} equipment - Equipment object { itemId: quantity }
 * @returns {Promise<void>}
 */
async function insertEquipment(connection, characterId, equipment) {
    // GUARD: Validate inputs
    if (!characterId || !equipment) {
        throw new Error('Invalid equipment insertion parameters');
    }
    
    const inventoryItems = [];
    const equipmentItems = [];
    let position = 1;
    
    for (const [itemId, quantity] of Object.entries(equipment)) {
        const itemIdNum = parseInt(itemId);
        const quantityNum = parseInt(quantity);
        
        // GUARD: Validate item and quantity
        if (isNaN(itemIdNum) || isNaN(quantityNum) || quantityNum < 1) {
            console.warn(`Invalid item: ${itemId}, quantity: ${quantity}`);
            continue;
        }
        
        // Determine inventory type from item ID
        const inventoryType = getInventoryType(itemIdNum);
        
        // Add to inventory items array
        inventoryItems.push([
            characterId,
            itemIdNum,
            inventoryType,
            position++,
            quantityNum,
            '', // owner
            -1  // no expiration
        ]);
        
        // If it's equipment (not consumable), add stats
        if (inventoryType === 1 || inventoryType === -1) {
            equipmentItems.push({
                itemId: itemIdNum,
                position: position - 1
            });
        }
    }
    
    // GUARD: Check if we have items to insert
    if (inventoryItems.length === 0) {
        return; // Nothing to insert
    }
    
    // Insert inventory items
    const [inventoryResult] = await connection.query(
        `INSERT INTO inventoryitems 
         (characterid, itemid, inventorytype, position, quantity, owner, expiration) 
         VALUES ?`,
        [inventoryItems]
    );
    
    // Insert equipment stats if needed
    if (equipmentItems.length > 0) {
        const startId = inventoryResult.insertId;
        const equipStats = equipmentItems.map((item, index) => [
            startId + index,  // inventoryitemid
            0,  // upgradeslots
            0, 0, 0, 0, 0, 0, 0,  // level, str, dex, int, luk, hp, mp
            0, 0, 0, 0,  // watk, matk, wdef, mdef
            0, 0, 0, 0, 0  // acc, avoid, hands, speed, jump
        ]);
        
        await connection.query(
            `INSERT INTO inventoryequipment 
             (inventoryitemid, upgradeslots, level, str, dex, \`int\`, luk, hp, mp, 
              watk, matk, wdef, mdef, acc, avoid, hands, speed, jump) 
             VALUES ?`,
            [equipStats]
        );
    }
    
    console.log(`✓ Inserted ${inventoryItems.length} items for character ${characterId}`);
}

/**
 * Determine inventory type from item ID
 * @param {number} itemId - Item ID
 * @returns {number} Inventory type
 */
function getInventoryType(itemId) {
    const prefix = Math.floor(itemId / 1000000);
    
    switch(prefix) {
        case 1: return 1;  // Equipment
        case 2: return 2;  // Use
        case 3: return 3;  // Setup
        case 4: return 4;  // ETC
        case 5: return 5;  // Cash
        default: return 4; // Default to ETC
    }
}
```

**Testing Checklist**:
- [ ] Insert equipment items
- [ ] Insert consumable items
- [ ] Insert mixed items
- [ ] Verify inventory types correct
- [ ] Verify positions assigned
- [ ] Check equipment stats created

---

## Subtask 2.2: Mesos Setting ⏱️ 30 min

### Update Character Creation Function

```javascript
/**
 * Create character with stats and mesos
 * @param {Connection} connection - MySQL connection
 * @param {number} accountId - Account ID
 * @param {Object} character - Character data
 * @param {number} mesos - Starting mesos
 * @returns {Promise<number>} Character ID
 */
async function createCharacter(connection, accountId, character, mesos = 0) {
    // GUARD: Validate mesos range
    if (mesos < 0 || mesos > 999999999) {
        throw new Error('Mesos must be between 0 and 999,999,999');
    }
    
    const stats = calculateStats(character.jobClass, character.level, character.autoStats);
    
    const [charResult] = await connection.execute(
        `INSERT INTO characters 
        (accountid, world, name, level, exp, job, str, dex, luk, \`int\`, 
         hp, mp, maxhp, maxmp, meso, map, spawnpoint, gender)
        VALUES (?, 0, ?, ?, 0, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, 100000000, 0, 0)`,
        [
            accountId,
            character.name,
            character.level,
            character.jobClass,
            stats.str, stats.dex, stats.luk, stats.int,
            stats.hp, stats.mp, stats.maxhp, stats.maxmp,
            mesos  // NEW: Insert mesos
        ]
    );
    
    return charResult.insertId;
}
```

**Testing Checklist**:
- [ ] Create character with 0 mesos
- [ ] Create character with max mesos (999,999,999)
- [ ] Create character with custom amount
- [ ] Verify mesos saved correctly
- [ ] Test invalid mesos values (should reject)

---

## Subtask 2.3: NX Cash Setting ⏱️ 30 min

### Implementation

```javascript
/**
 * Set NX Cash for account
 * @param {Connection} connection - MySQL connection
 * @param {number} accountId - Account ID
 * @param {number} nxAmount - NX amount
 */
async function setNXCash(connection, accountId, nxAmount) {
    // GUARD: Validate NX amount
    if (nxAmount < 0 || nxAmount > 999999999) {
        throw new Error('NX Cash must be between 0 and 999,999,999');
    }
    
    // Update account with NX (split between credit and prepaid)
    await connection.execute(
        `UPDATE accounts 
         SET nxCredit = ?, nxPrepaid = ?, maplePoints = 0 
         WHERE id = ?`,
        [
            Math.floor(nxAmount / 2),  // Half to credit
            Math.ceil(nxAmount / 2),   // Half to prepaid
            accountId
        ]
    );
    
    console.log(`✓ Set NX Cash ${nxAmount} for account ${accountId}`);
}
```

**Testing Checklist**:
- [ ] Set NX cash
- [ ] Verify split between credit/prepaid
- [ ] Test with 0 NX
- [ ] Test with max NX
- [ ] Verify account updated

---

## Subtask 2.4: Enhanced Error Handling ⏱️ 1 hour

### Add Detailed Error Responses

```javascript
/**
 * Custom error class for registration errors
 */
class RegistrationError extends Error {
    constructor(message, code, details = {}) {
        super(message);
        this.name = 'RegistrationError';
        this.code = code;
        this.details = details;
    }
}

/**
 * Error handler middleware
 */
app.use((error, req, res, next) => {
    console.error('Error:', error);
    
    if (error instanceof RegistrationError) {
        return res.status(400).json({
            error: error.message,
            code: error.code,
            details: error.details
        });
    }
    
    res.status(500).json({
        error: 'Internal server error',
        message: process.env.NODE_ENV === 'development' ? error.message : 'An error occurred'
    });
});
```

### Add Validation Functions

```javascript
/**
 * Validate equipment data
 */
function validateEquipment(equipment) {
    if (!equipment || typeof equipment !== 'object') {
        throw new RegistrationError('Invalid equipment data', 'INVALID_EQUIPMENT');
    }
    
    for (const [itemId, quantity] of Object.entries(equipment)) {
        if (isNaN(parseInt(itemId)) || isNaN(parseInt(quantity))) {
            throw new RegistrationError(
                `Invalid item ID or quantity: ${itemId}`,
                'INVALID_ITEM',
                { itemId, quantity }
            );
        }
        
        if (quantity < 1 || quantity > 9999) {
            throw new RegistrationError(
                'Item quantity must be between 1 and 9999',
                'INVALID_QUANTITY',
                { itemId, quantity }
            );
        }
    }
    
    return true;
}
```

**Testing Checklist**:
- [ ] Test with invalid equipment
- [ ] Test with invalid mesos
- [ ] Test with invalid NX
- [ ] Verify error messages clear
- [ ] Verify error codes returned

---

## Subtask 2.5: Transaction Safety ⏱️ 30 min

### Add Comprehensive Transaction Handling

```javascript
async function safeRegistration(req, res) {
    const connection = await pool.getConnection();
    let accountId, characterId;
    
    try {
        await connection.beginTransaction();
        
        // Step 1: Create account
        accountId = await createAccount(connection, req.body.account);
        console.log(`✓ Account created: ${accountId}`);
        
        // Step 2: Create character
        characterId = await createCharacter(
            connection,
            accountId,
            req.body.character,
            req.body.mesos
        );
        console.log(`✓ Character created: ${characterId}`);
        
        // Step 3: Insert skills
        if (req.body.skills) {
            await insertSkills(connection, characterId, req.body.skills);
            console.log(`✓ Skills inserted`);
        }
        
        // Step 4: Insert equipment
        if (req.body.equipment) {
            await insertEquipment(connection, characterId, req.body.equipment);
            console.log(`✓ Equipment inserted`);
        }
        
        // Step 5: Set NX Cash
        if (req.body.nxCash) {
            await setNXCash(connection, accountId, req.body.nxCash);
            console.log(`✓ NX Cash set`);
        }
        
        // Commit transaction
        await connection.commit();
        console.log(`✅ Registration complete: ${req.body.account.username}`);
        
        return { success: true, accountId, characterId };
        
    } catch (error) {
        // Rollback on any error
        await connection.rollback();
        console.error(`❌ Registration failed, rolled back:`, error);
        
        // Clean up partial data if needed
        if (accountId) {
            await cleanupFailedRegistration(accountId, characterId);
        }
        
        throw error;
    } finally {
        connection.release();
    }
}
```

**Testing Checklist**:
- [ ] Test complete successful registration
- [ ] Test rollback on account creation failure
- [ ] Test rollback on character creation failure
- [ ] Test rollback on skills insertion failure
- [ ] Test rollback on equipment insertion failure
- [ ] Verify no partial data left in database

---

## Final Validation for Task 2

### Code Quality Checklist
- [ ] All functions have error handling
- [ ] All database queries use prepared statements
- [ ] No SQL injection vulnerabilities
- [ ] All transactions atomic
- [ ] Proper logging implemented
- [ ] Connection pooling used correctly

### Testing Checklist
- [ ] Unit tests for each function
- [ ] Integration tests for full flow
- [ ] Error path testing
- [ ] Transaction rollback testing
- [ ] Performance testing (< 2s)
- [ ] Concurrent user testing

### Security Checklist
- [ ] Input validation on all fields
- [ ] SQL injection prevention
- [ ] No sensitive data in logs
- [ ] Proper error messages (no DB details exposed)
- [ ] Rate limiting considerations

---

## Completion Criteria

Task 2 is complete when:
✅ All subtasks checked off  
✅ All tests passing  
✅ Code reviewed  
✅ Database operations verified  
✅ No data corruption possible  
✅ Documentation updated  

**Next**: Proceed to [Task 3: CSS Polish](13-ModMenu-Task3-CSS.md)

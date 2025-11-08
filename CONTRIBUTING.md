# Contributing to CosmicMS Character Maxing

Thank you for your interest in contributing! This project aims to provide reliable, tested tools for CosmicMS/HeavenMS v83 server administration.

---

## 🎯 **How to Contribute**

### Reporting Issues
1. **Check existing issues** - Search to avoid duplicates
2. **Provide details:**
   - MySQL version (run `SELECT VERSION();`)
   - Server version (CosmicMS/HeavenMS)
   - Error messages (full text)
   - Steps to reproduce
   - Expected vs actual behavior

### Suggesting Features
1. Open an issue with tag `enhancement`
2. Describe the use case
3. Explain why it's beneficial
4. Provide examples if possible

### Submitting Code
1. **Fork the repository**
2. **Create a feature branch:**
   ```bash
   git checkout -b feature/your-feature-name
   ```
3. **Make your changes**
4. **Test thoroughly:**
   - Test on MySQL 5.7.44
   - Verify schema compatibility
   - Run diagnostic scripts
   - Test in-game
5. **Commit with clear messages:**
   ```bash
   git commit -m "Add support for Mage job class"
   ```
6. **Push and create Pull Request**

---

## 📋 **Coding Standards**

### SQL Scripts
- **MySQL 5.7 compatible** - No SIGNAL/DO statements
- **Use actual schema columns** - Run `DESCRIBE table_name` first
- **Include verification** - SELECT statements to show results
- **Comment complex logic** - Explain non-obvious operations
- **Use variables** - Make scripts configurable (`@CHAR_NAME`, etc.)

**Example:**
```sql
USE cosmicms;

-- Configuration
SET @CHAR_NAME := 'CharacterName';
SET @MAX_STAT   := 32767;

-- Get character ID
SET @CHAR_ID := (SELECT id FROM characters WHERE name = @CHAR_NAME);

-- Verify found
SELECT @CHAR_ID AS character_id;

-- Update stats
UPDATE characters 
SET str = @MAX_STAT, dex = @MAX_STAT
WHERE id = @CHAR_ID;

-- Verify result
SELECT id, name, str, dex FROM characters WHERE id = @CHAR_ID;
```

### PowerShell Scripts
- **No interactive prompts** - Fully automated
- **Use Join-Path** - Proper path handling
- **Color-coded output** - Cyan for headers, Yellow for progress, Green for success
- **Progress indicators** - Show step numbers `[1/5]`
- **Error handling** - Check exit codes

**Example:**
```powershell
Write-Host "=== SECTION ===" -ForegroundColor Cyan
Write-Host "[1/3] Step one..." -ForegroundColor Yellow
# Execute step
Write-Host "✅ Done!" -ForegroundColor Green
```

### Documentation
- **Markdown format** - Clear headers, code blocks, lists
- **Complete examples** - Show input AND expected output
- **Troubleshooting sections** - Common issues with solutions
- **Verification steps** - How to confirm it works

---

## 🧪 **Testing Requirements**

### Before Submitting PR
- [ ] Tested on MySQL 5.7.44
- [ ] Verified schema column names with `DESCRIBE`
- [ ] Ran `90_diag_char_snapshot.sql` to verify results
- [ ] Tested in-game (character loads, no crashes)
- [ ] Updated documentation if adding features
- [ ] Added troubleshooting section if solving new issue

### Test Environment
- MySQL 5.7.44 (Docker: cosmicms-mysql57)
- CosmicMS/HeavenMS v83
- Windows PowerShell 5.1+
- Docker Desktop

---

## 🔍 **Schema Verification**

**ALWAYS verify schema before writing SQL:**

```sql
-- Check table structure
DESCRIBE characters;
DESCRIBE inventoryitems;
DESCRIBE inventoryequipment;
DESCRIBE keymap;
DESCRIBE skills;
DESCRIBE accounts;

-- Check column exists
SELECT COLUMN_NAME, DATA_TYPE 
FROM INFORMATION_SCHEMA.COLUMNS 
WHERE TABLE_SCHEMA = 'cosmicms' 
  AND TABLE_NAME = 'inventoryequipment'
  AND COLUMN_NAME = 'vicious';
```

**Common mistakes to avoid:**
- ❌ Using `vicioushammers` (correct: `vicious`)
- ❌ Omitting `giftFrom` in inventoryitems
- ❌ Using SIGNAL/DO in MySQL 5.7
- ❌ Wrong SP string format (must be 10 zeros)

---

## 📝 **Pull Request Guidelines**

### PR Title Format
- `[Feature] Add support for Archer class`
- `[Fix] Correct SP string format for Cygnus jobs`
- `[Docs] Update NX troubleshooting guide`
- `[Refactor] Simplify keymap cloning logic`

### PR Description Should Include
1. **What** - What does this PR do?
2. **Why** - Why is this change needed?
3. **How** - How does it work?
4. **Testing** - How was it tested?
5. **Screenshots** - If UI/visual changes

**Template:**
```markdown
## What
Adds support for Bishop job class (Job ID 131)

## Why
Users requested Mage job support in issue #42

## How
- Created `31_skills_max_bishop.sql`
- Added INT-focused equipment in `41_gear_bishop.sql`
- Updated documentation

## Testing
- Tested on MySQL 5.7.44
- Character loads and casts skills in-game
- No crashes, all 23 skills working

## Screenshots
[Attach in-game screenshot showing skills]
```

---

## 🐛 **Debugging Tips**

### SQL Issues
```powershell
# Test SQL directly in container
docker exec -it cosmicms-mysql57 mysql -uroot -pcosmicRoot!57 cosmicms

# Then paste SQL and check errors
```

### Character Won't Load
```sql
-- Check SP format
SELECT id, name, sp FROM characters WHERE name = 'CharName';
-- Should be: 0,0,0,0,0,0,0,0,0,0

-- Check keymaps
SELECT COUNT(*) FROM keymap WHERE characterid = ?;
-- Should be: 40 or more

-- Check for NULL values
SELECT * FROM characters WHERE name = 'CharName'\G
```

### Items Not Appearing
```sql
-- Check inventoryitems
SELECT itemid, inventorytype, position, giftFrom
FROM inventoryitems 
WHERE characterid = ?;

-- Check inventoryequipment
SELECT inventoryitemid, watk, vicious
FROM inventoryequipment
WHERE inventoryitemid IN (
    SELECT inventoryitemid FROM inventoryitems WHERE characterid = ?
);
```

---

## 🏗️ **Architecture Notes**

### Project Structure
```
sql_maxpack_v83_v2/     - Core SQL scripts (MySQL 5.7 compatible)
scripts/                - PowerShell automation
docs/                   - Complete documentation
backup-zips/            - Server source (not in repo)
```

### Design Principles
1. **MySQL 5.7 first** - Must work on 5.7, not just 8.0
2. **Actual schema only** - Verify with DESCRIBE, never assume
3. **Safe defaults** - Stats capped at safe values
4. **Fully automated** - No interactive prompts
5. **Well documented** - Every challenge has a solution doc

---

## 📞 **Getting Help**

### Questions?
- Open an issue with tag `question`
- Check existing documentation first
- Provide context and what you've tried

### Found a Bug?
- Search existing issues
- Provide reproduction steps
- Include error messages
- Specify environment (MySQL version, OS, etc.)

---

## 🎉 **Recognition**

Contributors will be recognized in:
- README.md Contributors section
- Release notes for significant contributions
- Documentation if solving major challenges

---

## 📄 **License**

By contributing, you agree that your contributions will be licensed under the MIT License.

---

Thank you for helping improve CosmicMS Character Maxing! 🚀

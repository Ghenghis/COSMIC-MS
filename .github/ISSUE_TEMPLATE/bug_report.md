---
name: Bug Report
about: Report a bug or issue with the scripts
title: '[BUG] '
labels: bug
assignees: ''
---

## 🐛 **Bug Description**
A clear description of what the bug is.

## 📋 **Environment**
- **MySQL Version:** (run `SELECT VERSION();`)
- **Server:** CosmicMS / HeavenMS (specify version if known)
- **OS:** Windows / Linux / macOS
- **PowerShell Version:** (run `$PSVersionTable.PSVersion`)
- **Docker Version:** (run `docker --version`)

## 🔄 **Steps to Reproduce**
1. Run script '...'
2. With configuration '...'
3. See error

## ❌ **Expected Behavior**
What you expected to happen.

## ❓ **Actual Behavior**
What actually happened.

## 📸 **Error Messages**
```
Paste full error message here
```

## 🔍 **SQL Output** (if applicable)
```sql
-- Paste relevant SQL output
```

## 📊 **Diagnostic Output**
```powershell
# Run this and paste output:
.\run-sql.ps1 -File '..\sql_maxpack_v83_v2\90_diag_char_snapshot.sql'
```

## ✅ **Schema Verification** (if database error)
```sql
-- Run DESCRIBE on relevant table and paste:
DESCRIBE characters;
-- or
DESCRIBE inventoryitems;
```

## 💡 **Additional Context**
Any other information that might help debug the issue.

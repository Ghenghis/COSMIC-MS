USE cosmicms;

-- Reliable NX grant for MySQL 5.7 + Cosmic/HeavenMS schema.
-- Targets the account owning a character.

SET @CHAR_NAME := 'NeoGODspeed';
SET @NXC      := 999999999;  -- NX Credit
SET @MP       := 999999999;  -- Maple Points
SET @PRE      := 0;          -- NX Prepaid (optional)

SET @ACCID := (SELECT accountid FROM characters WHERE name = @CHAR_NAME);

SELECT @ACCID AS target_account_id;

UPDATE accounts
SET
    nxCredit   = @NXC,
    maplePoint = @MP,
    nxPrepaid  = @PRE
WHERE id = @ACCID;

SELECT id, name, nxCredit, maplePoint, nxPrepaid
FROM accounts
WHERE id = @ACCID;

USE cosmicms;

-- Give a safe end-game gear set + consumables to one character.
-- Uses ONLY confirmed columns: inventoryitems & inventoryequipment from your schema dump.

SET @CHAR_NAME := 'NeoGODspeed';

SET @CID := (SELECT id FROM characters WHERE name = @CHAR_NAME);
SET @ACCID := (SELECT accountid FROM characters WHERE id = @CID);

SELECT @CID AS target_character_id, @ACCID AS target_account_id;

-- Optional: clear previous items for a clean template
-- DELETE ie FROM inventoryequipment ie
-- JOIN inventoryitems ii ON ie.inventoryitemid = ii.inventoryitemid
-- WHERE ii.characterid = @CID;
--
-- DELETE FROM inventoryitems WHERE characterid = @CID;

-- Helper macro style (manually expanded here):

-- 1) Weapon (example ID: 1302152, change to your preferred sword)
INSERT INTO inventoryitems
(type, characterid, accountid, itemid, inventorytype, position, quantity, owner, petid, flag, expiration, giftFrom)
VALUES
(0, @CID, @ACCID, 1302152, 1, -11, 1, 'MAX', -1, 0, -1, '');

SET @WEAPON_IID := LAST_INSERT_ID();

INSERT INTO inventoryequipment
(inventoryitemid, upgradeslots, level,
 str, dex, `int`, luk,
 hp, mp,
 watk, matk,
 wdef, mdef,
 acc, avoid,
 hands, speed, jump,
 locked, vicious, itemlevel, itemexp, ringid)
VALUES
(@WEAPON_IID, 7, 0,
 80, 80, 80, 80,
 500, 500,
 180, 0,
 150, 150,
 30, 30,
 20, 10, 10,
 1, 0, 1, 0, -1);

-- 2) Hat (example ID, position -1)
INSERT INTO inventoryitems
(type, characterid, accountid, itemid, inventorytype, position, quantity, owner, petid, flag, expiration, giftFrom)
VALUES
(0, @CID, @ACCID, 1002510, 1, -1, 1, 'MAX', -1, 0, -1, '');
SET @HAT_IID := LAST_INSERT_ID();
INSERT INTO inventoryequipment
(inventoryitemid, upgradeslots, level,
 str, dex, `int`, luk,
 hp, mp,
 watk, matk,
 wdef, mdef,
 acc, avoid,
 hands, speed, jump,
 locked, vicious, itemlevel, itemexp, ringid)
VALUES
(@HAT_IID, 7, 0,
 50, 50, 50, 50,
 300, 300,
 0, 0,
 120, 120,
 20, 20,
 10, 5, 5,
 1, 0, 1, 0, -1);

-- 3) Overall (position -5), Shoes (-7), Gloves (-9), Cape (-10)
-- Duplicate the pattern above with your desired itemids & moderate stats.

-- 4) Consumables in Use inventory (inventorytype = 2, positive positions)
INSERT INTO inventoryitems
(type, characterid, accountid, itemid, inventorytype, position, quantity, owner, petid, flag, expiration, giftFrom)
VALUES
(0, @CID, @ACCID, 2000005, 2, 1, 30000, 'MAX', -1, 0, -1, ''), -- Power Elixirs
(0, @CID, @ACCID, 2000006, 2, 2, 30000, 'MAX', -1, 0, -1, ''), -- Ginger Ales / similar
(0, @CID, @ACCID, 2022179, 2, 3, 1000,  'MAX', -1, 0, -1, ''); -- Onyx Apples

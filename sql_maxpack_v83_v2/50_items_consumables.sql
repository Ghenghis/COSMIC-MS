USE cosmicms;

-- Small standalone pack of useful consumables for a character.

SET @CHAR_NAME := 'NeoGODspeed';

SET @CID := (SELECT id FROM characters WHERE name = @CHAR_NAME);
SET @ACCID := (SELECT accountid FROM characters WHERE id = @CID);

INSERT INTO inventoryitems
(type, characterid, accountid, itemid, inventorytype, position, quantity, owner, petid, flag, expiration, giftFrom)
VALUES
(0, @CID, @ACCID, 2000005, 2,  1, 30000, 'MAX', -1, 0, -1, ''),
(0, @CID, @ACCID, 2000006, 2,  2, 30000, 'MAX', -1, 0, -1, ''),
(0, @CID, @ACCID, 2022179, 2,  3, 1000,  'MAX', -1, 0, -1, ''),
(0, @CID, @ACCID, 5040004, 2,  4, 100,   'MAX', -1, 0, -1, ''); -- VIP Teleport Rocks (if exists in your WZ)

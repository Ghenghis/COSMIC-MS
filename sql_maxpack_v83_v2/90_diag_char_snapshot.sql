USE cosmicms;

-- Quick snapshot of a character's critical data.

SET @CHAR_NAME := 'NeoGODspeed';

SET @CID   := (SELECT id FROM characters WHERE name = @CHAR_NAME);

SELECT
  id, accountid, name, level, job,
  str, dex, `int`, luk,
  hp, mp, maxhp, maxmp,
  ap, sp,
  meso, gm, map, spawnpoint
FROM characters
WHERE id = @CID;

SELECT COUNT(*) AS keymaps
FROM keymap
WHERE characterid = @CID;

SELECT COUNT(*) AS skills
FROM skills
WHERE characterid = @CID;

SELECT COUNT(*) AS items
FROM inventoryitems
WHERE characterid = @CID;

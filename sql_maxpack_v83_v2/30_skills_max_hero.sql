USE cosmicms;

-- Max Hero (112) skills for a given character.
SET @CHAR_NAME := 'NeoGODspeed';

SET @CID := (SELECT id FROM characters WHERE name = @CHAR_NAME);
SELECT @CID AS hero_id;

-- Safety: if @CID is NULL, no-op.
DELETE FROM skills WHERE characterid = @CID;

-- Beginner skills (adjust IDs if your source differs)
INSERT IGNORE INTO skills (characterid, skillid, skilllevel, masterlevel) VALUES
(@CID, 1000, 3, 3),   -- Three Snails
(@CID, 1001, 3, 3),   -- Recovery
(@CID, 1002, 3, 3);   -- Nimble Feet

-- 1st/2nd/3rd job basics (common v83 IDs; adjust to your GM handbook if needed)
INSERT IGNORE INTO skills (characterid, skillid, skilllevel, masterlevel) VALUES
(@CID, 1100000, 20, 20), -- Sword Mastery
(@CID, 1100001, 20, 20), -- Axe Mastery
(@CID, 1100002, 30, 30), -- Final Attack
(@CID, 1101004, 20, 20), -- Sword Booster
(@CID, 1101005, 20, 20), -- Axe Booster
(@CID, 1110000, 30, 30), -- Improving MP Recovery / etc
(@CID, 1110001, 30, 30), -- Rage
(@CID, 1111002, 30, 30), -- Coma
(@CID, 1111003, 30, 30), -- Panic
(@CID, 1111006, 30, 30); -- Combo Attack

-- 4th job Hero (verify IDs in your source; values are safe)
INSERT IGNORE INTO skills (characterid, skillid, skilllevel, masterlevel) VALUES
(@CID, 1120003, 30, 30), -- Advanced Combo
(@CID, 1120004, 30, 30), -- Armor Crash
(@CID, 1120005, 30, 30), -- Achilles
(@CID, 1121000, 30, 30), -- Maple Warrior
(@CID, 1121001, 30, 30), -- Monster Magnet
(@CID, 1121002, 30, 30), -- Power Stance
(@CID, 1121006, 30, 30), -- Rush
(@CID, 1121008, 30, 30), -- Brandish
(@CID, 1121010, 30, 30), -- Enrage
(@CID, 1121011, 5, 5);   -- Hero's Will

USE cosmicms;

-- Ensure a character has a full keymap by cloning from a working template.
SET @TARGET_CHAR   := 'NeoGODspeed'; -- target
SET @TEMPLATE_CHAR := 'Admin';       -- any known-good character

SET @TCID := (SELECT id FROM characters WHERE name = @TARGET_CHAR);
SET @SCID := (SELECT id FROM characters WHERE name = @TEMPLATE_CHAR);

SELECT @TCID AS target_character_id, @SCID AS template_character_id;

DELETE FROM keymap WHERE characterid = @TCID;

INSERT INTO keymap (characterid, `key`, `type`, action)
SELECT @TCID, `key`, `type`, action
FROM keymap
WHERE characterid = @SCID;

USE cosmicms;

-- Max a single existing character created in-game.
-- Edit this before running.
SET @CHAR_NAME    := 'NeoGODspeed';  -- target character name
SET @JOB_ID       := 112;            -- e.g. 112 = Hero
SET @GM_LEVEL     := 6;              -- set 0 for normal player
SET @TARGET_MAP   := 100000000;      -- Henesys
SET @TARGET_SPAWN := 0;
SET @MESO_CAP     := 2000000000;     -- safe (INT max 2,147,483,647)
SET @STAT_MAX     := 32767;          -- safe guard rail
SET @HP_MAX       := 30000;
SET @MP_MAX       := 30000;

SET @CID := (SELECT id FROM characters WHERE name = @CHAR_NAME);

-- If @CID is NULL this will do nothing; always check output.
SELECT @CID AS target_character_id;

UPDATE characters
SET
    level      = 200,
    exp        = 0,
    job        = @JOB_ID,
    str        = @STAT_MAX,
    dex        = @STAT_MAX,
    `int`      = @STAT_MAX,
    luk        = @STAT_MAX,
    maxhp      = @HP_MAX,
    maxmp      = @MP_MAX,
    hp         = @HP_MAX,
    mp         = @MP_MAX,
    ap         = 0,
    sp         = '0,0,0,0,0,0,0,0,0,0',  -- CRITICAL: valid 10-group SP string
    gm         = @GM_LEVEL,
    map        = @TARGET_MAP,
    spawnpoint = @TARGET_SPAWN,
    meso       = @MESO_CAP
WHERE id = @CID;

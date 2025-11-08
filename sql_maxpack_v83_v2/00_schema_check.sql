USE cosmicms;

-- Inspect core tables used by all scripts.
DESCRIBE accounts;
DESCRIBE characters;
DESCRIBE skills;
DESCRIBE keymap;
DESCRIBE inventoryitems;
DESCRIBE inventoryequipment;

-- Optional extras (only if they exist in your schema).
SHOW TABLES LIKE 'inventoryslot';
SHOW TABLES LIKE 'drop_data';
SHOW TABLES LIKE 'wz_questdata';

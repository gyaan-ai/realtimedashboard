-- DIRECT FIX: Move Tyler Ineman from Tye to Mac
-- This is the simplest possible fix

-- Step 1: Move the Tyler Ineman match to Mac
UPDATE live_matches
SET nc_wrestler_name = 'Mac Johnson'
WHERE nc_wrestler_name = 'Tye Johnson'
AND opponent_name ILIKE '%Ineman%';

-- Step 2: Set Mac to 2-1
UPDATE nc_roster
SET wins = 2, losses = 1
WHERE name = 'Mac Johnson';

-- Step 3: Set Tye to 0-0
UPDATE nc_roster
SET wins = 0, losses = 0
WHERE name = 'Tye Johnson';

-- Verify
SELECT nc_wrestler_name, opponent_name, result 
FROM live_matches 
WHERE nc_wrestler_name ILIKE '%Johnson%'
ORDER BY nc_wrestler_name;

SELECT name, wins, losses 
FROM nc_roster 
WHERE name ILIKE '%Johnson%';

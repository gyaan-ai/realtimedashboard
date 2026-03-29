-- Move Jake Amiott from 138 lbs to 144 lbs and consolidate all matches

-- Step 1: Update Jake Amiott's weight class in nc_roster
UPDATE nc_roster
SET weight_class = '144'
WHERE name = 'Jake Amiott';

-- Step 2: Update all Jake Amiott's matches to 144 lbs
UPDATE live_matches
SET weight_class = '144'
WHERE nc_wrestler_name = 'Jake Amiott';

-- Step 3: Show Jake Amiott's updated record
SELECT 
  name,
  weight_class,
  wins,
  losses,
  bracket_status,
  CONCAT(wins, '-', losses) as record
FROM nc_roster
WHERE name = 'Jake Amiott';

-- Step 4: Show all his matches at the new weight class
SELECT 
  nc_wrestler_name,
  opponent_name,
  weight_class,
  result,
  win_type,
  nc_score,
  opponent_score,
  opponent_seed
FROM live_matches
WHERE nc_wrestler_name = 'Jake Amiott'
ORDER BY id;

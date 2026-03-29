-- Move Travis Nobles from 150 lbs to 157 lbs
-- Updates his weight_class in nc_roster and all his matches in live_matches

-- Step 1: Update Travis Nobles' weight_class in nc_roster
UPDATE nc_roster
SET weight_class = '157'
WHERE name = 'Travis Nobles' AND weight_class = '150';

-- Step 2: Update all Travis Nobles' matches to weight_class 157
UPDATE live_matches
SET weight_class = '157'
WHERE nc_wrestler_name = 'Travis Nobles' AND weight_class = '150';

-- Step 3: Show Travis Nobles' updated record
SELECT 
  name,
  weight_class,
  wins,
  losses,
  bracket_status,
  CONCAT(wins, '-', losses) as record
FROM nc_roster
WHERE name = 'Travis Nobles';

-- Step 4: Show all his matches at the new weight class
SELECT 
  nc_wrestler_name,
  opponent_name,
  weight_class,
  result,
  win_type,
  opponent_state,
  created_at
FROM live_matches
WHERE nc_wrestler_name = 'Travis Nobles'
ORDER BY created_at;

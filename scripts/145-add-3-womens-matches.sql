-- Check if Kelly McCarthy, Michaila Johnson, and Laila Tellez exist and add their matches

-- Check for existing wrestlers
SELECT name, weight_class, wins, losses, bracket_status
FROM nc_roster
WHERE gender = 'Female'
  AND (
    LOWER(name) LIKE '%mccarthy%'
    OR LOWER(name) LIKE '%michaila%'
    OR (LOWER(name) LIKE '%tellez%' AND weight_class = '148')
  )
ORDER BY name;

-- Create Kelly McCarthy if doesn't exist
INSERT INTO nc_roster (name, weight_class, wins, losses, bracket_status, gender, notable_win_count)
SELECT 'Kelly McCarthy', '160', 0, 0, 'active', 'Female', 0
WHERE NOT EXISTS (
  SELECT 1 FROM nc_roster 
  WHERE LOWER(name) = 'kelly mccarthy' AND weight_class = '160'
);

-- Create Michaila Johnson if doesn't exist
INSERT INTO nc_roster (name, weight_class, wins, losses, bracket_status, gender, notable_win_count)
SELECT 'Michaila Johnson', '160', 0, 0, 'active', 'Female', 0
WHERE NOT EXISTS (
  SELECT 1 FROM nc_roster 
  WHERE LOWER(name) = 'michaila johnson' AND weight_class = '160'
);

-- Laila Tellez should already exist (was in earlier data)

-- Add Kelly McCarthy's loss to Olivia Georges
INSERT INTO live_matches (nc_wrestler_name, weight_class, result, opponent_name, opponent_state, nc_score, opponent_score, win_type)
SELECT 'Kelly McCarthy', '160', 'loss', 'Olivia Georges', 'NJ', 0, 4, 'VFA'
WHERE NOT EXISTS (
  SELECT 1 FROM live_matches
  WHERE nc_wrestler_name = 'Kelly McCarthy'
    AND opponent_name = 'Olivia Georges'
    AND weight_class = '160'
);

-- Add Michaila Johnson's loss to Kaili Manuel
INSERT INTO live_matches (nc_wrestler_name, weight_class, result, opponent_name, opponent_state, nc_score, opponent_score, win_type)
SELECT 'Michaila Johnson', '160', 'loss', 'Kaili Manuel', 'MI', 0, 10, 'VSU'
WHERE NOT EXISTS (
  SELECT 1 FROM live_matches
  WHERE nc_wrestler_name = 'Michaila Johnson'
    AND opponent_name = 'Kaili Manuel'
    AND weight_class = '160'
);

-- Add Laila Tellez's loss to Charlotte Sebaaly
INSERT INTO live_matches (nc_wrestler_name, weight_class, result, opponent_name, opponent_state, nc_score, opponent_score, win_type)
SELECT 'Laila Tellez', '148', 'loss', 'Charlotte Sebaaly', 'VA', 2, 9, 'VFA'
WHERE NOT EXISTS (
  SELECT 1 FROM live_matches
  WHERE nc_wrestler_name = 'Laila Tellez'
    AND opponent_name = 'Charlotte Sebaaly'
    AND weight_class = '148'
);

-- Recalculate records for all 3 wrestlers
UPDATE nc_roster
SET 
  wins = (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_name = nc_roster.name AND result = 'win'),
  losses = (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_name = nc_roster.name AND result = 'loss'),
  bracket_status = CASE
    WHEN (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_name = nc_roster.name AND result = 'loss') >= 2 THEN 'eliminated'
    ELSE bracket_status
  END
WHERE name IN ('Kelly McCarthy', 'Michaila Johnson', 'Laila Tellez');

-- Verify the matches were added
SELECT nc_wrestler_name, weight_class, result, opponent_name, nc_score, opponent_score, win_type
FROM live_matches
WHERE nc_wrestler_name IN ('Kelly McCarthy', 'Michaila Johnson', 'Laila Tellez')
ORDER BY nc_wrestler_name;

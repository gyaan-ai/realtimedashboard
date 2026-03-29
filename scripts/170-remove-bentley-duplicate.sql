-- Find and remove duplicate Bentley Sly match vs Brooklyn Pickett

-- First, let's see all Bentley's matches to identify the duplicate
SELECT 
  id,
  nc_wrestler_name,
  opponent_name,
  result,
  win_type,
  nc_score,
  opponent_score,
  created_at
FROM live_matches
WHERE nc_wrestler_name = 'Bentley Sly'
ORDER BY created_at;

-- Delete the duplicate match (keeping the one with full name "Brooklyn Pickett")
-- We'll delete matches with "B. Pickett" or any other variation
DELETE FROM live_matches
WHERE nc_wrestler_name = 'Bentley Sly'
  AND (opponent_name ILIKE '%B. Pickett%' OR opponent_name ILIKE '%B Pickett%')
  AND opponent_name != 'Brooklyn Pickett';

-- Also check for exact duplicate with "Brooklyn Pickett" and keep only one
DELETE FROM live_matches
WHERE id IN (
  SELECT id
  FROM (
    SELECT id, ROW_NUMBER() OVER (PARTITION BY nc_wrestler_name, opponent_name ORDER BY created_at) as rn
    FROM live_matches
    WHERE nc_wrestler_name = 'Bentley Sly' AND opponent_name = 'Brooklyn Pickett'
  ) t
  WHERE rn > 1
);

-- Recalculate Bentley's record
UPDATE nc_roster
SET 
  wins = (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_name = 'Bentley Sly' AND result = 'win'),
  losses = (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_name = 'Bentley Sly' AND result = 'loss')
WHERE name = 'Bentley Sly';

-- Show final result
SELECT name, weight_class, wins, losses, bracket_status
FROM nc_roster
WHERE name = 'Bentley Sly';

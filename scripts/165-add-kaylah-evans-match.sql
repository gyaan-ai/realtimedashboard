-- Add Kaylah Evans (160 lbs) and her loss to Ella Poalillo (NJ)

-- Check if Kaylah Evans exists, if not create her
INSERT INTO nc_roster (name, weight_class, wins, losses, gender, bracket_status)
SELECT 'Kaylah Evans', '160', 0, 0, 'Female', 'active'
WHERE NOT EXISTS (
  SELECT 1 FROM nc_roster WHERE name = 'Kaylah Evans' AND weight_class = '160'
);

-- Removed gender column from live_matches INSERT (column doesn't exist in table)
-- Add the match (LOSS by VFA, 0-8)
INSERT INTO live_matches (nc_wrestler_name, weight_class, result, opponent_name, nc_score, opponent_score, win_type)
VALUES ('Kaylah Evans', '160', 'loss', 'Ella Poalillo', 0, 8, 'VFA');

-- Recalculate Kaylah Evans' record
UPDATE nc_roster
SET 
  wins = (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_name = 'Kaylah Evans' AND weight_class = '160' AND result = 'win'),
  losses = (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_name = 'Kaylah Evans' AND weight_class = '160' AND result = 'loss'),
  bracket_status = CASE 
    WHEN (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_name = 'Kaylah Evans' AND weight_class = '160' AND result = 'loss') >= 2 THEN 'eliminated'
    ELSE 'active'
  END
WHERE name = 'Kaylah Evans' AND weight_class = '160';

-- Verify the result
SELECT name, weight_class, wins, losses, bracket_status
FROM nc_roster
WHERE name = 'Kaylah Evans' AND weight_class = '160';

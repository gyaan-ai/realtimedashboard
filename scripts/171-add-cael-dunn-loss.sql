-- Add Cael Dunn's loss to Daniel (Mick) Moylan
-- This makes Cael 2-2 and eliminated

-- Add the match
INSERT INTO live_matches (nc_wrestler_name, weight_class, result, opponent_name, nc_score, opponent_score, win_type)
SELECT 'Cael Dunn', '215', 'loss', 'Daniel Moylan', 0, 5, 'DEC'
WHERE NOT EXISTS (
  SELECT 1 FROM live_matches 
  WHERE nc_wrestler_name = 'Cael Dunn' 
  AND opponent_name = 'Daniel Moylan'
);

-- Update Cael's record to 2-2 and set as eliminated
UPDATE nc_roster
SET 
  losses = (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_name = 'Cael Dunn' AND result = 'loss'),
  wins = (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_name = 'Cael Dunn' AND result = 'win'),
  bracket_status = 'eliminated'
WHERE name = 'Cael Dunn' AND weight_class = '215';

-- Verify the update
SELECT name, weight_class, wins, losses, bracket_status
FROM nc_roster
WHERE name = 'Cael Dunn';

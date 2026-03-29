-- Fix Cael Dunn's match results
-- He WON against Ronan An and Xavier Bitner, not lost

-- Delete the incorrect LOSS matches
DELETE FROM live_matches 
WHERE nc_wrestler_name = 'Cael Dunn' 
  AND opponent_name IN ('Ronan An', 'Xavier Bitner')
  AND result = 'loss';

-- Add correct WIN vs Ronan An (2-1 DEC)
INSERT INTO live_matches (nc_wrestler_name, weight_class, result, opponent_name, nc_score, opponent_score, win_type)
SELECT 'Cael Dunn', '215', 'win', 'Ronan An', 2, 1, 'DEC'
WHERE NOT EXISTS (
  SELECT 1 FROM live_matches 
  WHERE nc_wrestler_name = 'Cael Dunn' 
    AND opponent_name = 'Ronan An' 
    AND weight_class = '215'
);

-- Add correct WIN vs Xavier Bitner (Fall 1:15)
INSERT INTO live_matches (nc_wrestler_name, weight_class, result, opponent_name, nc_score, opponent_score, win_type)
SELECT 'Cael Dunn', '215', 'win', 'Xavier Bitner', 0, 0, 'VFA'
WHERE NOT EXISTS (
  SELECT 1 FROM live_matches 
  WHERE nc_wrestler_name = 'Cael Dunn' 
    AND opponent_name = 'Xavier Bitner' 
    AND weight_class = '215'
);

-- Create win alerts for both wins
INSERT INTO win_alerts (wrestler_name, opponent_name, weight_class, win_type, score)
SELECT 'Cael Dunn', 'Ronan An', '215', 'DEC', '2-1'
WHERE NOT EXISTS (
  SELECT 1 FROM win_alerts 
  WHERE wrestler_name = 'Cael Dunn' 
    AND opponent_name = 'Ronan An'
);

INSERT INTO win_alerts (wrestler_name, opponent_name, weight_class, win_type, score)
SELECT 'Cael Dunn', 'Xavier Bitner', '215', 'VFA', 'Fall 1:15'
WHERE NOT EXISTS (
  SELECT 1 FROM win_alerts 
  WHERE wrestler_name = 'Cael Dunn' 
    AND opponent_name = 'Xavier Bitner'
);

-- Recalculate Cael's record
UPDATE nc_roster
SET 
  wins = (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_name = 'Cael Dunn' AND result = 'win'),
  losses = (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_name = 'Cael Dunn' AND result = 'loss'),
  bracket_status = CASE 
    WHEN (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_name = 'Cael Dunn' AND result = 'loss') >= 2 THEN 'eliminated'
    ELSE 'active'
  END
WHERE name = 'Cael Dunn' AND weight_class = '215';

-- Show final record
SELECT name, weight_class, wins, losses, bracket_status
FROM nc_roster
WHERE name = 'Cael Dunn' AND weight_class = '215';

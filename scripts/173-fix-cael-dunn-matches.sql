-- Delete all existing Cael Dunn matches
DELETE FROM live_matches WHERE nc_wrestler_name = 'Cael Dunn' AND weight_class = '215';
DELETE FROM win_alerts WHERE wrestler_name = 'Cael Dunn';

-- Add all 4 matches correctly
-- LOSS to Daniel Moylan
INSERT INTO live_matches (nc_wrestler_name, weight_class, result, opponent_name, nc_score, opponent_score, win_type)
SELECT 'Cael Dunn', '215', 'loss', 'Daniel Moylan', 0, 5, 'DEC'
WHERE NOT EXISTS (
  SELECT 1 FROM live_matches 
  WHERE nc_wrestler_name = 'Cael Dunn' AND opponent_name = 'Daniel Moylan' AND weight_class = '215'
);

-- WIN vs Carter Brown (Fall)
INSERT INTO live_matches (nc_wrestler_name, weight_class, result, opponent_name, nc_score, opponent_score, win_type)
SELECT 'Cael Dunn', '215', 'win', 'Carter Brown', 0, 0, 'VFA'
WHERE NOT EXISTS (
  SELECT 1 FROM live_matches 
  WHERE nc_wrestler_name = 'Cael Dunn' AND opponent_name = 'Carter Brown' AND weight_class = '215'
);

-- WIN vs Ronan An (Decision 2-1)
INSERT INTO live_matches (nc_wrestler_name, weight_class, result, opponent_name, nc_score, opponent_score, win_type)
SELECT 'Cael Dunn', '215', 'win', 'Ronan An', 2, 1, 'VPO'
WHERE NOT EXISTS (
  SELECT 1 FROM live_matches 
  WHERE nc_wrestler_name = 'Cael Dunn' AND opponent_name = 'Ronan An' AND weight_class = '215'
);

-- WIN vs Xavier Bitner (Fall)
INSERT INTO live_matches (nc_wrestler_name, weight_class, result, opponent_name, nc_score, opponent_score, win_type)
SELECT 'Cael Dunn', '215', 'win', 'Xavier Bitner', 0, 0, 'VFA'
WHERE NOT EXISTS (
  SELECT 1 FROM live_matches 
  WHERE nc_wrestler_name = 'Cael Dunn' AND opponent_name = 'Xavier Bitner' AND weight_class = '215'
);

-- Create win alerts for the 3 wins
INSERT INTO win_alerts (wrestler_name, opponent_name, weight_class, win_type, score)
VALUES 
  ('Cael Dunn', 'Carter Brown', '215', 'VFA', 'Fall'),
  ('Cael Dunn', 'Ronan An', '215', 'VPO', '2-1'),
  ('Cael Dunn', 'Xavier Bitner', '215', 'VFA', 'Fall');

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

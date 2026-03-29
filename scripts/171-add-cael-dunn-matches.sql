-- Add all 4 matches for Cael Dunn (215 lbs) and recalculate his record

-- Add LOSS to Xavier Bitner (IL) by Fall, 1:15
INSERT INTO live_matches (nc_wrestler_name, weight_class, result, opponent_name, nc_score, opponent_score, win_type)
SELECT 'Cael Dunn', '215', 'loss', 'Xavier Bitner', 0, 0, 'VFA'
WHERE NOT EXISTS (
  SELECT 1 FROM live_matches 
  WHERE nc_wrestler_name = 'Cael Dunn' 
  AND opponent_name = 'Xavier Bitner'
);

-- Add LOSS to Ronan An (GA) by Decision, 1-2
INSERT INTO live_matches (nc_wrestler_name, weight_class, result, opponent_name, nc_score, opponent_score, win_type)
SELECT 'Cael Dunn', '215', 'loss', 'Ronan An', 1, 2, 'VPO'
WHERE NOT EXISTS (
  SELECT 1 FROM live_matches 
  WHERE nc_wrestler_name = 'Cael Dunn' 
  AND opponent_name = 'Ronan An'
);

-- Add WIN vs Carter Brown (MO) by Fall, 2:39
INSERT INTO live_matches (nc_wrestler_name, weight_class, result, opponent_name, nc_score, opponent_score, win_type)
SELECT 'Cael Dunn', '215', 'win', 'Carter Brown', 0, 0, 'VFA'
WHERE NOT EXISTS (
  SELECT 1 FROM live_matches 
  WHERE nc_wrestler_name = 'Cael Dunn' 
  AND opponent_name = 'Carter Brown'
);

-- Add win alert for Carter Brown win
INSERT INTO win_alerts (wrestler_name, opponent_name, weight_class, win_type, score)
SELECT 'Cael Dunn', 'Carter Brown', '215', 'VFA', 'Fall 2:39'
WHERE NOT EXISTS (
  SELECT 1 FROM win_alerts 
  WHERE wrestler_name = 'Cael Dunn' 
  AND opponent_name = 'Carter Brown'
);

-- Add LOSS to Daniel Moylan (CA) by Decision, 0-5
INSERT INTO live_matches (nc_wrestler_name, weight_class, result, opponent_name, nc_score, opponent_score, win_type)
SELECT 'Cael Dunn', '215', 'loss', 'Daniel Moylan', 0, 5, 'VPO'
WHERE NOT EXISTS (
  SELECT 1 FROM live_matches 
  WHERE nc_wrestler_name = 'Cael Dunn' 
  AND opponent_name = 'Daniel Moylan'
);

-- Recalculate Cael Dunn's record
UPDATE nc_roster
SET 
  wins = (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_name = 'Cael Dunn' AND result = 'win'),
  losses = (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_name = 'Cael Dunn' AND result = 'loss'),
  bracket_status = CASE 
    WHEN (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_name = 'Cael Dunn' AND result = 'loss') >= 2 THEN 'eliminated'
    ELSE 'active'
  END
WHERE name = 'Cael Dunn' AND weight_class = '215';

-- Verify Cael's final record
SELECT name, weight_class, wins, losses, bracket_status
FROM nc_roster
WHERE name = 'Cael Dunn';

INSERT INTO nc_roster (name, weight_class, wins, losses, gender, bracket_status)
SELECT 'Yaleen Khang', '100', 0, 0, 'F', 'active'
WHERE NOT EXISTS (
  SELECT 1 FROM nc_roster WHERE name = 'Yaleen Khang' AND weight_class = '100'
);

-- Add the WIN match
INSERT INTO live_matches (nc_wrestler_name, weight_class, result, opponent_name, nc_score, opponent_score, win_type, opponent_state)
SELECT 'Yaleen Khang', '100', 'WIN', 'Rebecca Marin', 16, 12, 'VPO1', 'FL'
WHERE NOT EXISTS (
  SELECT 1 FROM live_matches 
  WHERE nc_wrestler_name = 'Yaleen Khang' 
  AND opponent_name = 'Rebecca Marin'
  AND weight_class = '100'
);

-- Create win alert
INSERT INTO win_alerts (wrestler_name, opponent_name, weight_class, win_type, score)
SELECT 'Yaleen Khang', 'Rebecca Marin', '100', 'VPO1', '16-12'
WHERE NOT EXISTS (
  SELECT 1 FROM win_alerts 
  WHERE wrestler_name = 'Yaleen Khang' 
  AND opponent_name = 'Rebecca Marin'
);

-- Recalculate record
UPDATE nc_roster
SET 
  wins = (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_name = 'Yaleen Khang' AND result = 'WIN'),
  losses = (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_name = 'Yaleen Khang' AND result = 'LOSS'),
  bracket_status = CASE 
    WHEN (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_name = 'Yaleen Khang' AND result = 'LOSS') >= 2 THEN 'eliminated'
    ELSE 'active'
  END
WHERE name = 'Yaleen Khang';

-- Verify
SELECT name, weight_class, wins, losses, bracket_status FROM nc_roster WHERE name = 'Yaleen Khang';

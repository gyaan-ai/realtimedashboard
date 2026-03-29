-- Add Riley Johnson (138 lbs) and her WIN by VPO 19-5 vs Mila Mantanona (CA)

-- Check if Riley Johnson exists at 138 lbs, create if not
INSERT INTO nc_roster (name, weight_class, wins, losses, bracket_status, gender)
SELECT 'Riley Johnson', '138', 0, 0, 'active', 'Female'
WHERE NOT EXISTS (
  SELECT 1 FROM nc_roster 
  WHERE name = 'Riley Johnson' AND weight_class = '138'
);

-- Add the match (WIN by VPO 19-5)
INSERT INTO live_matches (
  nc_wrestler_name,
  weight_class,
  result,
  opponent_name,
  opponent_state,
  nc_score,
  opponent_score,
  win_type
)
VALUES (
  'Riley Johnson',
  '138',
  'win',
  'Mila Mantanona',
  'CA',
  19,
  5,
  'VPO'
);

-- Create win alert
INSERT INTO win_alerts (
  wrestler_name,
  weight_class,
  opponent_name,
  opponent_seed,
  win_type,
  score
)
VALUES (
  'Riley Johnson',
  '138',
  'Mila Mantanona',
  NULL,
  'VPO',
  '19-5'
);

-- Recalculate record
UPDATE nc_roster
SET 
  wins = (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_name = 'Riley Johnson' AND weight_class = '138' AND result = 'win'),
  losses = (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_name = 'Riley Johnson' AND weight_class = '138' AND result = 'loss'),
  bracket_status = CASE 
    WHEN (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_name = 'Riley Johnson' AND weight_class = '138' AND result = 'loss') >= 2 THEN 'eliminated'
    ELSE 'active'
  END
WHERE name = 'Riley Johnson' AND weight_class = '138';

-- Verify
SELECT name, weight_class, wins, losses, bracket_status
FROM nc_roster
WHERE name = 'Riley Johnson' AND weight_class = '138';

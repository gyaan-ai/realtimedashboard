-- Add Madelyn Korvink (148 lbs) and her loss to Violette Lasure (PA)

-- Check if Madelyn Korvink exists, if not create her
INSERT INTO nc_roster (name, weight_class, wins, losses, bracket_status, gender)
SELECT 'Madelyn Korvink', '148', 0, 0, 'active', 'Female'
WHERE NOT EXISTS (
  SELECT 1 FROM nc_roster 
  WHERE name = 'Madelyn Korvink' AND weight_class = '148'
);

-- Add the match (LOSS by VFA to Violette Lasure)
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
  'Madelyn Korvink',
  '148',
  'loss',
  'Violette Lasure',
  'PA',
  0,
  6,
  'VFA'
);

-- Recalculate Madelyn Korvink's record
UPDATE nc_roster
SET 
  wins = (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_name = 'Madelyn Korvink' AND weight_class = '148' AND result = 'win'),
  losses = (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_name = 'Madelyn Korvink' AND weight_class = '148' AND result = 'loss'),
  bracket_status = CASE 
    WHEN (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_name = 'Madelyn Korvink' AND weight_class = '148' AND result = 'loss') >= 2 THEN 'eliminated'
    ELSE 'active'
  END
WHERE name = 'Madelyn Korvink' AND weight_class = '148';

-- Verify the result
SELECT name, weight_class, wins, losses, bracket_status
FROM nc_roster
WHERE name = 'Madelyn Korvink' AND weight_class = '148';

-- Add 10 new women's matches with duplicate prevention

-- 1. Jaclyn Bouzakis WIN vs Peggy susan Dean (100 lbs) - VFA 8-0 at 1:31 - Semi-Finals
INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, result, win_type, nc_score, opponent_score, round)
SELECT 'Jaclyn Bouzakis', 'Peggy susan Dean', 'CO', '100', 'W', 'VFA', 8, 0, 'Semi-Finals'
WHERE NOT EXISTS (
  SELECT 1 FROM live_matches 
  WHERE nc_wrestler_name = 'Jaclyn Bouzakis' 
    AND opponent_name = 'Peggy susan Dean' 
    AND weight_class = '100'
);

-- 2. Iyanna Crawford WIN vs Kate Doughty (132 lbs) - VPO1 13-6
INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, result, win_type, nc_score, opponent_score, round)
SELECT 'Iyanna Crawford', 'Kate Doughty', 'CO', '132', 'W', 'VPO1', 13, 6, 'Unknown round'
WHERE NOT EXISTS (
  SELECT 1 FROM live_matches 
  WHERE nc_wrestler_name = 'Iyanna Crawford' 
    AND opponent_name = 'Kate Doughty' 
    AND weight_class = '132'
);

-- 3. Lilyann Blair WIN vs Myla Good (132 lbs) - VPO1 3-3
INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, result, win_type, nc_score, opponent_score, round)
SELECT 'Lilyann Blair', 'Myla Good', 'PA', '132', 'W', 'VPO1', 3, 3, 'Unknown round'
WHERE NOT EXISTS (
  SELECT 1 FROM live_matches 
  WHERE nc_wrestler_name = 'Lilyann Blair' 
    AND opponent_name = 'Myla Good' 
    AND weight_class = '132'
);

-- 4. Georgia Mcgee LOSS vs Brooke Deeter (138 lbs) - VSU 10-0 at 1:18
INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, result, win_type, nc_score, opponent_score, round)
SELECT 'Georgia Mcgee', 'Brooke Deeter', 'UT', '138', 'L', 'VSU', 0, 10, 'Unknown round'
WHERE NOT EXISTS (
  SELECT 1 FROM live_matches 
  WHERE nc_wrestler_name = 'Georgia Mcgee' 
    AND opponent_name = 'Brooke Deeter' 
    AND weight_class = '138'
);

-- 5. Mia Lavigne LOSS vs Charisma Lawrence (138 lbs) - VSU 11-0 at 3:44
INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, result, win_type, nc_score, opponent_score, round)
SELECT 'Mia Lavigne', 'Charisma Lawrence', 'IN', '138', 'L', 'VSU', 0, 11, 'Unknown round'
WHERE NOT EXISTS (
  SELECT 1 FROM live_matches 
  WHERE nc_wrestler_name = 'Mia Lavigne' 
    AND opponent_name = 'Charisma Lawrence' 
    AND weight_class = '138'
);

-- 6. Riley Johnson WIN vs Naima Rodriguez (138 lbs) - VFA 7-4 at 1:35
INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, result, win_type, nc_score, opponent_score, round)
SELECT 'Riley Johnson', 'Naima Rodriguez', 'VA', '138', 'W', 'VFA', 7, 4, 'Unknown round'
WHERE NOT EXISTS (
  SELECT 1 FROM live_matches 
  WHERE nc_wrestler_name = 'Riley Johnson' 
    AND opponent_name = 'Naima Rodriguez' 
    AND weight_class = '138'
);

-- 7. Faith Bane LOSS vs Kesi Tsarni (148 lbs) - VPO1 8-5
INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, result, win_type, nc_score, opponent_score, round)
SELECT 'Faith Bane', 'Kesi Tsarni', 'MD', '148', 'L', 'VPO1', 5, 8, 'Unknown round'
WHERE NOT EXISTS (
  SELECT 1 FROM live_matches 
  WHERE nc_wrestler_name = 'Faith Bane' 
    AND opponent_name = 'Kesi Tsarni' 
    AND weight_class = '148'
);

-- 8. Riley Paden LOSS vs Gray Joyce (148 lbs) - VSU 10-0 at 0:51
INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, result, win_type, nc_score, opponent_score, round)
SELECT 'Riley Paden', 'Gray Joyce', 'KS', '148', 'L', 'VSU', 0, 10, 'Unknown round'
WHERE NOT EXISTS (
  SELECT 1 FROM live_matches 
  WHERE nc_wrestler_name = 'Riley Paden' 
    AND opponent_name = 'Gray Joyce' 
    AND weight_class = '148'
);

-- 9. Taylor Williams WIN vs Ailee Briggs (148 lbs) - VPO1 8-3
INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, result, win_type, nc_score, opponent_score, round)
SELECT 'Taylor Williams', 'Ailee Briggs', 'FL', '148', 'W', 'VPO1', 8, 3, 'Unknown round'
WHERE NOT EXISTS (
  SELECT 1 FROM live_matches 
  WHERE nc_wrestler_name = 'Taylor Williams' 
    AND opponent_name = 'Ailee Briggs' 
    AND weight_class = '148'
);

-- 10. Madelyn Korvink LOSS vs Makayla Hinchey (148 lbs) - VPO 8-0
INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, result, win_type, nc_score, opponent_score, round)
SELECT 'Madelyn Korvink', 'Makayla Hinchey', 'SC', '148', 'L', 'VPO', 0, 8, 'Unknown round'
WHERE NOT EXISTS (
  SELECT 1 FROM live_matches 
  WHERE nc_wrestler_name = 'Madelyn Korvink' 
    AND opponent_name = 'Makayla Hinchey' 
    AND weight_class = '148'
);

-- Create win alerts for the 5 wins
INSERT INTO win_alerts (wrestler_name, opponent_name, weight_class, win_type, score)
SELECT 'Jaclyn Bouzakis', 'Peggy susan Dean', '100', 'VFA', '8-0'
WHERE NOT EXISTS (
  SELECT 1 FROM win_alerts 
  WHERE wrestler_name = 'Jaclyn Bouzakis' 
    AND opponent_name = 'Peggy susan Dean'
);

INSERT INTO win_alerts (wrestler_name, opponent_name, weight_class, win_type, score)
SELECT 'Iyanna Crawford', 'Kate Doughty', '132', 'VPO1', '13-6'
WHERE NOT EXISTS (
  SELECT 1 FROM win_alerts 
  WHERE wrestler_name = 'Iyanna Crawford' 
    AND opponent_name = 'Kate Doughty'
);

INSERT INTO win_alerts (wrestler_name, opponent_name, weight_class, win_type, score)
SELECT 'Lilyann Blair', 'Myla Good', '132', 'VPO1', '3-3'
WHERE NOT EXISTS (
  SELECT 1 FROM win_alerts 
  WHERE wrestler_name = 'Lilyann Blair' 
    AND opponent_name = 'Myla Good'
);

INSERT INTO win_alerts (wrestler_name, opponent_name, weight_class, win_type, score)
SELECT 'Riley Johnson', 'Naima Rodriguez', '138', 'VFA', '7-4'
WHERE NOT EXISTS (
  SELECT 1 FROM win_alerts 
  WHERE wrestler_name = 'Riley Johnson' 
    AND opponent_name = 'Naima Rodriguez'
);

INSERT INTO win_alerts (wrestler_name, opponent_name, weight_class, win_type, score)
SELECT 'Taylor Williams', 'Ailee Briggs', '148', 'VPO1', '8-3'
WHERE NOT EXISTS (
  SELECT 1 FROM win_alerts 
  WHERE wrestler_name = 'Taylor Williams' 
    AND opponent_name = 'Ailee Briggs'
);

-- Recalculate records for all affected wrestlers
UPDATE nc_roster
SET 
  wins = (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_name = nc_roster.name AND result = 'W'),
  losses = (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_name = nc_roster.name AND result = 'L'),
  bracket_status = CASE 
    WHEN (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_name = nc_roster.name AND result = 'L') >= 2 THEN 'eliminated'
    ELSE 'active'
  END
WHERE name IN (
  'Jaclyn Bouzakis', 'Iyanna Crawford', 'Lilyann Blair', 'Georgia Mcgee', 
  'Mia Lavigne', 'Riley Johnson', 'Faith Bane', 'Riley Paden', 
  'Taylor Williams', 'Madelyn Korvink'
);

-- Show updated records
SELECT name, weight_class, wins, losses, bracket_status
FROM nc_roster
WHERE name IN (
  'Jaclyn Bouzakis', 'Iyanna Crawford', 'Lilyann Blair', 'Georgia Mcgee', 
  'Mia Lavigne', 'Riley Johnson', 'Faith Bane', 'Riley Paden', 
  'Taylor Williams', 'Madelyn Korvink'
)
ORDER BY weight_class, name;

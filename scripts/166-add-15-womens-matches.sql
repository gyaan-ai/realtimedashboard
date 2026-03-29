-- Fix incorrect matches and add all 15 women's matches

-- First, delete the incorrect matches that were added earlier
DELETE FROM live_matches WHERE nc_wrestler_name = 'Kate Hayes' AND opponent_name = 'Corynne Mcnulty' AND result = 'win';
DELETE FROM live_matches WHERE nc_wrestler_name = 'Riley Johnson' AND opponent_name = 'Mila Mantanona' AND result = 'win';
DELETE FROM live_matches WHERE nc_wrestler_name = 'Georgia Mcgee' AND opponent_name = 'Ema Durst' AND result = 'win';
DELETE FROM live_matches WHERE nc_wrestler_name = 'Taylor Williams' AND opponent_name = 'Audrey Rogotzke' AND result = 'loss';

-- Fixed column name from nc_wrestler_name to wrestler_name for win_alerts table
DELETE FROM win_alerts WHERE wrestler_name = 'Kate Hayes' AND opponent_name = 'Corynne Mcnulty';
DELETE FROM win_alerts WHERE wrestler_name = 'Riley Johnson' AND opponent_name = 'Mila Mantanona';
DELETE FROM win_alerts WHERE wrestler_name = 'Georgia Mcgee' AND opponent_name = 'Ema Durst';

-- 1. Bella Johnson (95) - LOSS
INSERT INTO live_matches (nc_wrestler_name, weight_class, result, opponent_name, nc_score, opponent_score, win_type)
SELECT 'Bella Johnson', '95', 'loss', 'Katelyn Rowles', 0, 7, 'VFA'
WHERE NOT EXISTS (
  SELECT 1 FROM live_matches 
  WHERE nc_wrestler_name = 'Bella Johnson' AND opponent_name = 'Katelyn Rowles'
);

-- 2. Kate Hayes (132) - LOSS (corrected)
INSERT INTO live_matches (nc_wrestler_name, weight_class, result, opponent_name, nc_score, opponent_score, win_type)
SELECT 'Kate Hayes', '132', 'loss', 'Corynne Mcnulty', 0, 10, 'VSU'
WHERE NOT EXISTS (
  SELECT 1 FROM live_matches 
  WHERE nc_wrestler_name = 'Kate Hayes' AND opponent_name = 'Corynne Mcnulty'
);

-- 3. Iyanna Crawford (132) - WIN
INSERT INTO live_matches (nc_wrestler_name, weight_class, result, opponent_name, nc_score, opponent_score, win_type)
SELECT 'Iyanna Crawford', '132', 'win', 'Kit Alsaker', 10, 0, 'VSU'
WHERE NOT EXISTS (
  SELECT 1 FROM live_matches 
  WHERE nc_wrestler_name = 'Iyanna Crawford' AND opponent_name = 'Kit Alsaker'
);

-- 4. Isabella Hernandez (132) - WIN
INSERT INTO live_matches (nc_wrestler_name, weight_class, result, opponent_name, nc_score, opponent_score, win_type)
SELECT 'Isabella Hernandez', '132', 'win', 'Julianna Hernandez', 9, 0, 'VPO'
WHERE NOT EXISTS (
  SELECT 1 FROM live_matches 
  WHERE nc_wrestler_name = 'Isabella Hernandez' AND opponent_name = 'Julianna Hernandez'
);

-- 5. Riley Johnson (138) - LOSS (corrected)
INSERT INTO live_matches (nc_wrestler_name, weight_class, result, opponent_name, nc_score, opponent_score, win_type)
SELECT 'Riley Johnson', '138', 'loss', 'Mila Mantanona', 5, 9, 'VPO1'
WHERE NOT EXISTS (
  SELECT 1 FROM live_matches 
  WHERE nc_wrestler_name = 'Riley Johnson' AND opponent_name = 'Mila Mantanona'
);

-- 6. Georgia Mcgee (138) - LOSS (corrected)
INSERT INTO live_matches (nc_wrestler_name, weight_class, result, opponent_name, nc_score, opponent_score, win_type)
SELECT 'Georgia Mcgee', '138', 'loss', 'Ema Durst', 0, 10, 'VSU'
WHERE NOT EXISTS (
  SELECT 1 FROM live_matches 
  WHERE nc_wrestler_name = 'Georgia Mcgee' AND opponent_name = 'Ema Durst'
);

-- 7. Riley Paden (148) - WIN
INSERT INTO live_matches (nc_wrestler_name, weight_class, result, opponent_name, nc_score, opponent_score, win_type)
SELECT 'Riley Paden', '148', 'win', 'Sophia Flores', 9, 7, 'VPO1'
WHERE NOT EXISTS (
  SELECT 1 FROM live_matches 
  WHERE nc_wrestler_name = 'Riley Paden' AND opponent_name = 'Sophia Flores'
);

-- 8. Taylor Williams (148) - WIN (corrected)
INSERT INTO live_matches (nc_wrestler_name, weight_class, result, opponent_name, nc_score, opponent_score, win_type)
SELECT 'Taylor Williams', '148', 'win', 'Audrey Rogotzke', 10, 4, 'VPO1'
WHERE NOT EXISTS (
  SELECT 1 FROM live_matches 
  WHERE nc_wrestler_name = 'Taylor Williams' AND opponent_name = 'Audrey Rogotzke'
);

-- 9. Casey Dixon (160) - LOSS
INSERT INTO live_matches (nc_wrestler_name, weight_class, result, opponent_name, nc_score, opponent_score, win_type)
SELECT 'Casey Dixon', '160', 'loss', 'Octavia Walker', 0, 10, 'VSU'
WHERE NOT EXISTS (
  SELECT 1 FROM live_matches 
  WHERE nc_wrestler_name = 'Casey Dixon' AND opponent_name = 'Octavia Walker'
);

-- 10. Michaila Johnson (160) - LOSS
INSERT INTO live_matches (nc_wrestler_name, weight_class, result, opponent_name, nc_score, opponent_score, win_type)
SELECT 'Michaila Johnson', '160', 'loss', 'Samarah Tafiti', 2, 2, 'VFA'
WHERE NOT EXISTS (
  SELECT 1 FROM live_matches 
  WHERE nc_wrestler_name = 'Michaila Johnson' AND opponent_name = 'Samarah Tafiti'
);

-- 11. Savada Kitchen (200) - WIN
INSERT INTO live_matches (nc_wrestler_name, weight_class, result, opponent_name, nc_score, opponent_score, win_type)
SELECT 'Savada Kitchen', '200', 'win', 'Marcella Bonner', 6, 0, 'VPO'
WHERE NOT EXISTS (
  SELECT 1 FROM live_matches 
  WHERE nc_wrestler_name = 'Savada Kitchen' AND opponent_name = 'Marcella Bonner'
);

-- 12. Savada Kitchen (200) - WIN (injury)
INSERT INTO live_matches (nc_wrestler_name, weight_class, result, opponent_name, nc_score, opponent_score, win_type)
SELECT 'Savada Kitchen', '200', 'win', 'Mia Cienega', 0, 0, 'VIN'
WHERE NOT EXISTS (
  SELECT 1 FROM live_matches 
  WHERE nc_wrestler_name = 'Savada Kitchen' AND opponent_name = 'Mia Cienega'
);

-- Fixed column names for win_alerts: wrestler_name instead of nc_wrestler_name, score instead of nc_score/opponent_score
INSERT INTO win_alerts (wrestler_name, weight_class, opponent_name, win_type, score)
SELECT 'Iyanna Crawford', '132', 'Kit Alsaker', 'VSU', '10-0'
WHERE NOT EXISTS (SELECT 1 FROM win_alerts WHERE wrestler_name = 'Iyanna Crawford' AND opponent_name = 'Kit Alsaker');

INSERT INTO win_alerts (wrestler_name, weight_class, opponent_name, win_type, score)
SELECT 'Isabella Hernandez', '132', 'Julianna Hernandez', 'VPO', '9-0'
WHERE NOT EXISTS (SELECT 1 FROM win_alerts WHERE wrestler_name = 'Isabella Hernandez' AND opponent_name = 'Julianna Hernandez');

INSERT INTO win_alerts (wrestler_name, weight_class, opponent_name, win_type, score)
SELECT 'Riley Paden', '148', 'Sophia Flores', 'VPO1', '9-7'
WHERE NOT EXISTS (SELECT 1 FROM win_alerts WHERE wrestler_name = 'Riley Paden' AND opponent_name = 'Sophia Flores');

INSERT INTO win_alerts (wrestler_name, weight_class, opponent_name, win_type, score)
SELECT 'Taylor Williams', '148', 'Audrey Rogotzke', 'VPO1', '10-4'
WHERE NOT EXISTS (SELECT 1 FROM win_alerts WHERE wrestler_name = 'Taylor Williams' AND opponent_name = 'Audrey Rogotzke');

INSERT INTO win_alerts (wrestler_name, weight_class, opponent_name, win_type, score)
SELECT 'Savada Kitchen', '200', 'Marcella Bonner', 'VPO', '6-0'
WHERE NOT EXISTS (SELECT 1 FROM win_alerts WHERE wrestler_name = 'Savada Kitchen' AND opponent_name = 'Marcella Bonner');

INSERT INTO win_alerts (wrestler_name, weight_class, opponent_name, win_type, score)
SELECT 'Savada Kitchen', '200', 'Mia Cienega', 'VIN', '0-0'
WHERE NOT EXISTS (SELECT 1 FROM win_alerts WHERE wrestler_name = 'Savada Kitchen' AND opponent_name = 'Mia Cienega');

-- Recalculate records for all affected wrestlers
UPDATE nc_roster SET
  wins = (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_name = nc_roster.name AND result = 'win'),
  losses = (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_name = nc_roster.name AND result = 'loss'),
  bracket_status = CASE
    WHEN (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_name = nc_roster.name AND result = 'loss') >= 2 THEN 'eliminated'
    ELSE 'active'
  END
WHERE name IN ('Bella Johnson', 'Kate Hayes', 'Iyanna Crawford', 'Isabella Hernandez', 'Riley Johnson', 
               'Georgia Mcgee', 'Riley Paden', 'Taylor Williams', 'Casey Dixon', 'Michaila Johnson', 'Savada Kitchen');

-- Show final records
SELECT name, weight_class, wins, losses, bracket_status
FROM nc_roster
WHERE name IN ('Bella Johnson', 'Kate Hayes', 'Iyanna Crawford', 'Isabella Hernandez', 'Riley Johnson', 
               'Georgia Mcgee', 'Riley Paden', 'Taylor Williams', 'Casey Dixon', 'Michaila Johnson', 'Savada Kitchen')
ORDER BY weight_class, name;

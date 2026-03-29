-- Check if wrestlers exist and add 4 women's matches
-- Jaclyn Bouzakis (100) WIN vs Aya Ghamlouch 10-0 VSU
-- Yaleen Khang (100) WIN vs Ella Giallombardo 4-0 VFA
-- Sydney Martin (100) LOSS to Lealani Valdez 0-4 VFA
-- Savada Kitchen (200) LOSS to Racheal Adolphe 0-6 VPO

-- Check if matches already exist
SELECT 
  nc_wrestler_name,
  weight_class,
  result,
  opponent_name,
  nc_score,
  opponent_score,
  win_type
FROM live_matches
WHERE nc_wrestler_name IN ('Jaclyn Bouzakis', 'Yaleen Khang', 'Sydney Martin', 'Savada Kitchen')
  AND opponent_name IN ('Aya Ghamlouch', 'Ella Giallombardo', 'Lealani Valdez', 'Racheal Adolphe')
ORDER BY nc_wrestler_name;

-- Add Jaclyn Bouzakis WIN (if not exists)
INSERT INTO live_matches (nc_wrestler_name, weight_class, result, opponent_name, opponent_state, nc_score, opponent_score, win_type)
SELECT 'Jaclyn Bouzakis', '100', 'win', 'Aya Ghamlouch', 'GA', 10, 0, 'VSU'
WHERE NOT EXISTS (
  SELECT 1 FROM live_matches 
  WHERE nc_wrestler_name = 'Jaclyn Bouzakis' 
    AND opponent_name = 'Aya Ghamlouch'
    AND weight_class = '100'
);

-- Add Yaleen Khang WIN (if not exists)
INSERT INTO live_matches (nc_wrestler_name, weight_class, result, opponent_name, opponent_state, nc_score, opponent_score, win_type)
SELECT 'Yaleen Khang', '100', 'win', 'Ella Giallombardo', 'MI', 4, 0, 'VFA'
WHERE NOT EXISTS (
  SELECT 1 FROM live_matches 
  WHERE nc_wrestler_name = 'Yaleen Khang' 
    AND opponent_name = 'Ella Giallombardo'
    AND weight_class = '100'
);

-- Add Sydney Martin LOSS (if not exists)
INSERT INTO live_matches (nc_wrestler_name, weight_class, result, opponent_name, opponent_state, nc_score, opponent_score, win_type)
SELECT 'Sydney Martin', '100', 'loss', 'Lealani Valdez', 'CO', 0, 4, 'VFA'
WHERE NOT EXISTS (
  SELECT 1 FROM live_matches 
  WHERE nc_wrestler_name = 'Sydney Martin' 
    AND opponent_name = 'Lealani Valdez'
    AND weight_class = '100'
);

-- Add Savada Kitchen LOSS (if not exists)
INSERT INTO live_matches (nc_wrestler_name, weight_class, result, opponent_name, opponent_state, nc_score, opponent_score, win_type)
SELECT 'Savada Kitchen', '200', 'loss', 'Racheal Adolphe', 'IN', 0, 6, 'VPO'
WHERE NOT EXISTS (
  SELECT 1 FROM live_matches 
  WHERE nc_wrestler_name = 'Savada Kitchen' 
    AND opponent_name = 'Racheal Adolphe'
    AND weight_class = '200'
);

-- Recalculate records for all 4 wrestlers
UPDATE nc_roster
SET 
  wins = (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_name = nc_roster.name AND result = 'win'),
  losses = (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_name = nc_roster.name AND result = 'loss'),
  bracket_status = CASE
    WHEN (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_name = nc_roster.name AND result = 'loss') >= 2 THEN 'eliminated'
    ELSE 'active'
  END
WHERE name IN ('Jaclyn Bouzakis', 'Yaleen Khang', 'Sydney Martin', 'Savada Kitchen');

-- Create win alerts for the 2 wins (if not exists)
INSERT INTO win_alerts (wrestler_name, weight_class, opponent_name, opponent_seed, win_type, score)
SELECT 'Jaclyn Bouzakis', '100', 'Aya Ghamlouch', NULL, 'VSU', '10-0'
WHERE NOT EXISTS (
  SELECT 1 FROM win_alerts 
  WHERE wrestler_name = 'Jaclyn Bouzakis' 
    AND opponent_name = 'Aya Ghamlouch'
);

INSERT INTO win_alerts (wrestler_name, weight_class, opponent_name, opponent_seed, win_type, score)
SELECT 'Yaleen Khang', '100', 'Ella Giallombardo', NULL, 'VFA', '4-0'
WHERE NOT EXISTS (
  SELECT 1 FROM win_alerts 
  WHERE wrestler_name = 'Yaleen Khang' 
    AND opponent_name = 'Ella Giallombardo'
);

-- Show final records
SELECT 
  name,
  weight_class,
  wins,
  losses,
  bracket_status
FROM nc_roster
WHERE name IN ('Jaclyn Bouzakis', 'Yaleen Khang', 'Sydney Martin', 'Savada Kitchen')
ORDER BY name;

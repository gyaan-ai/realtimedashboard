-- Add 25 new women's matches with duplicate prevention
-- Only adds matches that don't already exist

-- Replaced 'score' column with 'nc_score' and 'opponent_score' columns, parsing score strings

-- Jaclyn Bouzakis WIN vs Samantha Massey (100 lbs)
INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, result, win_type, nc_score, opponent_score, round)
SELECT 'Jaclyn Bouzakis', 'Samantha Massey', 'NY', '100', 'W', 'VSU', 11, 0, 'Quarter-Finals'
WHERE NOT EXISTS (
  SELECT 1 FROM live_matches 
  WHERE nc_wrestler_name = 'Jaclyn Bouzakis' 
  AND opponent_name = 'Samantha Massey' 
  AND weight_class = '100'
);

-- Yaleen Khang LOSS vs Rebecca Marin (100 lbs)
INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, result, win_type, nc_score, opponent_score, round)
SELECT 'Yaleen Khang', 'Rebecca Marin', 'FL', '100', 'L', 'VPO1', 12, 16, 'Consi of 16 #2'
WHERE NOT EXISTS (
  SELECT 1 FROM live_matches 
  WHERE nc_wrestler_name = 'Yaleen Khang' 
  AND opponent_name = 'Rebecca Marin' 
  AND weight_class = '100'
);

-- Peyton Smith LOSS vs Addysin Mollendor (112 lbs)
INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, result, win_type, nc_score, opponent_score, round)
SELECT 'Peyton Smith', 'Addysin Mollendor', 'MS', '112', 'L', 'VFA', 4, 10, 'Consi of 16 #1'
WHERE NOT EXISTS (
  SELECT 1 FROM live_matches 
  WHERE nc_wrestler_name = 'Peyton Smith' 
  AND opponent_name = 'Addysin Mollendor' 
  AND weight_class = '112'
);

-- Zainab Hijawi LOSS vs Alexandria Barskiy (112 lbs)
INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, result, win_type, nc_score, opponent_score, round)
SELECT 'Zainab Hijawi', 'Alexandria Barskiy', 'NJ', '112', 'L', 'VPO1', 4, 8, 'Consi of 32 #2'
WHERE NOT EXISTS (
  SELECT 1 FROM live_matches 
  WHERE nc_wrestler_name = 'Zainab Hijawi' 
  AND opponent_name = 'Alexandria Barskiy' 
  AND weight_class = '112'
);

-- Savannah Kerr LOSS vs Aneishka Santos-baez (112 lbs)
INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, result, win_type, nc_score, opponent_score, round)
SELECT 'Savannah Kerr', 'Aneishka Santos-baez', 'PR', '112', 'L', 'VFA', 0, 6, 'Consi of 32 #2'
WHERE NOT EXISTS (
  SELECT 1 FROM live_matches 
  WHERE nc_wrestler_name = 'Savannah Kerr' 
  AND opponent_name = 'Aneishka Santos-baez' 
  AND weight_class = '112'
);

-- Veronika Wilson LOSS vs Kaylee Vera (118 lbs)
INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, result, win_type, nc_score, opponent_score, round)
SELECT 'Veronika Wilson', 'Kaylee Vera', 'OH', '118', 'L', 'VSU', 0, 10, 'Consi of 32 #2'
WHERE NOT EXISTS (
  SELECT 1 FROM live_matches 
  WHERE nc_wrestler_name = 'Veronika Wilson' 
  AND opponent_name = 'Kaylee Vera' 
  AND weight_class = '118'
);

-- Sydney Mark WIN vs Nova Estrada (118 lbs)
INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, result, win_type, nc_score, opponent_score, round)
SELECT 'Sydney Mark', 'Nova Estrada', 'FL', '118', 'W', 'VPO1', 9, 2, 'Consi of 32 #2'
WHERE NOT EXISTS (
  SELECT 1 FROM live_matches 
  WHERE nc_wrestler_name = 'Sydney Mark' 
  AND opponent_name = 'Nova Estrada' 
  AND weight_class = '118'
);

-- Jiselle Riley LOSS vs Tessa Urias (118 lbs)
INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, result, win_type, nc_score, opponent_score, round)
SELECT 'Jiselle Riley', 'Tessa Urias', 'TX', '118', 'L', 'VSU', 0, 11, 'Consi of 32 #2'
WHERE NOT EXISTS (
  SELECT 1 FROM live_matches 
  WHERE nc_wrestler_name = 'Jiselle Riley' 
  AND opponent_name = 'Tessa Urias' 
  AND weight_class = '118'
);

-- Layla Abdenbi LOSS vs Jacianna Beltran (118 lbs)
INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, result, win_type, nc_score, opponent_score, round)
SELECT 'Layla Abdenbi', 'Jacianna Beltran', 'AZ', '118', 'L', 'VSU', 0, 10, 'Consi of 32 #2'
WHERE NOT EXISTS (
  SELECT 1 FROM live_matches 
  WHERE nc_wrestler_name = 'Layla Abdenbi' 
  AND opponent_name = 'Jacianna Beltran' 
  AND weight_class = '118'
);

-- Claire Ballard LOSS vs Carleigh Clark (124 lbs)
INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, result, win_type, nc_score, opponent_score, round)
SELECT 'Claire Ballard', 'Carleigh Clark', 'OK', '124', 'L', 'VFA', 6, 14, 'Consi of 32 #2'
WHERE NOT EXISTS (
  SELECT 1 FROM live_matches 
  WHERE nc_wrestler_name = 'Claire Ballard' 
  AND opponent_name = 'Carleigh Clark' 
  AND weight_class = '124'
);

-- Abby Milbery LOSS vs Daliana Cartagena casiano (124 lbs)
INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, result, win_type, nc_score, opponent_score, round)
SELECT 'Abby Milbery', 'Daliana Cartagena casiano', 'FL', '124', 'L', 'VFA', 2, 8, 'Consi of 32 #2'
WHERE NOT EXISTS (
  SELECT 1 FROM live_matches 
  WHERE nc_wrestler_name = 'Abby Milbery' 
  AND opponent_name = 'Daliana Cartagena casiano' 
  AND weight_class = '124'
);

-- Julia Mcgee LOSS vs Lacie Knick (132 lbs)
INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, result, win_type, nc_score, opponent_score, round)
SELECT 'Julia Mcgee', 'Lacie Knick', 'OH', '132', 'L', 'VFA', 1, 9, 'Consi of 32 #2'
WHERE NOT EXISTS (
  SELECT 1 FROM live_matches 
  WHERE nc_wrestler_name = 'Julia Mcgee' 
  AND opponent_name = 'Lacie Knick' 
  AND weight_class = '132'
);

-- Kate Hayes LOSS vs Faye Schachtner (132 lbs)
INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, result, win_type, nc_score, opponent_score, round)
SELECT 'Kate Hayes', 'Faye Schachtner', 'WI', '132', 'L', 'VFA', 0, 5, 'Consi of 32 #2'
WHERE NOT EXISTS (
  SELECT 1 FROM live_matches 
  WHERE nc_wrestler_name = 'Kate Hayes' 
  AND opponent_name = 'Faye Schachtner' 
  AND weight_class = '132'
);

-- Averi Baisley WIN vs Adriana Murray (132 lbs)
INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, result, win_type, nc_score, opponent_score, round)
SELECT 'Averi Baisley', 'Adriana Murray', 'MI', '132', 'W', 'VSU1', 13, 3, 'Consi of 32 #2'
WHERE NOT EXISTS (
  SELECT 1 FROM live_matches 
  WHERE nc_wrestler_name = 'Averi Baisley' 
  AND opponent_name = 'Adriana Murray' 
  AND weight_class = '132'
);

-- Jasmine Laing LOSS vs Victoria Espinoza (132 lbs)
INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, result, win_type, nc_score, opponent_score, round)
SELECT 'Jasmine Laing', 'Victoria Espinoza', 'CA', '132', 'L', 'VFA', 2, 8, 'Consi of 32 #2'
WHERE NOT EXISTS (
  SELECT 1 FROM live_matches 
  WHERE nc_wrestler_name = 'Jasmine Laing' 
  AND opponent_name = 'Victoria Espinoza' 
  AND weight_class = '132'
);

-- Lilyann Blair WIN vs Madelynn Purdy (132 lbs)
INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, result, win_type, nc_score, opponent_score, round)
SELECT 'Lilyann Blair', 'Madelynn Purdy', 'SC', '132', 'W', 'VFA', 8, 0, 'Consi of 32 #2'
WHERE NOT EXISTS (
  SELECT 1 FROM live_matches 
  WHERE nc_wrestler_name = 'Lilyann Blair' 
  AND opponent_name = 'Madelynn Purdy' 
  AND weight_class = '132'
);

-- Aydelynn Collins LOSS vs Brooke Deeter (138 lbs)
INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, result, win_type, nc_score, opponent_score, round)
SELECT 'Aydelynn Collins', 'Brooke Deeter', 'UT', '138', 'L', 'VSU1', 1, 12, 'Consi of 32 #2'
WHERE NOT EXISTS (
  SELECT 1 FROM live_matches 
  WHERE nc_wrestler_name = 'Aydelynn Collins' 
  AND opponent_name = 'Brooke Deeter' 
  AND weight_class = '138'
);

-- Kierra Rush LOSS vs Kailani Barrientos (138 lbs)
INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, result, win_type, nc_score, opponent_score, round)
SELECT 'Kierra Rush', 'Kailani Barrientos', 'FL', '138', 'L', 'VFA', 0, 6, 'Consi of 32 #2'
WHERE NOT EXISTS (
  SELECT 1 FROM live_matches 
  WHERE nc_wrestler_name = 'Kierra Rush' 
  AND opponent_name = 'Kailani Barrientos' 
  AND weight_class = '138'
);

-- Nola Walker LOSS vs Kimber Alford (138 lbs)
INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, result, win_type, nc_score, opponent_score, round)
SELECT 'Nola Walker', 'Kimber Alford', 'AL', '138', 'L', 'VSU', 0, 10, 'Consi of 32 #2'
WHERE NOT EXISTS (
  SELECT 1 FROM live_matches 
  WHERE nc_wrestler_name = 'Nola Walker' 
  AND opponent_name = 'Kimber Alford' 
  AND weight_class = '138'
);

-- Rylie White LOSS vs Giavonna Good (138 lbs)
INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, result, win_type, nc_score, opponent_score, round)
SELECT 'Rylie White', 'Giavonna Good', 'UT', '138', 'L', 'VFA', 0, 4, 'Consi of 32 #2'
WHERE NOT EXISTS (
  SELECT 1 FROM live_matches 
  WHERE nc_wrestler_name = 'Rylie White' 
  AND opponent_name = 'Giavonna Good' 
  AND weight_class = '138'
);

-- Amelia Pranka LOSS vs Audrey Rogotzke (148 lbs)
INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, result, win_type, nc_score, opponent_score, round)
SELECT 'Amelia Pranka', 'Audrey Rogotzke', 'MN', '148', 'L', 'VFA', 2, 4, 'Consi of 32 #2'
WHERE NOT EXISTS (
  SELECT 1 FROM live_matches 
  WHERE nc_wrestler_name = 'Amelia Pranka' 
  AND opponent_name = 'Audrey Rogotzke' 
  AND weight_class = '148'
);

-- Laila Tellez LOSS vs Makayla Hinchey (148 lbs)
INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, result, win_type, nc_score, opponent_score, round)
SELECT 'Laila Tellez', 'Makayla Hinchey', 'SC', '148', 'L', 'VPO1', 2, 4, 'Consi of 32 #2'
WHERE NOT EXISTS (
  SELECT 1 FROM live_matches 
  WHERE nc_wrestler_name = 'Laila Tellez' 
  AND opponent_name = 'Makayla Hinchey' 
  AND weight_class = '148'
);

-- Emma Yopp LOSS vs Torrina Rushing (160 lbs)
INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, result, win_type, nc_score, opponent_score, round)
SELECT 'Emma Yopp', 'Torrina Rushing', 'FL', '160', 'L', 'VSU', 0, 11, 'Consi of 16 #2'
WHERE NOT EXISTS (
  SELECT 1 FROM live_matches 
  WHERE nc_wrestler_name = 'Emma Yopp' 
  AND opponent_name = 'Torrina Rushing' 
  AND weight_class = '160'
);

-- Kelly Mccarthy LOSS vs Esperanza Calvillo (160 lbs)
INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, result, win_type, nc_score, opponent_score, round)
SELECT 'Kelly Mccarthy', 'Esperanza Calvillo', 'MN', '160', 'L', 'VSU', 0, 10, 'Consi of 16 #2'
WHERE NOT EXISTS (
  SELECT 1 FROM live_matches 
  WHERE nc_wrestler_name = 'Kelly Mccarthy' 
  AND opponent_name = 'Esperanza Calvillo' 
  AND weight_class = '160'
);

-- Kaylah Evans LOSS vs Samarah Tafiti (160 lbs)
INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, result, win_type, nc_score, opponent_score, round)
SELECT 'Kaylah Evans', 'Samarah Tafiti', 'TN', '160', 'L', 'VSU1', 2, 12, 'Consi of 16 #2'
WHERE NOT EXISTS (
  SELECT 1 FROM live_matches 
  WHERE nc_wrestler_name = 'Kaylah Evans' 
  AND opponent_name = 'Samarah Tafiti' 
  AND weight_class = '160'
);

-- Create win alerts for the 4 wins
INSERT INTO win_alerts (wrestler_name, opponent_name, weight_class, win_type, score)
SELECT 'Jaclyn Bouzakis', 'Samantha Massey', '100', 'VSU', '11-0'
WHERE NOT EXISTS (
  SELECT 1 FROM win_alerts 
  WHERE wrestler_name = 'Jaclyn Bouzakis' 
  AND opponent_name = 'Samantha Massey'
);

INSERT INTO win_alerts (wrestler_name, opponent_name, weight_class, win_type, score)
SELECT 'Sydney Mark', 'Nova Estrada', '118', 'VPO1', '9-2'
WHERE NOT EXISTS (
  SELECT 1 FROM win_alerts 
  WHERE wrestler_name = 'Sydney Mark' 
  AND opponent_name = 'Nova Estrada'
);

INSERT INTO win_alerts (wrestler_name, opponent_name, weight_class, win_type, score)
SELECT 'Averi Baisley', 'Adriana Murray', '132', 'VSU1', '13-3'
WHERE NOT EXISTS (
  SELECT 1 FROM win_alerts 
  WHERE wrestler_name = 'Averi Baisley' 
  AND opponent_name = 'Adriana Murray'
);

INSERT INTO win_alerts (wrestler_name, opponent_name, weight_class, win_type, score)
SELECT 'Lilyann Blair', 'Madelynn Purdy', '132', 'VFA', '8-0'
WHERE NOT EXISTS (
  SELECT 1 FROM win_alerts 
  WHERE wrestler_name = 'Lilyann Blair' 
  AND opponent_name = 'Madelynn Purdy'
);

-- Recalculate all women's records based on their matches
UPDATE nc_roster r
SET 
  wins = (
    SELECT COUNT(*) 
    FROM live_matches m 
    WHERE m.nc_wrestler_name = r.name 
    AND m.result = 'W'
    AND m.weight_class IN ('95', '100', '106', '112', '118', '124', '132', '138', '148', '160', '200')
  ),
  losses = (
    SELECT COUNT(*) 
    FROM live_matches m 
    WHERE m.nc_wrestler_name = r.name 
    AND m.result = 'L'
    AND m.weight_class IN ('95', '100', '106', '112', '118', '124', '132', '138', '148', '160', '200')
  ),
  bracket_status = CASE 
    WHEN (
      SELECT COUNT(*) 
      FROM live_matches m 
      WHERE m.nc_wrestler_name = r.name 
      AND m.result = 'L'
      AND m.weight_class IN ('95', '100', '106', '112', '118', '124', '132', '138', '148', '160', '200')
    ) >= 2 THEN 'eliminated'
    ELSE 'active'
  END
WHERE r.gender = 'Female'
AND r.weight_class IN ('95', '100', '106', '112', '118', '124', '132', '138', '148', '160', '200');

-- Display summary
SELECT 
  'Added 25 new women matches' as summary,
  COUNT(*) as total_women_matches
FROM live_matches
WHERE weight_class IN ('95', '100', '106', '112', '118', '124', '132', '138', '148', '160', '200');

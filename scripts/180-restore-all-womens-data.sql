-- Restore all women's wrestling data from JSON
-- This script ONLY affects women's data (weight classes 95-200)
-- Men's data is completely untouched

-- Removed city and state columns that don't exist in nc_roster schema
-- First, ensure all women wrestlers exist in nc_roster
INSERT INTO nc_roster (name, weight_class, gender, wins, losses, bracket_status)
SELECT 'Jaclyn Bouzakis', '100', 'Female', 0, 0, 'active'
WHERE NOT EXISTS (SELECT 1 FROM nc_roster WHERE name = 'Jaclyn Bouzakis' AND weight_class = '100');

INSERT INTO nc_roster (name, weight_class, gender, wins, losses, bracket_status)
SELECT 'Isabella Hernandez', '132', 'Female', 0, 0, 'active'
WHERE NOT EXISTS (SELECT 1 FROM nc_roster WHERE name = 'Isabella Hernandez' AND weight_class = '132');

INSERT INTO nc_roster (name, weight_class, gender, wins, losses, bracket_status)
SELECT 'Iyanna Crawford', '132', 'Female', 0, 0, 'active'
WHERE NOT EXISTS (SELECT 1 FROM nc_roster WHERE name = 'Iyanna Crawford' AND weight_class = '132');

INSERT INTO nc_roster (name, weight_class, gender, wins, losses, bracket_status)
SELECT 'Riley Paden', '148', 'Female', 0, 0, 'active'
WHERE NOT EXISTS (SELECT 1 FROM nc_roster WHERE name = 'Riley Paden' AND weight_class = '148');

INSERT INTO nc_roster (name, weight_class, gender, wins, losses, bracket_status)
SELECT 'Savada Kitchen', '200', 'Female', 0, 0, 'active'
WHERE NOT EXISTS (SELECT 1 FROM nc_roster WHERE name = 'Savada Kitchen' AND weight_class = '200');

INSERT INTO nc_roster (name, weight_class, gender, wins, losses, bracket_status)
SELECT 'Yaleen Khang', '100', 'Female', 0, 0, 'active'
WHERE NOT EXISTS (SELECT 1 FROM nc_roster WHERE name = 'Yaleen Khang' AND weight_class = '100');

INSERT INTO nc_roster (name, weight_class, gender, wins, losses, bracket_status)
SELECT 'Lauren Samuel', '124', 'Female', 0, 0, 'active'
WHERE NOT EXISTS (SELECT 1 FROM nc_roster WHERE name = 'Lauren Samuel' AND weight_class = '124');

INSERT INTO nc_roster (name, weight_class, gender, wins, losses, bracket_status)
SELECT 'Faith Bane', '148', 'Female', 0, 0, 'active'
WHERE NOT EXISTS (SELECT 1 FROM nc_roster WHERE name = 'Faith Bane' AND weight_class = '148');

INSERT INTO nc_roster (name, weight_class, gender, wins, losses, bracket_status)
SELECT 'Taylor Williams', '148', 'Female', 0, 0, 'active'
WHERE NOT EXISTS (SELECT 1 FROM nc_roster WHERE name = 'Taylor Williams' AND weight_class = '148');

INSERT INTO nc_roster (name, weight_class, gender, wins, losses, bracket_status)
SELECT 'Bella Johnson', '95', 'Female', 0, 0, 'active'
WHERE NOT EXISTS (SELECT 1 FROM nc_roster WHERE name = 'Bella Johnson' AND weight_class = '95');

INSERT INTO nc_roster (name, weight_class, gender, wins, losses, bracket_status)
SELECT 'Sydney Martin', '100', 'Female', 0, 0, 'active'
WHERE NOT EXISTS (SELECT 1 FROM nc_roster WHERE name = 'Sydney Martin' AND weight_class = '100');

INSERT INTO nc_roster (name, weight_class, gender, wins, losses, bracket_status)
SELECT 'Brianna Palmer', '106', 'Female', 0, 0, 'active'
WHERE NOT EXISTS (SELECT 1 FROM nc_roster WHERE name = 'Brianna Palmer' AND weight_class = '106');

INSERT INTO nc_roster (name, weight_class, gender, wins, losses, bracket_status)
SELECT 'Casey Dixon', '160', 'Female', 0, 0, 'active'
WHERE NOT EXISTS (SELECT 1 FROM nc_roster WHERE name = 'Casey Dixon' AND weight_class = '160');

INSERT INTO nc_roster (name, weight_class, gender, wins, losses, bracket_status)
SELECT 'Michaila Johnson', '160', 'Female', 0, 0, 'active'
WHERE NOT EXISTS (SELECT 1 FROM nc_roster WHERE name = 'Michaila Johnson' AND weight_class = '160');

INSERT INTO nc_roster (name, weight_class, gender, wins, losses, bracket_status)
SELECT 'Peyton Smith', '112', 'Female', 0, 0, 'active'
WHERE NOT EXISTS (SELECT 1 FROM nc_roster WHERE name = 'Peyton Smith' AND weight_class = '112');

INSERT INTO nc_roster (name, weight_class, gender, wins, losses, bracket_status)
SELECT 'Savannah Kerr', '112', 'Female', 0, 0, 'active'
WHERE NOT EXISTS (SELECT 1 FROM nc_roster WHERE name = 'Savannah Kerr' AND weight_class = '112');

INSERT INTO nc_roster (name, weight_class, gender, wins, losses, bracket_status)
SELECT 'Zainab Hijawi', '112', 'Female', 0, 0, 'active'
WHERE NOT EXISTS (SELECT 1 FROM nc_roster WHERE name = 'Zainab Hijawi' AND weight_class = '112');

INSERT INTO nc_roster (name, weight_class, gender, wins, losses, bracket_status)
SELECT 'Veronika Wilson', '118', 'Female', 0, 0, 'active'
WHERE NOT EXISTS (SELECT 1 FROM nc_roster WHERE name = 'Veronika Wilson' AND weight_class = '118');

INSERT INTO nc_roster (name, weight_class, gender, wins, losses, bracket_status)
SELECT 'Sydney Mark', '118', 'Female', 0, 0, 'active'
WHERE NOT EXISTS (SELECT 1 FROM nc_roster WHERE name = 'Sydney Mark' AND weight_class = '118');

INSERT INTO nc_roster (name, weight_class, gender, wins, losses, bracket_status)
SELECT 'Jiselle Riley', '118', 'Female', 0, 0, 'active'
WHERE NOT EXISTS (SELECT 1 FROM nc_roster WHERE name = 'Jiselle Riley' AND weight_class = '118');

INSERT INTO nc_roster (name, weight_class, gender, wins, losses, bracket_status)
SELECT 'Layla Abdenbi', '118', 'Female', 0, 0, 'active'
WHERE NOT EXISTS (SELECT 1 FROM nc_roster WHERE name = 'Layla Abdenbi' AND weight_class = '118');

INSERT INTO nc_roster (name, weight_class, gender, wins, losses, bracket_status)
SELECT 'Claire Ballard', '124', 'Female', 0, 0, 'active'
WHERE NOT EXISTS (SELECT 1 FROM nc_roster WHERE name = 'Claire Ballard' AND weight_class = '124');

INSERT INTO nc_roster (name, weight_class, gender, wins, losses, bracket_status)
SELECT 'Abby Milbery', '124', 'Female', 0, 0, 'active'
WHERE NOT EXISTS (SELECT 1 FROM nc_roster WHERE name = 'Abby Milbery' AND weight_class = '124');

INSERT INTO nc_roster (name, weight_class, gender, wins, losses, bracket_status)
SELECT 'Julia Mcgee', '132', 'Female', 0, 0, 'active'
WHERE NOT EXISTS (SELECT 1 FROM nc_roster WHERE name = 'Julia Mcgee' AND weight_class = '132');

INSERT INTO nc_roster (name, weight_class, gender, wins, losses, bracket_status)
SELECT 'Kate Hayes', '132', 'Female', 0, 0, 'active'
WHERE NOT EXISTS (SELECT 1 FROM nc_roster WHERE name = 'Kate Hayes' AND weight_class = '132');

INSERT INTO nc_roster (name, weight_class, gender, wins, losses, bracket_status)
SELECT 'Averi Baisley', '132', 'Female', 0, 0, 'active'
WHERE NOT EXISTS (SELECT 1 FROM nc_roster WHERE name = 'Averi Baisley' AND weight_class = '132');

INSERT INTO nc_roster (name, weight_class, gender, wins, losses, bracket_status)
SELECT 'Jasmine Laing', '132', 'Female', 0, 0, 'active'
WHERE NOT EXISTS (SELECT 1 FROM nc_roster WHERE name = 'Jasmine Laing' AND weight_class = '132');

INSERT INTO nc_roster (name, weight_class, gender, wins, losses, bracket_status)
SELECT 'Lilyann Blair', '132', 'Female', 0, 0, 'active'
WHERE NOT EXISTS (SELECT 1 FROM nc_roster WHERE name = 'Lilyann Blair' AND weight_class = '132');

INSERT INTO nc_roster (name, weight_class, gender, wins, losses, bracket_status)
SELECT 'Rylie White', '138', 'Female', 0, 0, 'active'
WHERE NOT EXISTS (SELECT 1 FROM nc_roster WHERE name = 'Rylie White' AND weight_class = '138');

INSERT INTO nc_roster (name, weight_class, gender, wins, losses, bracket_status)
SELECT 'Nola Walker', '138', 'Female', 0, 0, 'active'
WHERE NOT EXISTS (SELECT 1 FROM nc_roster WHERE name = 'Nola Walker' AND weight_class = '138');

INSERT INTO nc_roster (name, weight_class, gender, wins, losses, bracket_status)
SELECT 'Mia Lavigne', '138', 'Female', 0, 0, 'active'
WHERE NOT EXISTS (SELECT 1 FROM nc_roster WHERE name = 'Mia Lavigne' AND weight_class = '138');

INSERT INTO nc_roster (name, weight_class, gender, wins, losses, bracket_status)
SELECT 'Kierra Rush', '138', 'Female', 0, 0, 'active'
WHERE NOT EXISTS (SELECT 1 FROM nc_roster WHERE name = 'Kierra Rush' AND weight_class = '138');

INSERT INTO nc_roster (name, weight_class, gender, wins, losses, bracket_status)
SELECT 'Aydelynn Collins', '138', 'Female', 0, 0, 'active'
WHERE NOT EXISTS (SELECT 1 FROM nc_roster WHERE name = 'Aydelynn Collins' AND weight_class = '138');

INSERT INTO nc_roster (name, weight_class, gender, wins, losses, bracket_status)
SELECT 'Riley Johnson', '138', 'Female', 0, 0, 'active'
WHERE NOT EXISTS (SELECT 1 FROM nc_roster WHERE name = 'Riley Johnson' AND weight_class = '138');

INSERT INTO nc_roster (name, weight_class, gender, wins, losses, bracket_status)
SELECT 'Georgia Mcgee', '138', 'Female', 0, 0, 'active'
WHERE NOT EXISTS (SELECT 1 FROM nc_roster WHERE name = 'Georgia Mcgee' AND weight_class = '138');

INSERT INTO nc_roster (name, weight_class, gender, wins, losses, bracket_status)
SELECT 'Amelia Pranka', '148', 'Female', 0, 0, 'active'
WHERE NOT EXISTS (SELECT 1 FROM nc_roster WHERE name = 'Amelia Pranka' AND weight_class = '148');

INSERT INTO nc_roster (name, weight_class, gender, wins, losses, bracket_status)
SELECT 'Laila Tellez', '148', 'Female', 0, 0, 'active'
WHERE NOT EXISTS (SELECT 1 FROM nc_roster WHERE name = 'Laila Tellez' AND weight_class = '148');

INSERT INTO nc_roster (name, weight_class, gender, wins, losses, bracket_status)
SELECT 'Madelyn Korvink', '148', 'Female', 0, 0, 'active'
WHERE NOT EXISTS (SELECT 1 FROM nc_roster WHERE name = 'Madelyn Korvink' AND weight_class = '148');

INSERT INTO nc_roster (name, weight_class, gender, wins, losses, bracket_status)
SELECT 'Emma Yopp', '160', 'Female', 0, 0, 'active'
WHERE NOT EXISTS (SELECT 1 FROM nc_roster WHERE name = 'Emma Yopp' AND weight_class = '160');

INSERT INTO nc_roster (name, weight_class, gender, wins, losses, bracket_status)
SELECT 'Kelly Mccarthy', '160', 'Female', 0, 0, 'active'
WHERE NOT EXISTS (SELECT 1 FROM nc_roster WHERE name = 'Kelly Mccarthy' AND weight_class = '160');

INSERT INTO nc_roster (name, weight_class, gender, wins, losses, bracket_status)
SELECT 'Kaylah Evans', '160', 'Female', 0, 0, 'active'
WHERE NOT EXISTS (SELECT 1 FROM nc_roster WHERE name = 'Kaylah Evans' AND weight_class = '160');

-- Delete existing women's matches to start fresh (ONLY women's weight classes)
DELETE FROM live_matches 
WHERE weight_class IN ('95', '100', '106', '112', '118', '124', '132', '138', '148', '160', '200');

-- Insert all women's matches
INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, result, win_type, nc_score, opponent_score, round, is_notable)
VALUES
  -- Jaclyn Bouzakis (2-0)
  ('Jaclyn Bouzakis', 'Sophia Toscano', 'CA', '100', 'W', 'VSU', 10, 0, 'Round of 32', false),
  ('Jaclyn Bouzakis', 'Aya Ghamlouch', 'GA', '100', 'W', 'VSU', 10, 0, 'Round of 16', false),
  
  -- Isabella Hernandez (2-0)
  ('Isabella Hernandez', 'Kamilliah Rice', 'FL', '132', 'W', 'VPO', 6, 0, 'Round of 64', false),
  ('Isabella Hernandez', 'Julianna Hernandez', 'NY', '132', 'W', 'VPO', 9, 0, 'Round of 32', false),
  
  -- Iyanna Crawford (2-0)
  ('Iyanna Crawford', 'Lucia Crossken', 'PA', '132', 'W', 'VSU1', 13, 2, 'Round of 64', false),
  ('Iyanna Crawford', 'Kit Alsaker', 'WI', '132', 'W', 'VSU', 10, 0, 'Round of 32', false),
  
  -- Riley Paden (2-0)
  ('Riley Paden', 'Givyn Dyer', 'SC', '148', 'W', 'VFA', 4, 4, 'Round of 64', false),
  ('Riley Paden', 'Sophia Flores', 'CO', '148', 'W', 'VPO1', 9, 7, 'Round of 32', false),
  
  -- Savada Kitchen (2-1)
  ('Savada Kitchen', 'Racheal Adolphe', 'IN', '200', 'L', 'VPO', 0, 6, 'Round of 16', false),
  ('Savada Kitchen', 'Marcella Bonner', 'FL', '200', 'W', 'VPO', 6, 0, 'Consi of 8 #1', false),
  ('Savada Kitchen', 'Mia Cienega', 'WA', '200', 'W', 'VIN', 0, 0, 'Consi of 8 #2', false),
  
  -- Yaleen Khang (1-1)
  ('Yaleen Khang', 'Peggy susan Dean', 'CO', '100', 'L', 'VFA', 0, 9, 'Round of 32', false),
  ('Yaleen Khang', 'Ella Giallombardo', 'MI', '100', 'W', 'VFA', 4, 0, 'Consi of 16 #1', false),
  
  -- Lauren Samuel (1-0)
  ('Lauren Samuel', 'Victoria Carbonaro', 'NJ', '124', 'W', 'VIN', 6, 6, 'Round of 32', false),
  
  -- Faith Bane (1-0)
  ('Faith Bane', 'Kimberly Munoz', 'PA', '148', 'W', 'VFA', 8, 2, 'Round of 32', false),
  
  -- Taylor Williams (1-0)
  ('Taylor Williams', 'Audrey Rogotzke', 'MN', '148', 'W', 'VPO1', 10, 4, 'Round of 32', false),
  
  -- Bella Johnson (0-2)
  ('Bella Johnson', 'Lily Enos', 'IL', '95', 'L', 'VSU1', 2, 12, 'Round of 32', false),
  ('Bella Johnson', 'Katelyn Rowles', 'IN', '95', 'L', 'VFA', 0, 7, 'Consi of 16 #2', false),
  
  -- Sydney Martin (0-2)
  ('Sydney Martin', 'Serra Akyali', 'NY', '100', 'L', 'VSU', 0, 10, 'Round of 32', false),
  ('Sydney Martin', 'Lealani Valdez', 'CO', '100', 'L', 'VFA', 0, 4, 'Consi of 16 #1', false),
  
  -- Brianna Palmer (0-2)
  ('Brianna Palmer', 'Timmery Condit', 'CO', '106', 'L', 'VFA', 1, 4, 'Round of 32', false),
  ('Brianna Palmer', 'Brylee Irsik', 'NE', '106', 'L', 'VFA', 3, 8, 'Consi of 16 #1', false),
  
  -- Casey Dixon (0-2)
  ('Casey Dixon', 'Esperanza Calvillo', 'MN', '160', 'L', 'VSU', 0, 10, 'Round of 32', false),
  ('Casey Dixon', 'Octavia Walker', 'PA', '160', 'L', 'VSU', 0, 10, 'Consi of 16 #1', false),
  
  -- Michaila Johnson (0-2)
  ('Michaila Johnson', 'Kaili Manuel', 'MI', '160', 'L', 'VSU', 0, 10, 'Round of 32', false),
  ('Michaila Johnson', 'Samarah Tafiti', 'TN', '160', 'L', 'VFA', 2, 2, 'Consi of 16 #1', false),
  
  -- Peyton Smith (0-1)
  ('Peyton Smith', 'Zainab Albadri', 'MO', '112', 'L', 'VSU', 0, 12, 'Round of 32', false),
  
  -- Savannah Kerr (0-1)
  ('Savannah Kerr', 'Killian Evans', 'MO', '112', 'L', 'VSU', 0, 10, 'Round of 64', false),
  
  -- Zainab Hijawi (0-1)
  ('Zainab Hijawi', 'Morgan Turner', 'IL', '112', 'L', 'VSU', 0, 11, 'Round of 64', false),
  
  -- Veronika Wilson (0-1)
  ('Veronika Wilson', 'Kendal Haynie', 'FL', '118', 'L', 'VSU', 0, 10, 'Round of 32', false),
  
  -- Sydney Mark (0-1)
  ('Sydney Mark', 'Sophia Lee', 'TN', '118', 'L', 'VFA', 0, 7, 'Round of 64', false),
  
  -- Jiselle Riley (0-1)
  ('Jiselle Riley', 'Olivia Kearns', 'PA', '118', 'L', 'VSU1', 1, 12, 'Round of 64', false),
  
  -- Layla Abdenbi (0-1)
  ('Layla Abdenbi', 'Winter West', 'WA', '118', 'L', 'VSU', 0, 10, 'Round of 32', false),
  
  -- Claire Ballard (0-1)
  ('Claire Ballard', 'Epenesa Elison', 'CA', '124', 'L', 'VSU', 0, 10, 'Round of 32', false),
  
  -- Abby Milbery (0-1)
  ('Abby Milbery', 'Nahenahe Kalamau', 'HI', '124', 'L', 'VSU', 0, 10, 'Round of 32', false),
  
  -- Julia Mcgee (0-1)
  ('Julia Mcgee', 'Caroline Hilton', 'TN', '132', 'L', 'VSU', 0, 10, 'Round of 32', false),
  
  -- Kate Hayes (0-1)
  ('Kate Hayes', 'Corynne Mcnulty', 'MA', '132', 'L', 'VSU', 0, 10, 'Round of 32', false),
  
  -- Averi Baisley (0-1)
  ('Averi Baisley', 'Raenah Smith', 'PA', '132', 'L', 'VFA', 0, 6, 'Round of 64', false),
  
  -- Jasmine Laing (0-1)
  ('Jasmine Laing', 'Haley Smarsh', 'PA', '132', 'L', 'VPO1', 2, 11, 'Round of 64', false),
  
  -- Lilyann Blair (0-1)
  ('Lilyann Blair', 'Landri Vongonten', 'TX', '132', 'L', 'VFA', 0, 4, 'Round of 32', false),
  
  -- Rylie White (0-1)
  ('Rylie White', 'Savannah Chao', 'GA', '138', 'L', 'VSU', 0, 10, 'Round of 64', false),
  
  -- Nola Walker (0-1)
  ('Nola Walker', 'Morgan Lucio', 'AZ', '138', 'L', 'VSU', 0, 10, 'Round of 64', false),
  
  -- Mia Lavigne (0-1)
  ('Mia Lavigne', 'Jordyn Parker', 'TX', '138', 'L', 'VFA', 0, 4, 'Round of 32', false),
  
  -- Kierra Rush (0-1)
  ('Kierra Rush', 'Vivienne Gitke', 'CO', '138', 'L', 'VFA', 0, 6, 'Round of 64', false),
  
  -- Aydelynn Collins (0-1)
  ('Aydelynn Collins', 'Alanna Smith', 'OH', '138', 'L', 'VFA', 0, 4, 'Round of 64', false),
  
  -- Riley Johnson (0-1)
  ('Riley Johnson', 'Mila Mantanona', 'CA', '138', 'L', 'VPO1', 5, 9, 'Round of 32', false),
  
  -- Georgia Mcgee (0-1)
  ('Georgia Mcgee', 'Ema Durst', 'IL', '138', 'L', 'VSU', 0, 10, 'Round of 32', false),
  
  -- Amelia Pranka (0-1)
  ('Amelia Pranka', 'Belicia Manuel', 'MI', '148', 'L', 'VSU1', 2, 12, 'Round of 64', false),
  
  -- Laila Tellez (0-1)
  ('Laila Tellez', 'Charlotte Sebaaly', 'VA', '148', 'L', 'VFA', 2, 9, 'Round of 64', false),
  
  -- Madelyn Korvink (0-1)
  ('Madelyn Korvink', 'Violette Lasure', 'PA', '148', 'L', 'VFA', 0, 6, 'Round of 32', false),
  
  -- Emma Yopp (0-1)
  ('Emma Yopp', 'Matilda Hruby', 'CO', '160', 'L', 'VFA', 0, 2, 'Round of 32', false),
  
  -- Kelly Mccarthy (0-1)
  ('Kelly Mccarthy', 'Olivia Georges', 'NJ', '160', 'L', 'VFA', 0, 4, 'Round of 32', false),
  
  -- Kaylah Evans (0-1)
  ('Kaylah Evans', 'Ella Poalillo', 'NJ', '160', 'L', 'VFA', 0, 8, 'Round of 16', false);

-- Removed match_time and state columns from win_alerts insert
-- Delete existing women's win alerts
DELETE FROM win_alerts
WHERE weight_class IN ('95', '100', '106', '112', '118', '124', '132', '138', '148', '160', '200');

-- Create win alerts for all women's wins
INSERT INTO win_alerts (wrestler_name, opponent_name, weight_class, win_type, score)
SELECT 
  nc_wrestler_name,
  opponent_name,
  weight_class,
  win_type,
  CONCAT(nc_score, '-', opponent_score)
FROM live_matches
WHERE result = 'W'
AND weight_class IN ('95', '100', '106', '112', '118', '124', '132', '138', '148', '160', '200');

-- Recalculate all women's records
UPDATE nc_roster r
SET 
  wins = (
    SELECT COUNT(*) 
    FROM live_matches m 
    WHERE m.nc_wrestler_name = r.name 
    AND m.weight_class = r.weight_class
    AND m.result = 'W'
  ),
  losses = (
    SELECT COUNT(*) 
    FROM live_matches m 
    WHERE m.nc_wrestler_name = r.name 
    AND m.weight_class = r.weight_class
    AND m.result = 'L'
  ),
  bracket_status = CASE
    WHEN (
      SELECT COUNT(*) 
      FROM live_matches m 
      WHERE m.nc_wrestler_name = r.name 
      AND m.weight_class = r.weight_class
      AND m.result = 'L'
    ) >= 2 THEN 'eliminated'
    ELSE 'active'
  END
WHERE r.gender = 'Female'
AND r.weight_class IN ('95', '100', '106', '112', '118', '124', '132', '138', '148', '160', '200');

-- Show final results
SELECT 
  name,
  weight_class,
  wins,
  losses,
  bracket_status
FROM nc_roster
WHERE gender = 'Female'
ORDER BY weight_class, name;

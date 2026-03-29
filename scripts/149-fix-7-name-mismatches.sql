-- Fix 7 name mismatches in women's roster
-- Faith Tellez → Laila Tellez
-- Michaila Pranka → Amelia Pranka
-- Kaylah McCarthy → Kelly McCarthy
-- Casey Yopp → Emma Yopp
-- Savada Dixon → Casey Dixon
-- Kitchen Kitchen → Savada Kitchen
-- Aydelynn McGee → Aydelynn Collins

BEGIN;

-- 1. Faith Tellez → Laila Tellez (148 lbs, Havelock)
UPDATE nc_roster 
SET name = 'Laila Tellez'
WHERE name = 'Faith Tellez' AND weight_class = '148' AND gender = 'Female';

UPDATE live_matches 
SET nc_wrestler_name = 'Laila Tellez'
WHERE nc_wrestler_name = 'Faith Tellez' AND weight_class = '148';

UPDATE win_alerts 
SET wrestler_name = 'Laila Tellez'
WHERE wrestler_name = 'Faith Tellez' AND weight_class = '148';

-- 2. Michaila Pranka → Amelia Pranka (148 lbs, Fayetteville)
UPDATE nc_roster 
SET name = 'Amelia Pranka'
WHERE name = 'Michaila Pranka' AND weight_class = '148' AND gender = 'Female';

UPDATE live_matches 
SET nc_wrestler_name = 'Amelia Pranka'
WHERE nc_wrestler_name = 'Michaila Pranka' AND weight_class = '148';

UPDATE win_alerts 
SET wrestler_name = 'Amelia Pranka'
WHERE wrestler_name = 'Michaila Pranka' AND weight_class = '148';

-- 3. Kaylah McCarthy → Kelly McCarthy (160 lbs, Hubert)
UPDATE nc_roster 
SET name = 'Kelly McCarthy'
WHERE name = 'Kaylah McCarthy' AND weight_class = '160' AND gender = 'Female';

UPDATE live_matches 
SET nc_wrestler_name = 'Kelly McCarthy'
WHERE nc_wrestler_name = 'Kaylah McCarthy' AND weight_class = '160';

UPDATE win_alerts 
SET wrestler_name = 'Kelly McCarthy'
WHERE wrestler_name = 'Kaylah McCarthy' AND weight_class = '160';

-- 4. Casey Yopp → Emma Yopp (160 lbs, Bolivia)
UPDATE nc_roster 
SET name = 'Emma Yopp'
WHERE name = 'Casey Yopp' AND weight_class = '160' AND gender = 'Female';

UPDATE live_matches 
SET nc_wrestler_name = 'Emma Yopp'
WHERE nc_wrestler_name = 'Casey Yopp' AND weight_class = '160';

UPDATE win_alerts 
SET wrestler_name = 'Emma Yopp'
WHERE wrestler_name = 'Casey Yopp' AND weight_class = '160';

-- 5. Savada Dixon → Casey Dixon (160 lbs, Newport)
UPDATE nc_roster 
SET name = 'Casey Dixon'
WHERE name = 'Savada Dixon' AND weight_class = '160' AND gender = 'Female';

UPDATE live_matches 
SET nc_wrestler_name = 'Casey Dixon'
WHERE nc_wrestler_name = 'Savada Dixon' AND weight_class = '160';

UPDATE win_alerts 
SET wrestler_name = 'Casey Dixon'
WHERE wrestler_name = 'Savada Dixon' AND weight_class = '160';

-- 6. Kitchen Kitchen → Savada Kitchen (200 lbs, Rosman)
UPDATE nc_roster 
SET name = 'Savada Kitchen'
WHERE name = 'Kitchen Kitchen' AND weight_class = '200' AND gender = 'Female';

UPDATE live_matches 
SET nc_wrestler_name = 'Savada Kitchen'
WHERE nc_wrestler_name = 'Kitchen Kitchen' AND weight_class = '200';

UPDATE win_alerts 
SET wrestler_name = 'Savada Kitchen'
WHERE wrestler_name = 'Kitchen Kitchen' AND weight_class = '200';

-- 7. Aydelynn McGee → Aydelynn Collins (138 lbs, Hubert)
UPDATE nc_roster 
SET name = 'Aydelynn Collins'
WHERE name = 'Aydelynn McGee' AND weight_class = '138' AND gender = 'Female';

UPDATE live_matches 
SET nc_wrestler_name = 'Aydelynn Collins'
WHERE nc_wrestler_name = 'Aydelynn McGee' AND weight_class = '138';

UPDATE win_alerts 
SET wrestler_name = 'Aydelynn Collins'
WHERE wrestler_name = 'Aydelynn McGee' AND weight_class = '138';

-- Verify all 7 name changes
SELECT 
  name,
  weight_class,
  wins,
  losses,
  bracket_status
FROM nc_roster
WHERE name IN (
  'Laila Tellez',
  'Amelia Pranka',
  'Kelly McCarthy',
  'Emma Yopp',
  'Casey Dixon',
  'Savada Kitchen',
  'Aydelynn Collins'
)
AND gender = 'Female'
ORDER BY weight_class, name;

COMMIT;

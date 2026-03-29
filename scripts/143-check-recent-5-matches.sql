-- Check if these 5 matches exist in the database
-- 1. Emma Yopp (160) vs Matilda Hruby
-- 2. Casey Dixon (160) vs Esperanza Calvillo  
-- 3. Isabella Hernandez (132) vs Kamilliah Rice
-- 4. Amelia Pranka (148) vs Belicia Manuel
-- 5. Riley Paden (148) vs Givyn Dyer

-- First check roster for these wrestlers
SELECT 
  name,
  weight_class,
  wins,
  losses,
  bracket_status,
  gender
FROM nc_roster
WHERE gender = 'Female'
  AND (
    name ILIKE '%Yopp%' OR
    name ILIKE '%Dixon%' OR
    name ILIKE '%Hernandez%' OR
    name ILIKE '%Pranka%' OR
    name ILIKE '%Paden%'
  )
ORDER BY name;

-- Check for matches
SELECT 
  nc_wrestler_name,
  weight_class,
  result,
  opponent_name,
  nc_score,
  opponent_score,
  win_type,
  created_at
FROM live_matches
WHERE nc_wrestler_name IN (
  'Emma Yopp', 'Casey Yopp',
  'Casey Dixon', 'Savada Dixon',
  'Isabella Hernandez',
  'Amelia Pranka', 'Michalis Pranka',
  'Riley Paden', 'Laila Paden'
)
ORDER BY nc_wrestler_name, created_at DESC;

-- Remove 8 wrestlers from the roster and all their associated data

-- Delete win alerts for these wrestlers
DELETE FROM win_alerts 
WHERE wrestler_name IN (
  'LilyAnn Hayes',
  'Charlotte VanPelt',
  'Mia Walker',
  'Georgia Rush',
  'Riley Williams',
  'Amelia Bane',
  'Kelly Johnson',
  'Emma Evans'
);

-- Delete matches for these wrestlers
DELETE FROM live_matches 
WHERE nc_wrestler_name IN (
  'LilyAnn Hayes',
  'Charlotte VanPelt',
  'Mia Walker',
  'Georgia Rush',
  'Riley Williams',
  'Amelia Bane',
  'Kelly Johnson',
  'Emma Evans'
);

-- Delete the wrestlers from roster
DELETE FROM nc_roster 
WHERE name IN (
  'LilyAnn Hayes',
  'Charlotte VanPelt',
  'Mia Walker',
  'Georgia Rush',
  'Riley Williams',
  'Amelia Bane',
  'Kelly Johnson',
  'Emma Evans'
);

-- Show confirmation
SELECT 'Removed 8 wrestlers and their associated data' as status;

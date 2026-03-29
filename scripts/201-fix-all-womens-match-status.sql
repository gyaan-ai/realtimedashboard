-- Ensure ALL women's matches have status = 'completed' so they show in the UI

-- First, check current status of women's matches
SELECT 
  nc_wrestler_name,
  weight_class,
  opponent_name,
  result,
  status,
  round
FROM live_matches
WHERE weight_class IN ('100', '105', '110', '115', '118', '120', '124', '130', '132', '135', '138', '143', '148', '155', '170', '191', '235')
ORDER BY nc_wrestler_name, created_at;

-- Update ALL women's matches to have status = 'completed'
UPDATE live_matches
SET status = 'completed'
WHERE weight_class IN ('100', '105', '110', '115', '118', '120', '124', '130', '132', '135', '138', '143', '148', '155', '170', '191', '235')
  AND (status IS NULL OR status != 'completed');

-- Verify the update
SELECT 
  COUNT(*) as total_womens_matches,
  COUNT(CASE WHEN status = 'completed' THEN 1 END) as completed_matches,
  COUNT(CASE WHEN status IS NULL THEN 1 END) as null_status_matches
FROM live_matches
WHERE weight_class IN ('100', '105', '110', '115', '118', '120', '124', '130', '132', '135', '138', '143', '148', '155', '170', '191', '235');

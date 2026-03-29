-- Check current status of women's matches
SELECT 
  COUNT(*) as total_womens_matches,
  COUNT(CASE WHEN status = 'completed' THEN 1 END) as completed_matches,
  COUNT(CASE WHEN status IS NULL THEN 1 END) as null_status_matches,
  COUNT(CASE WHEN status NOT IN ('completed') AND status IS NOT NULL THEN 1 END) as other_status_matches
FROM live_matches
WHERE weight_class IN ('95', '100', '106', '112', '118', '124', '132', '138', '148', '160', '200');

-- Update all women's matches to have status = 'completed'
UPDATE live_matches
SET status = 'completed'
WHERE weight_class IN ('95', '100', '106', '112', '118', '124', '132', '138', '148', '160', '200')
  AND (status IS NULL OR status != 'completed');

-- Verify the fix
SELECT 
  COUNT(*) as total_womens_matches,
  COUNT(CASE WHEN status = 'completed' THEN 1 END) as completed_matches
FROM live_matches
WHERE weight_class IN ('95', '100', '106', '112', '118', '124', '132', '138', '148', '160', '200');

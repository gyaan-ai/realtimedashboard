-- Set all women's matches to 'completed' status so they show in the ticker
-- Women's weight classes: 95, 100, 106, 112, 118, 124, 132, 138, 148, 160, 200

UPDATE live_matches
SET status = 'completed'
WHERE weight_class IN ('95', '100', '106', '112', '118', '124', '132', '138', '148', '160', '200')
  AND (status IS NULL OR status != 'completed');

-- Verify the update
SELECT 
  COUNT(*) as total_womens_matches,
  COUNT(CASE WHEN status = 'completed' THEN 1 END) as completed_matches,
  COUNT(CASE WHEN status = 'live' THEN 1 END) as live_matches,
  COUNT(CASE WHEN status IS NULL THEN 1 END) as null_status
FROM live_matches
WHERE weight_class IN ('95', '100', '106', '112', '118', '124', '132', '138', '148', '160', '200');

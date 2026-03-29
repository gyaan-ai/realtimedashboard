SELECT 
  COUNT(*) as total_matches,
  COUNT(CASE WHEN weight_class IN ('95', '100', '106', '112', '118', '124', '132', '138', '148', '160', '200') THEN 1 END) as womens_weight_matches,
  COUNT(CASE WHEN nc_wrestler_name IN (
    SELECT name FROM nc_roster WHERE gender = 'Female'
  ) THEN 1 END) as matches_with_female_wrestlers
FROM live_matches;

-- Show sample women's matches if any exist
SELECT nc_wrestler_name, opponent_name, weight_class, result, nc_score, opponent_score
FROM live_matches
WHERE weight_class IN ('95', '100', '106', '112', '118', '124', '132', '138', '148', '160', '200')
LIMIT 10;

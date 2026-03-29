-- Find all women's wins and create missing win alerts

-- First, show all women's wins
SELECT 
  lm.nc_wrestler_name,
  lm.weight_class,
  lm.opponent_name,
  lm.opponent_state,
  lm.nc_score,
  lm.opponent_score,
  lm.win_type,
  lm.created_at,
  CASE WHEN wa.id IS NOT NULL THEN 'Has Alert' ELSE 'Missing Alert' END as alert_status
FROM live_matches lm
JOIN nc_roster nr ON nr.name = lm.nc_wrestler_name
LEFT JOIN win_alerts wa ON wa.wrestler_name = lm.nc_wrestler_name 
  AND wa.opponent_name = lm.opponent_name
WHERE nr.gender = 'Female'
  AND lm.result = 'win'
ORDER BY lm.created_at DESC;

-- Create win alerts for all women's wins that don't have them
INSERT INTO win_alerts (
  wrestler_name,
  weight_class,
  opponent_name,
  opponent_seed,
  win_type,
  score,
  created_at
)
SELECT 
  lm.nc_wrestler_name,
  lm.weight_class,
  lm.opponent_name,
  lm.opponent_seed,
  lm.win_type,
  CONCAT(lm.nc_score::text, '-', lm.opponent_score::text) as score,
  lm.created_at
FROM live_matches lm
JOIN nc_roster nr ON nr.name = lm.nc_wrestler_name
WHERE nr.gender = 'Female'
  AND lm.result = 'win'
  AND NOT EXISTS (
    SELECT 1 FROM win_alerts wa 
    WHERE wa.wrestler_name = lm.nc_wrestler_name 
    AND wa.opponent_name = lm.opponent_name
  );

-- Show final count of win alerts for women
SELECT 
  COUNT(*) as total_womens_win_alerts
FROM win_alerts wa
JOIN nc_roster nr ON nr.name = wa.wrestler_name
WHERE nr.gender = 'Female';

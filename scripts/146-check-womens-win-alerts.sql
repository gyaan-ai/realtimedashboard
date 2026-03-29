-- Check all women's wins and their corresponding win alerts

-- First, find all wins for women wrestlers
SELECT 
  lm.nc_wrestler_name,
  lm.weight_class,
  lm.opponent_name,
  lm.nc_score,
  lm.opponent_score,
  lm.win_type,
  lm.created_at as match_created,
  wa.id as alert_id,
  wa.created_at as alert_created
FROM live_matches lm
JOIN nc_roster nr ON nr.name = lm.nc_wrestler_name
LEFT JOIN win_alerts wa ON wa.wrestler_name = lm.nc_wrestler_name 
  AND wa.opponent_name = lm.opponent_name
WHERE nr.gender = 'Female'
  AND lm.result = 'win'
ORDER BY lm.created_at DESC;

-- Count total women's wins vs win alerts
SELECT 
  COUNT(DISTINCT lm.id) as total_womens_wins,
  COUNT(DISTINCT wa.id) as total_win_alerts
FROM live_matches lm
JOIN nc_roster nr ON nr.name = lm.nc_wrestler_name
LEFT JOIN win_alerts wa ON wa.wrestler_name = lm.nc_wrestler_name
WHERE nr.gender = 'Female'
  AND lm.result = 'win';

-- Create win alerts for ALL existing wins that don't have alerts yet
-- This includes both seeded and non-seeded wins

INSERT INTO win_alerts (wrestler_name, weight_class, opponent_name, opponent_seed, win_type, score, is_seeded_win)
SELECT DISTINCT
  lm.nc_wrestler_name,
  lm.weight_class,
  lm.opponent_name,
  lm.opponent_seed,
  lm.win_type,
  COALESCE(lm.nc_score::text || '-' || lm.opponent_score::text, 'N/A') as score,
  CASE WHEN lm.opponent_seed IS NOT NULL AND lm.opponent_seed > 0 THEN true ELSE false END as is_seeded_win
FROM live_matches lm
WHERE lm.result = 'win'
  AND NOT EXISTS (
    SELECT 1 FROM win_alerts wa
    WHERE wa.wrestler_name = lm.nc_wrestler_name
      AND wa.opponent_name = lm.opponent_name
      AND wa.weight_class = lm.weight_class
  );

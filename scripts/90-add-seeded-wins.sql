-- Update Cael Dunn's win to mark opponent as #3 seed
UPDATE live_matches
SET 
  opponent_seed = 3,
  is_notable = true
WHERE nc_wrestler_name = 'Cael Dunn'
  AND result = 'win'
RETURNING nc_wrestler_name, opponent_name, opponent_seed, weight_class, win_type, nc_score, opponent_score;

-- Update Aaron Ellison's win to mark opponent as #25 seed
UPDATE live_matches
SET 
  opponent_seed = 25,
  is_notable = true
WHERE nc_wrestler_name = 'Aaron Ellison'
  AND result = 'win'
RETURNING nc_wrestler_name, opponent_name, opponent_seed, weight_class, win_type, nc_score, opponent_score;

-- Show all notable wins
SELECT 
  nc_wrestler_name,
  opponent_name,
  opponent_seed,
  weight_class,
  win_type,
  nc_score,
  opponent_score
FROM live_matches
WHERE opponent_seed IS NOT NULL
  AND result = 'win'
ORDER BY opponent_seed ASC;

-- Update win_alerts for these big wins
INSERT INTO win_alerts (wrestler_name, opponent_name, weight_class, win_type, score, opponent_seed, is_seeded_win)
SELECT 
  nc_wrestler_name,
  opponent_name,
  weight_class,
  win_type,
  CONCAT(nc_score::text, '-', opponent_score::text) as score,
  opponent_seed,
  true
FROM live_matches
WHERE nc_wrestler_name IN ('Cael Dunn', 'Aaron Ellison')
  AND opponent_seed IS NOT NULL
  AND result = 'win'
ON CONFLICT DO NOTHING;

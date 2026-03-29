-- Mark seeded opponent wins as notable and create win alerts

-- Update the 2 seeded wins to be marked as notable
UPDATE live_matches
SET is_notable = true
WHERE (nc_wrestler_name = 'Aaron Ellison' AND opponent_name = 'Kavi Garvey' AND opponent_seed = 25)
   OR (nc_wrestler_name = 'Cael Dunn' AND opponent_name = 'Xavier Bitner' AND opponent_seed = 3);

-- Create win alerts for these notable wins
INSERT INTO win_alerts (nc_wrestler_name, opponent_name, opponent_seed, weight_class, win_type, score, is_big_win)
VALUES 
  ('Aaron Ellison', 'Kavi Garvey', 25, '144', 'DEC', '10-4', true),
  ('Cael Dunn', 'Xavier Bitner', 3, '215', 'F', 'Fall', true)
ON CONFLICT (nc_wrestler_name, opponent_name, weight_class) 
DO UPDATE SET 
  opponent_seed = EXCLUDED.opponent_seed,
  is_big_win = EXCLUDED.is_big_win;

-- Show all seeded wins
SELECT 
  nc_wrestler_name,
  opponent_name,
  opponent_seed,
  weight_class,
  win_type,
  is_notable
FROM live_matches
WHERE opponent_seed IS NOT NULL AND opponent_seed > 0 AND result = 'win'
ORDER BY opponent_seed ASC;

-- Show total notable wins count
SELECT COUNT(*) as notable_wins_count
FROM live_matches
WHERE is_notable = true AND result = 'win';

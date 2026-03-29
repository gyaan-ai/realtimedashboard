-- Import seeded opponent wins for Cael Dunn and Aaron Ellison
-- This will add/update matches with proper opponent_seed values and create win alerts

-- Insert Cael Dunn's wins against seeded opponents
INSERT INTO live_matches (
  nc_wrestler_name,
  opponent_name,
  opponent_seed,
  weight_class,
  result,
  win_type,
  nc_score,
  opponent_score,
  is_notable
) VALUES
  ('Cael Dunn', 'Xavier Bitner', 3, '215', 'win', 'F', 0, 0, true),
  ('Cael Dunn', 'Ronan An', 3, '215', 'win', 'DEC', 2, 1, true)
ON CONFLICT (nc_wrestler_name, opponent_name, weight_class) 
DO UPDATE SET
  opponent_seed = EXCLUDED.opponent_seed,
  is_notable = EXCLUDED.is_notable;

-- Insert Aaron Ellison's wins against seeded opponents
INSERT INTO live_matches (
  nc_wrestler_name,
  opponent_name,
  opponent_seed,
  weight_class,
  result,
  win_type,
  nc_score,
  opponent_score,
  is_notable
) VALUES
  ('Aaron Ellison', 'Kavi Garvey', 25, '144', 'win', 'DEC', 10, 4, true),
  ('Aaron Ellison', 'Jayden Stone', 25, '144', 'win', 'F', 0, 0, true)
ON CONFLICT (nc_wrestler_name, opponent_name, weight_class) 
DO UPDATE SET
  opponent_seed = EXCLUDED.opponent_seed,
  is_notable = EXCLUDED.is_notable;

-- Create win alerts for these notable wins
INSERT INTO win_alerts (
  nc_wrestler_name,
  opponent_name,
  opponent_seed,
  weight_class,
  win_type,
  nc_score,
  opponent_score,
  is_notable
)
SELECT 
  nc_wrestler_name,
  opponent_name,
  opponent_seed,
  weight_class,
  win_type,
  nc_score,
  opponent_score,
  is_notable
FROM live_matches
WHERE nc_wrestler_name IN ('Cael Dunn', 'Aaron Ellison')
  AND opponent_seed IS NOT NULL
  AND result = 'win'
ON CONFLICT (nc_wrestler_name, opponent_name, weight_class) 
DO UPDATE SET
  opponent_seed = EXCLUDED.opponent_seed,
  is_notable = EXCLUDED.is_notable;

-- Show the imported seeded wins
SELECT 
  nc_wrestler_name,
  opponent_name,
  opponent_seed,
  weight_class,
  win_type,
  nc_score,
  opponent_score
FROM live_matches
WHERE nc_wrestler_name IN ('Cael Dunn', 'Aaron Ellison')
  AND opponent_seed IS NOT NULL
ORDER BY opponent_seed ASC;

-- Show total notable wins count
SELECT COUNT(*) as total_notable_wins
FROM live_matches
WHERE opponent_seed IS NOT NULL
  AND result = 'win';

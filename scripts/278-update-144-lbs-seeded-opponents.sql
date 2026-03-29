-- Update 144 lbs matches with seeded opponent information
-- Based on Super 32 seed list for 144 lbs weight class
-- Note: Eli Horton (NC) is the #34 seed at 144 lbs

-- Update Aaron Ellison's WIN over #25 K. Garvey (CA) - BIG WIN!
UPDATE live_matches
SET opponent_seed = 25
WHERE nc_wrestler_name = 'Aaron Ellison'
  AND opponent_name = 'Kavi Garvey'
  AND weight_class = '144';

-- Update Aaron Ellison's loss to #30 O. McMullen (PA)
UPDATE live_matches
SET opponent_seed = 30
WHERE nc_wrestler_name = 'Aaron Ellison'
  AND opponent_name LIKE '%Mcmullen'
  AND weight_class = '144';

-- Update Nicholas Arado's loss to #21 D. Hooiman (NV)
UPDATE live_matches
SET opponent_seed = 21
WHERE nc_wrestler_name = 'Nicholas Arado'
  AND opponent_name = 'Drake Hooiman'
  AND weight_class = '144';

-- Update Tyton Kostoff's loss to #13 H. Stevens (WI)
UPDATE live_matches
SET opponent_seed = 13
WHERE nc_wrestler_name = 'Tyton Kostoff'
  AND opponent_name = 'Hunter Stevens'
  AND weight_class = '144';

-- Update Jake Amiott's loss to #6 I. Arias (CA)
UPDATE live_matches
SET opponent_seed = 6
WHERE nc_wrestler_name = 'Jake Amiott'
  AND opponent_name = 'Ivan Arias'
  AND weight_class = '144';

-- Update Eli Horton's loss to #9 T. Verrette (OK)
UPDATE live_matches
SET opponent_seed = 9
WHERE nc_wrestler_name = 'Eli Horton'
  AND opponent_name = 'Thomas Verrette'
  AND weight_class = '144';

-- Add Aaron Ellison's big win over #25 K. Garvey to win_alerts
INSERT INTO win_alerts (
  wrestler_name,
  weight_class,
  opponent_name,
  opponent_seed,
  win_type,
  score,
  is_seeded_win
)
SELECT 
  'Aaron Ellison',
  '144',
  'Kavi Garvey (CA)',
  25,
  'DEC',
  '10-4',
  true
WHERE NOT EXISTS (
  SELECT 1 FROM win_alerts 
  WHERE wrestler_name = 'Aaron Ellison' 
    AND opponent_name = 'Kavi Garvey (CA)'
    AND weight_class = '144'
);

-- Verify the updates
SELECT 
  nc_wrestler_name,
  opponent_name,
  opponent_state,
  opponent_seed,
  result,
  win_type
FROM live_matches
WHERE weight_class = '144'
  AND opponent_seed IS NOT NULL
ORDER BY nc_wrestler_name, opponent_seed;

-- Show the big win alert
SELECT * FROM win_alerts 
WHERE wrestler_name = 'Aaron Ellison' 
  AND weight_class = '144'
ORDER BY created_at DESC;

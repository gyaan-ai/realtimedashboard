-- Update 200 lbs women's seeded opponent matches
-- Based on smaller bracket (Round of 16) for 200 lbs weight class

-- Seeds identified from bracket:
-- #1 M. Cienega (WA)
-- #2 R. Adolphe (IN)
-- #3 C. Hattala (PA)
-- #4 H. Spears (MI)
-- #5 C. Anderson (ND)
-- #6 E. Tellez (PA)

-- Update Savada Kitchen's loss to #2 R. Adolphe (IN)
UPDATE matches
SET opponent_seed = 2
WHERE nc_wrestler_name = 'Savada Kitchen'
  AND opponent_name = 'Racheal Adolphe'
  AND opponent_state = 'IN'
  AND weight_class = '200'
  AND gender = 'F'
  AND result = 'L';

-- Update Savada Kitchen's win over #1 M. Cienega (WA) with seed badge only
-- Note: This was a VIN (Victory by Injury) so it's not counted as a legitimate big win
UPDATE matches
SET opponent_seed = 1
WHERE nc_wrestler_name = 'Savada Kitchen'
  AND opponent_name = 'Mia Cienega'
  AND opponent_state = 'WA'
  AND weight_class = '200'
  AND gender = 'F'
  AND result = 'W';

-- Verify the updates
SELECT 
  nc_wrestler_name,
  opponent_name,
  opponent_state,
  opponent_seed,
  result,
  win_type
FROM matches
WHERE weight_class = '200'
  AND gender = 'F'
  AND opponent_seed IS NOT NULL
ORDER BY opponent_seed;

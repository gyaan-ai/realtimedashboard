-- Sophomore 195 lbs — tournament seeds 1–12 (NHSCA 2025/26)
-- No NC wrestlers on this seed list → nhsca_roster.seed updates not needed.
-- Run in Supabase SQL editor after matches are loaded.

-- #1 Budder Manley (OH)
UPDATE nhsca_matches
SET opponent_seed = 1, updated_at = NOW()
WHERE classification = 'Sophomore'
  AND weight_class = '195'
  AND opponent_state = 'OH'
  AND opponent_name ILIKE '%Manley%';

-- #2 Carter Lester (OH)
UPDATE nhsca_matches
SET opponent_seed = 2, updated_at = NOW()
WHERE classification = 'Sophomore'
  AND weight_class = '195'
  AND opponent_state = 'OH'
  AND opponent_name ILIKE '%Lester%';

-- #3 Akeem Mitchell (NM)
UPDATE nhsca_matches
SET opponent_seed = 3, updated_at = NOW()
WHERE classification = 'Sophomore'
  AND weight_class = '195'
  AND opponent_state = 'NM'
  AND opponent_name ILIKE '%Mitchell%';

-- #4 Luca Turano (NY)
UPDATE nhsca_matches
SET opponent_seed = 4, updated_at = NOW()
WHERE classification = 'Sophomore'
  AND weight_class = '195'
  AND opponent_state = 'NY'
  AND opponent_name ILIKE '%Turano%';

-- #5 Rock Shurette (TN)
UPDATE nhsca_matches
SET opponent_seed = 5, updated_at = NOW()
WHERE classification = 'Sophomore'
  AND weight_class = '195'
  AND opponent_state = 'TN'
  AND opponent_name ILIKE '%Shurette%';

-- #6 Bryce Newham (MO)
UPDATE nhsca_matches
SET opponent_seed = 6, updated_at = NOW()
WHERE classification = 'Sophomore'
  AND weight_class = '195'
  AND opponent_state = 'MO'
  AND opponent_name ILIKE '%Newham%';

-- #7 Dominic Dorrman (NJ) — bracket may spell Dorman
UPDATE nhsca_matches
SET opponent_seed = 7, updated_at = NOW()
WHERE classification = 'Sophomore'
  AND weight_class = '195'
  AND opponent_state = 'NJ'
  AND (opponent_name ILIKE '%Dorrman%' OR opponent_name ILIKE '%Dorman%');

-- #8 Lukas Probizanski (WA)
UPDATE nhsca_matches
SET opponent_seed = 8, updated_at = NOW()
WHERE classification = 'Sophomore'
  AND weight_class = '195'
  AND opponent_state = 'WA'
  AND opponent_name ILIKE '%Probizanski%';

-- #9 Daniel Jackson (IL)
UPDATE nhsca_matches
SET opponent_seed = 9, updated_at = NOW()
WHERE classification = 'Sophomore'
  AND weight_class = '195'
  AND opponent_state = 'IL'
  AND opponent_name ILIKE '%Jackson%';

-- #10 Frank DiMarzio (NJ)
UPDATE nhsca_matches
SET opponent_seed = 10, updated_at = NOW()
WHERE classification = 'Sophomore'
  AND weight_class = '195'
  AND opponent_state = 'NJ'
  AND opponent_name ILIKE '%Dimarzio%';

-- #11 Caleb Kazarian (HI)
UPDATE nhsca_matches
SET opponent_seed = 11, updated_at = NOW()
WHERE classification = 'Sophomore'
  AND weight_class = '195'
  AND opponent_state = 'HI'
  AND opponent_name ILIKE '%Kazarian%';

-- #12 Peter Wilson (TN)
UPDATE nhsca_matches
SET opponent_seed = 12, updated_at = NOW()
WHERE classification = 'Sophomore'
  AND weight_class = '195'
  AND opponent_state = 'TN'
  AND opponent_name ILIKE '%Wilson%';

-- Verify (optional)
-- SELECT nc_wrestler_name, opponent_name, opponent_state, opponent_seed, result, round
-- FROM nhsca_matches
-- WHERE classification = 'Sophomore' AND weight_class = '195' AND opponent_seed IS NOT NULL
-- ORDER BY opponent_seed, nc_wrestler_name;

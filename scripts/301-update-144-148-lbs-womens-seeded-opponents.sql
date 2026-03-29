-- Update 144/148 lbs women's seeded opponent matches
-- Note: Database has inconsistency - some matches at '144', some at '148'
-- This script handles both weight classes

-- Faith Bane is NC #9 seed at 144 lbs
-- Update all seeded opponent matches for 144/148 lbs women

-- Madelyn Korvink lost to #1 V. Lasure (PA)
UPDATE live_matches
SET opponent_seed = 1
WHERE nc_wrestler_name = 'Madelyn Korvink'
AND opponent_name = 'Violette Lasure'
AND weight_class IN ('144', '148')
AND opponent_state = 'PA';

-- Faith Bane beat #5 G. Brus (IA) - already in win_alerts
UPDATE live_matches
SET opponent_seed = 5
WHERE nc_wrestler_name = 'Faith Bane'
AND opponent_name = 'Greta Brus'
AND weight_class IN ('144', '148')
AND opponent_state = 'IA';

-- Tessa/Taylor Williams beat #6 A. Briggs (FL) - already in win_alerts
UPDATE live_matches
SET opponent_seed = 6
WHERE nc_wrestler_name IN ('Tessa Williams', 'Taylor Williams')
AND opponent_name IN ('A. Briggs', 'Audrey Briggs')
AND weight_class IN ('144', '148')
AND opponent_state = 'FL';

-- Faith Bane beat #7 L. Risler (WI) - already in win_alerts
UPDATE live_matches
SET opponent_seed = 7
WHERE nc_wrestler_name = 'Faith Bane'
AND opponent_name IN ('Layla Risler', 'L. Risler')
AND weight_class IN ('144', '148')
AND opponent_state = 'WI';

-- Tessa/Taylor Williams beat #11 A. Rogotzke (MN) - already in win_alerts
UPDATE live_matches
SET opponent_seed = 11
WHERE nc_wrestler_name IN ('Tessa Williams', 'Taylor Williams')
AND opponent_name IN ('Audrey Rogotzke', 'A. Rogotzke')
AND weight_class IN ('144', '148')
AND opponent_state = 'MN';

-- A. Pranka beat #11 A. Rogotzke (MN) - already in win_alerts
UPDATE live_matches
SET opponent_seed = 11
WHERE nc_wrestler_name IN ('Amelia Pranka', 'A. Pranka')
AND opponent_name IN ('Audrey Rogotzke', 'A. Rogotzke')
AND weight_class IN ('144', '148')
AND opponent_state = 'MN';

-- Amelia Pranka lost to #12 B. Manuel (MI)
UPDATE live_matches
SET opponent_seed = 12
WHERE nc_wrestler_name IN ('Amelia Pranka', 'A. Pranka')
AND opponent_name IN ('Belicia Manuel', 'B. Manuel')
AND weight_class IN ('144', '148')
AND opponent_state = 'MI';

-- Faith Bane beat #13 D. Collins (WI) - already in win_alerts
UPDATE live_matches
SET opponent_seed = 13
WHERE nc_wrestler_name = 'Faith Bane'
AND opponent_name IN ('Dealya Collins', 'D. Collins')
AND weight_class IN ('144', '148')
AND opponent_state = 'WI';

-- Show all 144/148 lbs seeded opponent matches
SELECT 
  nc_wrestler_name,
  opponent_name,
  opponent_state,
  opponent_seed,
  result,
  win_type,
  weight_class
FROM live_matches
WHERE weight_class IN ('144', '148')
AND opponent_seed IS NOT NULL
AND nc_wrestler_name IN (
  SELECT name FROM nc_roster WHERE gender = 'Female' AND weight_class IN ('144', '148')
)
ORDER BY opponent_seed, nc_wrestler_name;

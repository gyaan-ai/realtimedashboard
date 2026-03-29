-- Update opponent_seed values for 215 lbs seeded opponents

-- Cael Dunn (NC #14 seed) matches
UPDATE live_matches
SET opponent_seed = 11
WHERE nc_wrestler_name = 'Cael Dunn'
  AND opponent_name = 'Carter Brown'
  AND weight_class = '215';

UPDATE live_matches
SET opponent_seed = 5
WHERE nc_wrestler_name = 'Cael Dunn'
  AND opponent_name = 'Daniel (mick) Moylan'
  AND weight_class = '215';

UPDATE live_matches
SET opponent_seed = 3
WHERE nc_wrestler_name = 'Cael Dunn'
  AND opponent_name = 'Ronan An'
  AND weight_class = '215';

-- Avery Rhymer matches
UPDATE live_matches
SET opponent_seed = 4
WHERE nc_wrestler_name = 'Avery Rhymer'
  AND opponent_name = 'Aiden Cooley'
  AND weight_class = '215';

-- Gavin Lopez matches
UPDATE live_matches
SET opponent_seed = 1
WHERE nc_wrestler_name = 'Gavin Lopez'
  AND opponent_name = 'Cooper Roscosky'
  AND weight_class = '215';

-- Keyshon Morrison matches
UPDATE live_matches
SET opponent_seed = 2
WHERE nc_wrestler_name = 'Keyshon Morrison'
  AND opponent_name = 'Kal-el Fluckiger'
  AND weight_class = '215';

UPDATE live_matches
SET opponent_seed = 5
WHERE nc_wrestler_name = 'Keyshon Morrison'
  AND opponent_name = 'Daniel (mick) Moylan'
  AND weight_class = '215';

-- Add Cael Dunn's big win over #3 Ronan An to win_alerts
INSERT INTO win_alerts (wrestler_name, weight_class, opponent_name, opponent_seed, win_type, score, is_seeded_win)
VALUES ('Cael Dunn', '215', 'R. An', 3, 'DEC', '2-1 UTB', true)
ON CONFLICT DO NOTHING;

-- Verify the updates
SELECT 
  nc_wrestler_name,
  opponent_name,
  opponent_state,
  opponent_seed,
  result,
  win_type
FROM live_matches
WHERE weight_class = '215'
  AND nc_wrestler_name IN ('Cael Dunn', 'Avery Rhymer', 'Gavin Lopez', 'Keyshon Morrison')
ORDER BY nc_wrestler_name, opponent_seed;

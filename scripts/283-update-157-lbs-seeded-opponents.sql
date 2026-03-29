-- Update 157 lbs seeded opponent matches

-- Lorenzo Alston (NC #4 seed) matches
UPDATE live_matches 
SET opponent_seed = 30
WHERE nc_wrestler_name = 'Lorenzo Alston' 
  AND opponent_name = 'Jake Hughes'
  AND weight_class = '157';

UPDATE live_matches 
SET opponent_seed = 13
WHERE nc_wrestler_name = 'Lorenzo Alston' 
  AND opponent_name = 'Liam Kelly'
  AND weight_class = '157';

UPDATE live_matches 
SET opponent_seed = 6
WHERE nc_wrestler_name = 'Lorenzo Alston' 
  AND opponent_name = 'Declan Koch'
  AND weight_class = '157';

-- Benjamin Zeren matches
UPDATE live_matches 
SET opponent_seed = 3
WHERE nc_wrestler_name = 'Benjamin Zeren' 
  AND opponent_name = 'Justus Heeg'
  AND weight_class = '157';

-- Tobin McNair matches (confirming correct seeds)
UPDATE live_matches 
SET opponent_seed = 11
WHERE nc_wrestler_name IN ('Tobin McNair', 'Tobin Mcnair')
  AND opponent_name = 'Bradley Williams'
  AND weight_class = '157';

UPDATE live_matches 
SET opponent_seed = 12
WHERE nc_wrestler_name IN ('Tobin McNair', 'Tobin Mcnair')
  AND opponent_name = 'Nolan Fellers'
  AND weight_class = '157';

-- Jake Mccord matches
UPDATE live_matches 
SET opponent_seed = 28
WHERE nc_wrestler_name = 'Jake Mccord' 
  AND opponent_name = 'James Whitbred'
  AND weight_class = '157';

-- Joshua Stonebraker matches
UPDATE live_matches 
SET opponent_seed = 17
WHERE nc_wrestler_name = 'Joshua Stonebraker' 
  AND opponent_name = 'Louden Dixon'
  AND weight_class = '157';

-- Travis Nobles matches
UPDATE live_matches 
SET opponent_seed = 23
WHERE nc_wrestler_name = 'Travis Nobles' 
  AND opponent_name = 'Chris Anguiano'
  AND weight_class = '157';

-- Add Lorenzo Alston's big win to win_alerts
INSERT INTO win_alerts (wrestler_name, weight_class, opponent_name, opponent_seed, win_type, score, is_seeded_win)
VALUES ('Lorenzo Alston', '157', 'D. Koch', 6, 'MD', '11-3', true)
ON CONFLICT DO NOTHING;

-- Verify updates
SELECT 
  nc_wrestler_name,
  opponent_name,
  opponent_state,
  opponent_seed,
  result,
  win_type
FROM live_matches
WHERE weight_class = '157'
  AND opponent_seed IS NOT NULL
ORDER BY nc_wrestler_name, opponent_seed;

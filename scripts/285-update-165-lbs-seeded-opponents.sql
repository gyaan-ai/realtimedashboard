-- Update 165 lbs seeded opponent matches

-- Thomas Gingerich lost to #13 Steel Meyers (TX)
UPDATE live_matches
SET opponent_seed = 13
WHERE nc_wrestler_name = 'Thomas Gingerich'
  AND opponent_name = 'Steel Meyers'
  AND weight_class = '165';

-- Dominic Blue lost to #5 Nadav Nafshi (FL)
UPDATE live_matches
SET opponent_seed = 5
WHERE nc_wrestler_name = 'Dominic Blue'
  AND opponent_name = 'Nadav Nafshi'
  AND weight_class = '165';

-- Verify updates
SELECT 
  nc_wrestler_name,
  opponent_name,
  opponent_state,
  opponent_seed,
  result,
  win_type
FROM live_matches
WHERE weight_class = '165'
  AND nc_wrestler_name IN ('Thomas Gingerich', 'Dominic Blue')
  AND opponent_seed IS NOT NULL
ORDER BY nc_wrestler_name, opponent_seed;

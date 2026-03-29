-- Fix Bentley Sly's match results - change wins from 'L' to 'W'

-- Update the 7 wins to show result = 'W'
UPDATE live_matches
SET result = 'W'
WHERE nc_wrestler_name = 'Bentley Sly'
  AND weight_class = '150'
  AND opponent_name IN (
    'Gregory Harkey',
    'Gunnar Gossett', 
    'Chance Ruble',
    'Brooklyn Pickett',
    'Dominic Wilson',
    'Colin Rutlin',
    'Brady Hand'
  );

-- Verify Joseph Joyce loss is set to 'L' (should already be correct)
UPDATE live_matches
SET result = 'L'
WHERE nc_wrestler_name = 'Bentley Sly'
  AND weight_class = '150'
  AND opponent_name = 'Joseph Joyce';

-- Show final results
SELECT 
  nc_wrestler_name,
  opponent_name,
  result,
  win_type,
  nc_score,
  opponent_score,
  round
FROM live_matches
WHERE nc_wrestler_name = 'Bentley Sly'
  AND weight_class = '150'
ORDER BY created_at;

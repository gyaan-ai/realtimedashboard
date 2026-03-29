-- Remove the BYE "loss" for Layla Abdenbi - BYEs should not count as losses
-- She should only have 1 loss (to Jacianna Beltran), not 2

-- Delete the BYE match
DELETE FROM live_matches
WHERE nc_wrestler_name = 'Layla Abdenbi'
  AND opponent_name = 'Winter West'
  AND win_type = 'BYE';

-- Recalculate Layla's record (should be 0-1, not 0-2)
UPDATE nc_roster
SET 
  wins = (
    SELECT COUNT(*) 
    FROM live_matches 
    WHERE nc_wrestler_name = 'Layla Abdenbi' 
      AND result = 'win'
  ),
  losses = (
    SELECT COUNT(*) 
    FROM live_matches 
    WHERE nc_wrestler_name = 'Layla Abdenbi' 
      AND result = 'loss'
  ),
  bracket_status = CASE
    WHEN (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_name = 'Layla Abdenbi' AND result = 'loss') >= 2 THEN 'eliminated'
    ELSE 'active'
  END
WHERE name = 'Layla Abdenbi';

-- Show updated record
SELECT name, weight_class, wins, losses, bracket_status
FROM nc_roster
WHERE name = 'Layla Abdenbi';

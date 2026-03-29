-- Fix Lyanna Crawford name to Iyanna Crawford

-- Update the name in nc_roster
UPDATE nc_roster
SET name = 'Iyanna Crawford',
    updated_at = NOW()
WHERE name = 'Lyanna Crawford';

-- Update any matches in live_matches
UPDATE live_matches
SET nc_wrestler_name = 'Iyanna Crawford'
WHERE nc_wrestler_name = 'Lyanna Crawford';

-- Update any win alerts
UPDATE win_alerts
SET wrestler_name = 'Iyanna Crawford'
WHERE wrestler_name = 'Lyanna Crawford';

-- Verify the update
SELECT 
  name,
  weight_class,
  wins,
  losses,
  bracket_status,
  gender
FROM nc_roster
WHERE name = 'Iyanna Crawford';

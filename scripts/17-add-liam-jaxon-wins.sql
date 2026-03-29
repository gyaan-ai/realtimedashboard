-- Add Liam Myles and Jaxon Thomas wins from Round of 256
-- Tournament: Super 32 2025

-- First, get the wrestler IDs
DO $$
DECLARE
  liam_id uuid;
  jaxon_id uuid;
BEGIN
  -- Get Liam Myles ID
  SELECT id INTO liam_id FROM nc_roster WHERE name ILIKE '%Liam%Myles%' LIMIT 1;
  
  -- Get Jaxon Thomas ID
  SELECT id INTO jaxon_id FROM nc_roster WHERE name ILIKE '%Jaxon%Thomas%' LIMIT 1;
  
  -- Insert Liam Myles win (106 lbs, Fall at 4:10)
  IF liam_id IS NOT NULL THEN
    INSERT INTO live_matches (
      nc_wrestler_id,
      nc_wrestler_name,
      weight_class,
      opponent_name,
      opponent_school,
      opponent_state,
      result,
      win_type,
      nc_score,
      opponent_score,
      round,
      status,
      is_notable,
      created_at,
      updated_at
    ) VALUES (
      liam_id,
      'Liam Myles',
      '106',
      'Stephano Calderon',
      'Bluffton',
      'SC',
      'win',
      'Fall',
      NULL,
      NULL,
      'Round of 256',
      'completed',
      false,
      NOW(),
      NOW()
    );
    
    -- Update Liam's record
    UPDATE nc_roster 
    SET wins = wins + 1,
        updated_at = NOW()
    WHERE id = liam_id;
  END IF;
  
  -- Insert Jaxon Thomas win (113 lbs, Decision 4-1)
  IF jaxon_id IS NOT NULL THEN
    INSERT INTO live_matches (
      nc_wrestler_id,
      nc_wrestler_name,
      weight_class,
      opponent_name,
      opponent_school,
      opponent_state,
      result,
      win_type,
      nc_score,
      opponent_score,
      round,
      status,
      is_notable,
      created_at,
      updated_at
    ) VALUES (
      jaxon_id,
      'Jaxon Thomas',
      '113',
      'Cooper Smith',
      'Wichita',
      'KS',
      'win',
      'Decision',
      4,
      1,
      'Round of 256',
      'completed',
      false,
      NOW(),
      NOW()
    );
    
    -- Update Jaxon's record
    UPDATE nc_roster 
    SET wins = wins + 1,
        updated_at = NOW()
    WHERE id = jaxon_id;
  END IF;
  
END $$;

-- Verify the matches were added
SELECT 
  nc_wrestler_name,
  weight_class,
  opponent_name,
  result,
  win_type,
  round
FROM live_matches
WHERE nc_wrestler_name IN ('Liam Myles', 'Jaxon Thomas')
ORDER BY weight_class;

-- Verify wrestler records updated
SELECT 
  name,
  weight_class,
  wins,
  losses
FROM nc_roster
WHERE name ILIKE '%Liam%Myles%' OR name ILIKE '%Jaxon%Thomas%'
ORDER BY weight_class;

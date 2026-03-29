-- Full Automation Review: Check ALL wins for seeded opponents and mark 2+ loss wrestlers as eliminated
-- Run this once to fix all existing data, then the automation in json-match-actions.ts handles new imports

-- Part 1: Find and mark seeded wins
DO $$
DECLARE
  match_record RECORD;
  seeded_opponent RECORD;
  opponent_last_name TEXT;
  matches_updated INT := 0;
  alerts_created INT := 0;
BEGIN
  RAISE NOTICE 'Starting seeded wins review...';
  
  -- Loop through all wins that don't have opponent_seed set
  FOR match_record IN 
    SELECT * FROM live_matches 
    WHERE result = 'win' 
    AND (opponent_seed IS NULL OR is_notable = false)
  LOOP
    -- Try to find opponent in seeded_wrestlers at same weight
    SELECT * INTO seeded_opponent
    FROM seeded_wrestlers
    WHERE weight_class = match_record.weight_class
    AND LOWER(full_name) = LOWER(match_record.opponent_name)
    LIMIT 1;
    
    -- If no exact match, try last name match
    IF NOT FOUND THEN
      opponent_last_name := SPLIT_PART(match_record.opponent_name, ' ', -1);
      
      SELECT * INTO seeded_opponent
      FROM seeded_wrestlers
      WHERE weight_class = match_record.weight_class
      AND LOWER(full_name) LIKE '%' || LOWER(opponent_last_name) || '%'
      LIMIT 1;
    END IF;
    
    -- If we found a seeded opponent, update the match
    IF FOUND THEN
      RAISE NOTICE 'Found seeded win: % beat #% % at % lbs', 
        match_record.nc_wrestler_name, 
        seeded_opponent.seed, 
        seeded_opponent.full_name,
        match_record.weight_class;
      
      -- Update match with seed info
      UPDATE live_matches
      SET opponent_seed = seeded_opponent.seed,
          is_notable = true
      WHERE id = match_record.id;
      
      matches_updated := matches_updated + 1;
      
      -- Create win alert if it doesn't exist
      IF NOT EXISTS (
        SELECT 1 FROM win_alerts 
        WHERE wrestler_name = match_record.nc_wrestler_name 
        AND opponent_name = match_record.opponent_name
      ) THEN
        INSERT INTO win_alerts (
          wrestler_name,
          weight_class,
          opponent_name,
          opponent_seed,
          win_type,
          score,
          created_at
        ) VALUES (
          match_record.nc_wrestler_name,
          match_record.weight_class,
          match_record.opponent_name,
          seeded_opponent.seed,
          match_record.win_type,
          CASE 
            WHEN match_record.nc_score IS NOT NULL AND match_record.opponent_score IS NOT NULL 
            THEN match_record.nc_score || '-' || match_record.opponent_score
            ELSE 'N/A'
          END,
          NOW()
        );
        
        alerts_created := alerts_created + 1;
      END IF;
    END IF;
  END LOOP;
  
  RAISE NOTICE 'Seeded wins review complete: % matches updated, % alerts created', matches_updated, alerts_created;
END $$;

-- Part 2: Mark all wrestlers with 2+ losses as eliminated
UPDATE nc_roster
SET bracket_status = 'eliminated'
WHERE losses >= 2
AND bracket_status = 'active';

-- Show summary
SELECT 
  'Seeded Wins Found' as metric,
  COUNT(*) as count
FROM live_matches
WHERE is_notable = true
UNION ALL
SELECT 
  'Wrestlers Eliminated (2+ losses)' as metric,
  COUNT(*) as count
FROM nc_roster
WHERE bracket_status = 'eliminated' AND losses >= 2
UNION ALL
SELECT 
  'Active Wrestlers' as metric,
  COUNT(*) as count
FROM nc_roster
WHERE bracket_status = 'active';

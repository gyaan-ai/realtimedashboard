DO $$
DECLARE
    jesse_id UUID;
BEGIN
    -- Get Jesse Farnsworth's ID
    SELECT id INTO jesse_id FROM nc_roster WHERE name ILIKE '%Jesse%Farnsworth%';
    
    -- Removed match_time column as it doesn't exist in live_matches table
    -- Add the missing loss to Cameron Massey
    INSERT INTO live_matches (
        nc_wrestler_id,
        nc_wrestler_name,
        opponent_name,
        opponent_state,
        result,
        win_type,
        weight_class,
        nc_score,
        opponent_score
    ) VALUES (
        jesse_id,
        'Jesse Farnsworth',
        'Cameron Massey',
        'NC',
        'loss',
        'F',
        '132',
        0,
        0
    );
    
    -- Update Jesse's record to 0-2
    UPDATE nc_roster
    SET wins = 0, losses = 2
    WHERE id = jesse_id;
    
    RAISE NOTICE 'Added Jesse Farnsworth loss to Cameron Massey and updated record to 0-2';
END $$;

-- Verify Jesse's matches
SELECT 
    nc_wrestler_name,
    opponent_name,
    result,
    win_type,
    weight_class
FROM live_matches
WHERE nc_wrestler_name ILIKE '%Jesse%Farnsworth%'
ORDER BY created_at;

-- Verify Jesse's record
SELECT name, weight_class, wins, losses
FROM nc_roster
WHERE name ILIKE '%Jesse%Farnsworth%';

-- Add Jordan Miller's missing loss to Colton Hepp
DO $$
DECLARE
    jordan_id UUID;
BEGIN
    -- Get Jordan Miller's ID
    SELECT id INTO jordan_id 
    FROM nc_roster 
    WHERE name ILIKE '%Jordan%Miller%' 
    AND weight_class = '126';
    
    -- Add the missing match
    INSERT INTO live_matches (
        nc_wrestler_id,
        nc_wrestler_name,
        opponent_name,
        opponent_state,
        result,
        win_type,
        nc_score,
        opponent_score,
        weight_class,
        status
    ) VALUES (
        jordan_id,
        'Jordan Miller',
        'Colton Hepp',
        'VA',
        'loss',
        'MD',
        0,
        10,
        '126',
        'completed'
    );
    
    -- Recalculate Jordan's record
    UPDATE nc_roster
    SET 
        wins = (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_id = jordan_id AND result = 'win'),
        losses = (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_id = jordan_id AND result = 'loss')
    WHERE id = jordan_id;
    
    RAISE NOTICE 'Added Jordan Miller loss to Colton Hepp and updated record';
END $$;

-- Verify Jordan's matches
SELECT 
    nc_wrestler_name,
    opponent_name,
    result,
    win_type,
    nc_score,
    opponent_score
FROM live_matches
WHERE nc_wrestler_name ILIKE '%Jordan%Miller%'
ORDER BY created_at;

-- Verify Jordan's record
SELECT name, weight_class, wins, losses
FROM nc_roster
WHERE name ILIKE '%Jordan%Miller%';

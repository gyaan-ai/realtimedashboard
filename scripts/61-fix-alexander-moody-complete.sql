-- Fix Alexander Moody: correct weight class, remove duplicates, update record
-- He should be 113 lbs, 0-2 record, eliminated status

DO $$
DECLARE
    alexander_id UUID;
BEGIN
    -- Get Alexander Moody's ID
    SELECT id INTO alexander_id 
    FROM nc_roster 
    WHERE name ILIKE '%Alexander%' AND name ILIKE '%Moody%';
    
    RAISE NOTICE 'Alexander Moody ID: %', alexander_id;
    
    -- Fix his weight class to 113
    UPDATE nc_roster
    SET weight_class = '113'
    WHERE id = alexander_id;
    
    RAISE NOTICE 'Updated weight class to 113';
    
    -- Delete ALL his current matches (to remove duplicates)
    DELETE FROM live_matches
    WHERE nc_wrestler_name ILIKE '%Alexander%' AND nc_wrestler_name ILIKE '%Moody%';
    
    RAISE NOTICE 'Deleted all existing matches';
    
    -- Add the 2 correct matches
    INSERT INTO live_matches (
        nc_wrestler_id,
        nc_wrestler_name,
        opponent_name,
        opponent_state,
        result,
        win_type,
        nc_score,
        opponent_score,
        weight_class
    ) VALUES
    (
        alexander_id,
        'Alexander Moody',
        'Blake Mauch',
        'UT',
        'loss',
        'TF',
        0,
        16,
        '113'
    ),
    (
        alexander_id,
        'Alexander Moody',
        'Gabe Oberheim',
        NULL,
        'loss',
        'TF',
        1,
        19,
        '113'
    );
    
    RAISE NOTICE 'Added 2 correct matches';
    
    -- Update his record to 0-2
    UPDATE nc_roster
    SET 
        wins = 0,
        losses = 2,
        bracket_status = 'eliminated'
    WHERE id = alexander_id;
    
    RAISE NOTICE 'Updated record to 0-2 and status to eliminated';
END $$;

-- Verify the fix
SELECT 
    name,
    weight_class,
    wins,
    losses,
    bracket_status
FROM nc_roster
WHERE name ILIKE '%Alexander%' AND name ILIKE '%Moody%';

-- Show his matches
SELECT 
    nc_wrestler_name,
    opponent_name,
    result,
    win_type,
    nc_score,
    opponent_score,
    weight_class
FROM live_matches
WHERE nc_wrestler_name ILIKE '%Alexander%' AND nc_wrestler_name ILIKE '%Moody%'
ORDER BY created_at;

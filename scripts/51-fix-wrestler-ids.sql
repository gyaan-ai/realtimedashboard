-- Fix wrestler IDs for Jordan Miller, Jekai Sedgwick, Jesse Farnsworth, and Cameron Gue
-- Their matches exist but nc_wrestler_id is NULL, so matches aren't linked to roster

DO $$
DECLARE
    jordan_id UUID;
    jekai_id UUID;
    jesse_id UUID;
    cameron_id UUID;
BEGIN
    -- Get wrestler IDs from nc_roster
    SELECT id INTO jordan_id FROM nc_roster WHERE name ILIKE '%Jordan Miller%' LIMIT 1;
    SELECT id INTO jekai_id FROM nc_roster WHERE name ILIKE '%Jekai Sedgwick%' LIMIT 1;
    SELECT id INTO jesse_id FROM nc_roster WHERE name ILIKE '%Jesse Farnsworth%' LIMIT 1;
    SELECT id INTO cameron_id FROM nc_roster WHERE name ILIKE '%Cameron Gue%' LIMIT 1;
    
    RAISE NOTICE 'Jordan ID: %, Jekai ID: %, Jesse ID: %, Cameron ID: %', jordan_id, jekai_id, jesse_id, cameron_id;
    
    -- Update Jordan Miller's matches
    UPDATE live_matches
    SET nc_wrestler_id = jordan_id
    WHERE nc_wrestler_name ILIKE '%Jordan Miller%'
    AND (nc_wrestler_id IS NULL OR nc_wrestler_id != jordan_id);
    
    -- Update Jekai Sedgwick's matches
    UPDATE live_matches
    SET nc_wrestler_id = jekai_id
    WHERE nc_wrestler_name ILIKE '%Jekai Sedgwick%'
    AND (nc_wrestler_id IS NULL OR nc_wrestler_id != jekai_id);
    
    -- Update Jesse Farnsworth's matches
    UPDATE live_matches
    SET nc_wrestler_id = jesse_id
    WHERE nc_wrestler_name ILIKE '%Jesse Farnsworth%'
    AND (nc_wrestler_id IS NULL OR nc_wrestler_id != jesse_id);
    
    -- Update Cameron Gue's matches
    UPDATE live_matches
    SET nc_wrestler_id = cameron_id
    WHERE nc_wrestler_name ILIKE '%Cameron Gue%'
    AND (nc_wrestler_id IS NULL OR nc_wrestler_id != cameron_id);
    
    RAISE NOTICE 'Updated wrestler IDs for all four wrestlers';
    
    -- Recalculate records based on actual matches
    UPDATE nc_roster
    SET 
        wins = (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_id = jordan_id AND result = 'win'),
        losses = (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_id = jordan_id AND result = 'loss')
    WHERE id = jordan_id;
    
    UPDATE nc_roster
    SET 
        wins = (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_id = jekai_id AND result = 'win'),
        losses = (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_id = jekai_id AND result = 'loss')
    WHERE id = jekai_id;
    
    UPDATE nc_roster
    SET 
        wins = (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_id = jesse_id AND result = 'win'),
        losses = (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_id = jesse_id AND result = 'loss')
    WHERE id = jesse_id;
    
    UPDATE nc_roster
    SET 
        wins = (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_id = cameron_id AND result = 'win'),
        losses = (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_id = cameron_id AND result = 'loss')
    WHERE id = cameron_id;
    
    RAISE NOTICE 'Recalculated all records';
END $$;

-- Verify Jordan Miller
SELECT 
    r.name,
    r.weight_class,
    r.wins,
    r.losses,
    COUNT(m.id) as total_matches
FROM nc_roster r
LEFT JOIN live_matches m ON m.nc_wrestler_id = r.id
WHERE r.name ILIKE '%Jordan Miller%'
GROUP BY r.id, r.name, r.weight_class, r.wins, r.losses;

-- Verify Jekai Sedgwick
SELECT 
    r.name,
    r.weight_class,
    r.wins,
    r.losses,
    COUNT(m.id) as total_matches
FROM nc_roster r
LEFT JOIN live_matches m ON m.nc_wrestler_id = r.id
WHERE r.name ILIKE '%Jekai Sedgwick%'
GROUP BY r.id, r.name, r.weight_class, r.wins, r.losses;

-- Verify Jesse Farnsworth
SELECT 
    r.name,
    r.weight_class,
    r.wins,
    r.losses,
    COUNT(m.id) as total_matches
FROM nc_roster r
LEFT JOIN live_matches m ON m.nc_wrestler_id = r.id
WHERE r.name ILIKE '%Jesse Farnsworth%'
GROUP BY r.id, r.name, r.weight_class, r.wins, r.losses;

-- Verify Cameron Gue
SELECT 
    r.name,
    r.weight_class,
    r.wins,
    r.losses,
    COUNT(m.id) as total_matches
FROM nc_roster r
LEFT JOIN live_matches m ON m.nc_wrestler_id = r.id
WHERE r.name ILIKE '%Cameron Gue%'
GROUP BY r.id, r.name, r.weight_class, r.wins, r.losses;

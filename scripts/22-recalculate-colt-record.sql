-- Recalculate Colt Cambruzzi's wins and losses from actual match data

-- First, show current record in nc_roster
SELECT name, wins, losses 
FROM nc_roster 
WHERE name ILIKE '%Colt%' AND name ILIKE '%Cambruzzi%';

-- Count actual wins and losses from live_matches
WITH colt_stats AS (
    SELECT 
        COUNT(*) FILTER (WHERE result = 'win') as actual_wins,
        COUNT(*) FILTER (WHERE result = 'loss') as actual_losses
    FROM live_matches
    WHERE nc_wrestler_name ILIKE '%Colt%' AND nc_wrestler_name ILIKE '%Cambruzzi%'
    AND status = 'completed'
)
SELECT * FROM colt_stats;

-- Update nc_roster with correct counts
UPDATE nc_roster
SET 
    wins = (
        SELECT COUNT(*) 
        FROM live_matches 
        WHERE nc_wrestler_name ILIKE '%Colt%' 
        AND nc_wrestler_name ILIKE '%Cambruzzi%'
        AND result = 'win'
        AND status = 'completed'
    ),
    losses = (
        SELECT COUNT(*) 
        FROM live_matches 
        WHERE nc_wrestler_name ILIKE '%Colt%' 
        AND nc_wrestler_name ILIKE '%Cambruzzi%'
        AND result = 'loss'
        AND status = 'completed'
    )
WHERE name ILIKE '%Colt%' AND name ILIKE '%Cambruzzi%';

-- Verify the update
SELECT name, wins, losses 
FROM nc_roster 
WHERE name ILIKE '%Colt%' AND name ILIKE '%Cambruzzi%';

INSERT INTO live_matches (
    nc_wrestler_name,
    nc_wrestler_id,
    opponent_name,
    opponent_state,
    result,
    win_type,
    nc_score,
    opponent_score,
    weight_class,
    status
)
SELECT
    'Cameron Gue',
    id,
    'Tyler Ineman',
    'OH',
    'loss',
    'DEC',
    3,
    5,
    '132',
    'completed'
FROM nc_roster
WHERE name = 'Cameron Gue'
LIMIT 1;

-- Update Cameron's record to 0-2
UPDATE nc_roster
SET wins = 0, losses = 2
WHERE name = 'Cameron Gue';

-- Verify Cameron's matches
SELECT 
    nc_wrestler_name,
    opponent_name,
    result,
    win_type,
    nc_score,
    opponent_score,
    weight_class
FROM live_matches
WHERE nc_wrestler_name = 'Cameron Gue'
ORDER BY created_at;

-- Verify Cameron's record
SELECT name, weight_class, wins, losses
FROM nc_roster
WHERE name = 'Cameron Gue';

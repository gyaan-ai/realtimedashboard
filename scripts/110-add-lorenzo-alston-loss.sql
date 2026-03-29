-- Add Lorenzo Alston's loss to Liam Kelly
-- Weight: 157 lbs, Result: Loss by Decision, Score: 1-2

-- Insert the match
INSERT INTO live_matches (
  nc_wrestler_name,
  opponent_name,
  opponent_state,
  weight_class,
  result,
  win_type,
  nc_score,
  opponent_score,
  status
)
VALUES (
  'Lorenzo Alston',
  'Liam Kelly',
  'IL',
  '157',
  'loss',
  'DEC',
  '1',
  '2',
  'completed'
);

-- Update Lorenzo Alston's loss count
UPDATE nc_roster
SET losses = losses + 1
WHERE name = 'Lorenzo Alston'
  AND weight_class = '157';

-- Check if Lorenzo now has 2+ losses and mark as eliminated
UPDATE nc_roster
SET bracket_status = 'eliminated'
WHERE name = 'Lorenzo Alston'
  AND weight_class = '157'
  AND losses >= 2;

-- Show Lorenzo's updated record
SELECT 
  name,
  weight_class,
  wins,
  losses,
  bracket_status,
  CASE 
    WHEN (wins + losses) > 0 THEN ROUND((wins::numeric / (wins + losses)) * 100, 0)
    ELSE 0 
  END as win_percentage
FROM nc_roster
WHERE name = 'Lorenzo Alston'
  AND weight_class = '157';

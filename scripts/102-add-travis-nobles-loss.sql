-- Add Travis Nobles' loss to Chris Anguiano by Fall
-- This will update his record and check if he should be eliminated

-- Insert the match
INSERT INTO live_matches (
  nc_wrestler_name,
  opponent_name,
  opponent_state,
  weight_class,
  result,
  win_type,
  status
)
VALUES (
  'Travis Nobles',
  'Chris Anguiano',
  'CA',
  '157',
  'loss',
  'F',
  'completed'
);

-- Update Travis Nobles' loss count
UPDATE nc_roster
SET losses = losses + 1
WHERE name = 'Travis Nobles' AND weight_class = '157';

-- Check if Travis now has 2+ losses and update to eliminated if needed
UPDATE nc_roster
SET bracket_status = 'eliminated'
WHERE name = 'Travis Nobles' 
  AND weight_class = '157'
  AND losses >= 2;

-- Show Travis Nobles' updated record
SELECT 
  name,
  weight_class,
  wins,
  losses,
  bracket_status,
  CASE 
    WHEN losses >= 2 THEN '⚠️ ELIMINATED (2+ losses)'
    WHEN losses = 1 THEN '⚠️ One loss away from elimination'
    ELSE '✅ Still in championship bracket'
  END as status_note
FROM nc_roster
WHERE name = 'Travis Nobles' AND weight_class = '157';

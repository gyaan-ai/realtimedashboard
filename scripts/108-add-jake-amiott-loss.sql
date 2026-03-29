-- Add Jake Amiott's loss to Nikolas Marnika at 144 lbs
-- Loss by Decision 3-9

-- Step 1: Insert the match
INSERT INTO live_matches (
  nc_wrestler_name,
  opponent_name,
  opponent_state,
  weight_class,
  result,
  win_type,
  nc_score,
  opponent_score,
  opponent_seed,
  is_notable,
  status
) VALUES (
  'Jake Amiott',
  'Nikolas Marnika',
  'NY',
  '144',
  'loss',
  'DEC',
  3,
  9,
  NULL,
  false,
  'completed'
);

-- Step 2: Update Jake Amiott's loss count
UPDATE nc_roster
SET losses = losses + 1
WHERE name = 'Jake Amiott'
  AND weight_class = '144';

-- Step 3: Check if Jake now has 2+ losses and mark as eliminated if needed
UPDATE nc_roster
SET bracket_status = 'eliminated'
WHERE name = 'Jake Amiott'
  AND weight_class = '144'
  AND losses >= 2;

-- Step 4: Show Jake's updated record
SELECT 
  name,
  weight_class,
  wins,
  losses,
  bracket_status,
  CASE 
    WHEN losses >= 2 THEN '⚠️ ELIMINATED (2+ losses)'
    ELSE '✓ Active'
  END as status_note
FROM nc_roster
WHERE name = 'Jake Amiott'
  AND weight_class = '144';

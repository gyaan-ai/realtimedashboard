-- Add Bentley Sly's win over Pickett (#21 seed)
-- Update with actual match details before running

-- Insert the match with seed lookup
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
)
SELECT
  'Bentley Sly',
  sw.full_name,
  sw.state,
  '150',
  'win',
  'DEC',  -- Update with actual win type (DEC, F, TF, MD)
  0,  -- Update with Bentley's score
  0,  -- Update with opponent's score
  sw.seed,
  true,
  'completed'
FROM seeded_wrestlers sw
WHERE sw.full_name ILIKE '%Pickett%'
AND sw.weight_class = '150'
LIMIT 1;

-- Update Bentley's win count
UPDATE nc_roster
SET wins = wins + 1
WHERE name = 'Bentley Sly'
AND weight_class = '150';

-- Create win alert
INSERT INTO win_alerts (
  wrestler_name,
  opponent_name,
  weight_class,
  win_type,
  score,
  opponent_seed,
  is_seeded_win
)
SELECT
  'Bentley Sly',
  sw.full_name,
  '150',
  'DEC',  -- Update with actual win type
  '0-0',  -- Update with actual score format
  sw.seed,
  true
FROM seeded_wrestlers sw
WHERE sw.full_name ILIKE '%Pickett%'
AND sw.weight_class = '150'
LIMIT 1;

-- Show updated record and notable wins
SELECT 
  name,
  weight_class,
  wins,
  losses,
  bracket_status
FROM nc_roster
WHERE name = 'Bentley Sly';

SELECT COUNT(*) as notable_wins_count
FROM live_matches
WHERE result = 'win'
AND opponent_seed IS NOT NULL
AND status = 'completed';

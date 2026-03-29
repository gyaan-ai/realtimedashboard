-- Rewriting to INSERT new match instead of UPDATE existing
-- Add Lorenzo Alston's NEW win over Koch (#6 seed) at 157 lbs

-- Insert the new match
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
  'Lorenzo Alston',
  'Koch', -- UPDATE with full name
  'STATE', -- UPDATE with opponent state
  '157',
  'win',
  'DECISION', -- UPDATE with actual win type (DECISION, TECH_FALL, MAJOR_DEC, FALL, etc.)
  0, -- UPDATE with Lorenzo's score
  0, -- UPDATE with opponent's score
  6,
  true,
  'completed'
);

-- Update Lorenzo's win count
UPDATE nc_roster
SET wins = wins + 1
WHERE name = 'Lorenzo Alston'
  AND weight_class = '157';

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
  'Lorenzo Alston',
  'Koch (#6 seed)',
  '157',
  'DECISION', -- UPDATE with actual win type
  '0-0', -- UPDATE with actual score
  6,
  true
WHERE NOT EXISTS (
  SELECT 1 FROM win_alerts 
  WHERE wrestler_name = 'Lorenzo Alston' 
  AND opponent_name ILIKE '%Koch%'
);

-- Show Lorenzo's updated record
SELECT 
  name,
  weight_class,
  wins,
  losses,
  bracket_status
FROM nc_roster
WHERE name = 'Lorenzo Alston';

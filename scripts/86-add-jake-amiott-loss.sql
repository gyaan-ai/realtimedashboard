-- Add Jake Amiott's loss to Ivan Arias (18-2 TF)

-- Insert the match into live_matches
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
VALUES (
  'Jake Amiott',
  'Ivan Arias',
  'CA',
  '144',
  'loss',
  'TF',
  2,
  18,
  null,
  false,
  'completed'
);

-- Update Jake Amiott's loss count in nc_roster
UPDATE nc_roster
SET losses = losses + 1
WHERE name = 'Jake Amiott';

-- Verify the update
SELECT name, weight_class, wins, losses, bracket_status
FROM nc_roster
WHERE name = 'Jake Amiott';

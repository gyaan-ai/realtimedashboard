-- Add Travis Nobles' loss to Harry Asatrian
-- Match: Travis Nobles (NC) lost to Harry Asatrian (NJ) 10-13 by DEC at 157 lbs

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
  'Travis Nobles',
  'Harry Asatrian',
  'NJ',
  '157',
  'loss',
  'DEC',
  10,
  13,
  NULL,
  false,
  'completed'
);

-- Update Travis Nobles' record in nc_roster (add 1 loss)
UPDATE nc_roster
SET losses = losses + 1
WHERE name = 'Travis Nobles';

-- Verify the update
SELECT name, weight_class, wins, losses, bracket_status
FROM nc_roster
WHERE name = 'Travis Nobles';

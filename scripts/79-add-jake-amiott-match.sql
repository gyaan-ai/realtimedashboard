-- Add Jake Amiott's win over Joshua Hale
-- Match: Jake Amiott (NC) beat Joshua Hale (MD) 8-2 by Decision at 144 lbs

-- Insert the match into live_matches
-- Removed opponent_city column that doesn't exist, kept only valid columns
INSERT INTO live_matches (
  nc_wrestler_name,
  opponent_name,
  weight_class,
  result,
  win_type,
  nc_score,
  opponent_score,
  opponent_state,
  opponent_seed,
  is_notable,
  status
)
VALUES (
  'Jake Amiott',
  'Joshua Hale',
  '144',
  'win',
  'DEC',
  8,
  2,
  'MD',
  NULL,
  false,
  'completed'
);

-- Update Jake Amiott's record in nc_roster (add 1 win)
UPDATE nc_roster
SET wins = wins + 1
WHERE name = 'Jake Amiott';

-- Create win alert for this match
INSERT INTO win_alerts (
  wrestler_name,
  opponent_name,
  weight_class,
  win_type,
  score,
  opponent_seed,
  is_seeded_win
)
VALUES (
  'Jake Amiott',
  'Joshua Hale',
  '144',
  'DEC',
  '8-2',
  NULL,
  false
);

-- Verify the changes
SELECT 'Match added:' as status;
SELECT * FROM live_matches WHERE nc_wrestler_name = 'Jake Amiott' ORDER BY created_at DESC LIMIT 1;

SELECT 'Updated record:' as status;
SELECT name, weight_class, wins, losses FROM nc_roster WHERE name = 'Jake Amiott';

SELECT 'Win alert created:' as status;
SELECT * FROM win_alerts WHERE wrestler_name = 'Jake Amiott' ORDER BY created_at DESC LIMIT 1;

-- Add additional fields to win_alerts table for Big Wins section

ALTER TABLE win_alerts 
ADD COLUMN IF NOT EXISTS round TEXT,
ADD COLUMN IF NOT EXISTS opponent_state TEXT,
ADD COLUMN IF NOT EXISTS bout_number TEXT,
ADD COLUMN IF NOT EXISTS gender TEXT DEFAULT 'Male';

-- Create index for faster queries
CREATE INDEX IF NOT EXISTS idx_win_alerts_seeded ON win_alerts(is_seeded_win) WHERE is_seeded_win = true;
CREATE INDEX IF NOT EXISTS idx_win_alerts_gender ON win_alerts(gender);

-- Add first big win: Liam Myles beat #17 A. Hall
INSERT INTO win_alerts (
  wrestler_name,
  opponent_name,
  opponent_seed,
  opponent_state,
  weight_class,
  win_type,
  score,
  round,
  bout_number,
  is_seeded_win,
  gender
) VALUES (
  'Liam Myles',
  'A. Hall',
  17,
  'MO',
  '106',
  'Fall',
  '5-4',
  'Round of 64',
  '5002',
  true,
  'Male'
) ON CONFLICT DO NOTHING;

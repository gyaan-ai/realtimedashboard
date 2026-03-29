-- Create a completely separate table for win alerts
-- This is independent from live_matches (used by ticker)
CREATE TABLE IF NOT EXISTS win_alerts (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  wrestler_name TEXT NOT NULL,
  weight_class TEXT NOT NULL,
  opponent_name TEXT NOT NULL,
  opponent_seed INTEGER,
  win_type TEXT NOT NULL,
  score TEXT NOT NULL,
  is_seeded_win BOOLEAN DEFAULT FALSE,
  created_at TIMESTAMPTZ DEFAULT NOW()
);

-- Add index for fast queries
CREATE INDEX IF NOT EXISTS idx_win_alerts_created_at ON win_alerts(created_at DESC);

-- Enable RLS
ALTER TABLE win_alerts ENABLE ROW LEVEL SECURITY;

-- Allow public read access
CREATE POLICY "Allow public read access" ON win_alerts FOR SELECT TO public USING (true);

-- Fixed INSERT policy to use WITH CHECK instead of USING
-- Allow authenticated insert (for admin)
CREATE POLICY "Allow authenticated insert" ON win_alerts FOR INSERT TO authenticated WITH CHECK (true);

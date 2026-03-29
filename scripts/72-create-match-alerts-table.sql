-- Create a brand new table for match alerts (separate from everything else)
DROP TABLE IF EXISTS match_alerts CASCADE;

CREATE TABLE match_alerts (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  wrestler_name TEXT NOT NULL,
  weight_class TEXT NOT NULL,
  opponent_name TEXT NOT NULL,
  opponent_seed INTEGER,
  win_type TEXT NOT NULL,
  score TEXT NOT NULL,
  is_seeded_win BOOLEAN DEFAULT false,
  created_at TIMESTAMPTZ DEFAULT NOW()
);

-- Add index for fast queries
CREATE INDEX idx_match_alerts_created_at ON match_alerts(created_at DESC);

-- Enable RLS
ALTER TABLE match_alerts ENABLE ROW LEVEL SECURITY;

-- Allow public read access
CREATE POLICY "Allow public read" ON match_alerts FOR SELECT TO public USING (true);

-- Allow authenticated insert
CREATE POLICY "Allow authenticated insert" ON match_alerts FOR INSERT TO authenticated USING (true);

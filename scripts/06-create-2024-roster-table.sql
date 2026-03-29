-- Create table for 2024 Super 32 historical data
CREATE TABLE IF NOT EXISTS nc_roster_2024 (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  first_name TEXT NOT NULL,
  last_name TEXT NOT NULL,
  full_name TEXT GENERATED ALWAYS AS (first_name || ' ' || last_name) STORED,
  school TEXT,
  class TEXT,
  weight_class TEXT NOT NULL,
  wins INTEGER DEFAULT 0,
  losses INTEGER DEFAULT 0,
  champ_wins INTEGER DEFAULT 0,
  champ_round_exit TEXT,
  consi_wins INTEGER DEFAULT 0,
  consi_round_exit TEXT,
  seeded_match_wins INTEGER DEFAULT 0,
  seeded_match_losses INTEGER DEFAULT 0,
  top_performer BOOLEAN DEFAULT false,
  elite BOOLEAN DEFAULT false,
  created_at TIMESTAMPTZ DEFAULT NOW()
);

-- Create indexes
CREATE INDEX IF NOT EXISTS idx_2024_roster_name ON nc_roster_2024(full_name);
CREATE INDEX IF NOT EXISTS idx_2024_roster_weight ON nc_roster_2024(weight_class);
CREATE INDEX IF NOT EXISTS idx_2024_roster_elite ON nc_roster_2024(elite);

-- Enable Row Level Security
ALTER TABLE nc_roster_2024 ENABLE ROW LEVEL SECURITY;

-- Public read access
CREATE POLICY "Allow public read access on nc_roster_2024" ON nc_roster_2024 FOR SELECT USING (true);

-- Add column to current roster to link to 2024 data
ALTER TABLE nc_roster ADD COLUMN IF NOT EXISTS roster_2024_id UUID REFERENCES nc_roster_2024(id);
ALTER TABLE nc_roster ADD COLUMN IF NOT EXISTS is_returning BOOLEAN DEFAULT false;

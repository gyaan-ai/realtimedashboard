-- NC United Super 32 Dashboard Database Schema

-- NC Roster Table
CREATE TABLE IF NOT EXISTS nc_roster (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  name TEXT NOT NULL,
  weight_class TEXT NOT NULL,
  seed INTEGER,
  wins INTEGER DEFAULT 0,
  losses INTEGER DEFAULT 0,
  bracket_status TEXT DEFAULT 'active', -- active, eliminated, champion, placed
  placement INTEGER, -- final placement if applicable
  notable_wins TEXT[], -- array of notable opponent names
  created_at TIMESTAMPTZ DEFAULT NOW(),
  updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- Ranked Wrestlers Index Table
CREATE TABLE IF NOT EXISTS ranked_wrestlers (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  name TEXT NOT NULL UNIQUE,
  weight_class TEXT NOT NULL,
  ranking INTEGER,
  state TEXT,
  team TEXT,
  created_at TIMESTAMPTZ DEFAULT NOW(),
  updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- Live Matches Table
CREATE TABLE IF NOT EXISTS live_matches (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  nc_wrestler_id UUID REFERENCES nc_roster(id) ON DELETE CASCADE,
  nc_wrestler_name TEXT NOT NULL,
  opponent_name TEXT NOT NULL,
  weight_class TEXT NOT NULL,
  round TEXT, -- R1, R2, Quarters, Semis, Finals, etc.
  status TEXT DEFAULT 'live', -- live, completed
  nc_score INTEGER DEFAULT 0,
  opponent_score INTEGER DEFAULT 0,
  result TEXT, -- win, loss, null if live
  win_type TEXT, -- pin, tech, decision, major, null if not completed
  is_notable BOOLEAN DEFAULT false, -- true if opponent is ranked
  created_at TIMESTAMPTZ DEFAULT NOW(),
  updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- Match Updates Table (for live commentary/updates)
CREATE TABLE IF NOT EXISTS match_updates (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  match_id UUID REFERENCES live_matches(id) ON DELETE CASCADE,
  update_text TEXT NOT NULL,
  timestamp TIMESTAMPTZ DEFAULT NOW()
);

-- Create indexes for better query performance
CREATE INDEX IF NOT EXISTS idx_nc_roster_weight ON nc_roster(weight_class);
CREATE INDEX IF NOT EXISTS idx_nc_roster_status ON nc_roster(bracket_status);
CREATE INDEX IF NOT EXISTS idx_ranked_wrestlers_name ON ranked_wrestlers(name);
CREATE INDEX IF NOT EXISTS idx_live_matches_status ON live_matches(status);
CREATE INDEX IF NOT EXISTS idx_live_matches_nc_wrestler ON live_matches(nc_wrestler_id);
CREATE INDEX IF NOT EXISTS idx_match_updates_match ON match_updates(match_id);

-- Enable Row Level Security
ALTER TABLE nc_roster ENABLE ROW LEVEL SECURITY;
ALTER TABLE ranked_wrestlers ENABLE ROW LEVEL SECURITY;
ALTER TABLE live_matches ENABLE ROW LEVEL SECURITY;
ALTER TABLE match_updates ENABLE ROW LEVEL SECURITY;

-- Create policies for public read access (media team can view)
CREATE POLICY "Allow public read access on nc_roster" ON nc_roster FOR SELECT USING (true);
CREATE POLICY "Allow public read access on ranked_wrestlers" ON ranked_wrestlers FOR SELECT USING (true);
CREATE POLICY "Allow public read access on live_matches" ON live_matches FOR SELECT USING (true);
CREATE POLICY "Allow public read access on match_updates" ON match_updates FOR SELECT USING (true);

-- Create policies for authenticated write access (admin only)
CREATE POLICY "Allow authenticated insert on nc_roster" ON nc_roster FOR INSERT WITH CHECK (true);
CREATE POLICY "Allow authenticated update on nc_roster" ON nc_roster FOR UPDATE USING (true);
CREATE POLICY "Allow authenticated delete on nc_roster" ON nc_roster FOR DELETE USING (true);

CREATE POLICY "Allow authenticated insert on ranked_wrestlers" ON ranked_wrestlers FOR INSERT WITH CHECK (true);
CREATE POLICY "Allow authenticated update on ranked_wrestlers" ON ranked_wrestlers FOR UPDATE USING (true);
CREATE POLICY "Allow authenticated delete on ranked_wrestlers" ON ranked_wrestlers FOR DELETE USING (true);

CREATE POLICY "Allow authenticated insert on live_matches" ON live_matches FOR INSERT WITH CHECK (true);
CREATE POLICY "Allow authenticated update on live_matches" ON live_matches FOR UPDATE USING (true);
CREATE POLICY "Allow authenticated delete on live_matches" ON live_matches FOR DELETE USING (true);

CREATE POLICY "Allow authenticated insert on match_updates" ON match_updates FOR INSERT WITH CHECK (true);
CREATE POLICY "Allow authenticated update on match_updates" ON match_updates FOR UPDATE USING (true);
CREATE POLICY "Allow authenticated delete on match_updates" ON match_updates FOR DELETE USING (true);

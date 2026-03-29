-- NHSCA High School Nationals Database Tables
-- Supports 4 classifications: Freshman, Sophomore, Junior, Senior

-- NHSCA Roster Table
CREATE TABLE IF NOT EXISTS nhsca_roster (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  name TEXT NOT NULL,
  weight_class TEXT NOT NULL,
  gender TEXT DEFAULT 'Male',
  classification TEXT NOT NULL CHECK (classification IN ('Freshman', 'Sophomore', 'Junior', 'Senior')),
  school TEXT,
  wins INTEGER DEFAULT 0,
  losses INTEGER DEFAULT 0,
  seed INTEGER,
  placement INTEGER,
  bracket_status TEXT DEFAULT 'Active',
  notable_wins TEXT[],
  notable_win_count INTEGER DEFAULT 0,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- NHSCA Live Matches Table
CREATE TABLE IF NOT EXISTS nhsca_matches (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  nc_wrestler_id UUID REFERENCES nhsca_roster(id),
  nc_wrestler_name TEXT NOT NULL,
  classification TEXT NOT NULL,
  weight_class TEXT NOT NULL,
  opponent_name TEXT NOT NULL,
  opponent_state TEXT,
  opponent_school TEXT,
  opponent_seed INTEGER,
  result TEXT CHECK (result IN ('win', 'loss')),
  win_type TEXT,
  nc_score INTEGER,
  opponent_score INTEGER,
  round TEXT,
  bout_number TEXT,
  is_notable BOOLEAN DEFAULT FALSE,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- NHSCA Win Alerts (Big Wins)
CREATE TABLE IF NOT EXISTS nhsca_win_alerts (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  wrestler_name TEXT NOT NULL,
  classification TEXT NOT NULL,
  weight_class TEXT NOT NULL,
  opponent_name TEXT NOT NULL,
  opponent_state TEXT,
  opponent_seed INTEGER,
  win_type TEXT,
  score TEXT,
  round TEXT,
  bout_number TEXT,
  is_seeded_win BOOLEAN DEFAULT TRUE,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- NHSCA Breaking News
CREATE TABLE IF NOT EXISTS nhsca_breaking_news (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  title TEXT NOT NULL,
  message TEXT NOT NULL,
  classification TEXT,
  priority TEXT DEFAULT 'normal' CHECK (priority IN ('low', 'normal', 'high', 'urgent')),
  is_active BOOLEAN DEFAULT TRUE,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  expires_at TIMESTAMP WITH TIME ZONE
);

-- Create indexes for performance
CREATE INDEX IF NOT EXISTS idx_nhsca_roster_classification ON nhsca_roster(classification);
CREATE INDEX IF NOT EXISTS idx_nhsca_roster_weight ON nhsca_roster(weight_class);
CREATE INDEX IF NOT EXISTS idx_nhsca_matches_wrestler ON nhsca_matches(nc_wrestler_id);
CREATE INDEX IF NOT EXISTS idx_nhsca_matches_classification ON nhsca_matches(classification);
CREATE INDEX IF NOT EXISTS idx_nhsca_win_alerts_classification ON nhsca_win_alerts(classification);

-- Verify tables created
SELECT table_name FROM information_schema.tables 
WHERE table_schema = 'public' AND table_name LIKE 'nhsca_%';

-- Create table for 2025 Super 32 seeded wrestlers
CREATE TABLE IF NOT EXISTS seeded_wrestlers_2025 (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  weight_class TEXT NOT NULL,
  seed INTEGER NOT NULL,
  rank INTEGER,
  first_name TEXT NOT NULL,
  last_name TEXT NOT NULL,
  full_name TEXT GENERATED ALWAYS AS (first_name || ' ' || last_name) STORED,
  school TEXT NOT NULL,
  state TEXT NOT NULL,
  grade TEXT NOT NULL,
  commit TEXT,
  is_nc BOOLEAN DEFAULT false,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Create index for faster lookups
CREATE INDEX IF NOT EXISTS idx_seeded_wrestlers_weight ON seeded_wrestlers_2025(weight_class);
CREATE INDEX IF NOT EXISTS idx_seeded_wrestlers_nc ON seeded_wrestlers_2025(is_nc);
CREATE INDEX IF NOT EXISTS idx_seeded_wrestlers_seed ON seeded_wrestlers_2025(seed);

-- Display confirmation
SELECT 'Seeded wrestlers table created successfully' as status;

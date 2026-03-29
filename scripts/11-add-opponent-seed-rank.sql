-- Add opponent seed and rank tracking to live_matches table
ALTER TABLE live_matches 
ADD COLUMN IF NOT EXISTS opponent_seed INTEGER,
ADD COLUMN IF NOT EXISTS opponent_rank INTEGER,
ADD COLUMN IF NOT EXISTS opponent_state TEXT,
ADD COLUMN IF NOT EXISTS opponent_school TEXT;

-- Update nc_roster to track notable win count
ALTER TABLE nc_roster 
ADD COLUMN IF NOT EXISTS notable_win_count INTEGER DEFAULT 0;

-- Create index for faster lookups
CREATE INDEX IF NOT EXISTS idx_live_matches_notable ON live_matches(is_notable) WHERE is_notable = true;

-- Update existing nc_roster records to count notable wins
UPDATE nc_roster 
SET notable_win_count = array_length(notable_wins, 1)
WHERE notable_wins IS NOT NULL;

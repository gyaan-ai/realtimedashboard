-- Create table for nationally ranked wrestlers at NHSCA
CREATE TABLE IF NOT EXISTS nhsca_ranked_wrestlers (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  name TEXT NOT NULL,
  weight_class TEXT NOT NULL,
  classification TEXT NOT NULL, -- 'Freshman', 'Sophomore', 'Junior', 'Senior'
  national_rank INTEGER NOT NULL,
  state TEXT,
  school TEXT,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Create unique constraint to prevent duplicates
CREATE UNIQUE INDEX IF NOT EXISTS nhsca_ranked_wrestlers_unique 
ON nhsca_ranked_wrestlers(name, weight_class, classification);

-- Enable RLS
ALTER TABLE nhsca_ranked_wrestlers ENABLE ROW LEVEL SECURITY;

-- Allow public read access
CREATE POLICY "Allow public read access on nhsca_ranked_wrestlers"
ON nhsca_ranked_wrestlers FOR SELECT
TO public
USING (true);

-- Allow authenticated insert
CREATE POLICY "Allow authenticated insert on nhsca_ranked_wrestlers"
ON nhsca_ranked_wrestlers FOR INSERT
TO authenticated
WITH CHECK (true);

-- Allow authenticated update
CREATE POLICY "Allow authenticated update on nhsca_ranked_wrestlers"
ON nhsca_ranked_wrestlers FOR UPDATE
TO authenticated
USING (true);

-- Allow authenticated delete
CREATE POLICY "Allow authenticated delete on nhsca_ranked_wrestlers"
ON nhsca_ranked_wrestlers FOR DELETE
TO authenticated
USING (true);

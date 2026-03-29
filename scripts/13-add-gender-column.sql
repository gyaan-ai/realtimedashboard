-- Add gender column to nc_roster table
ALTER TABLE nc_roster 
ADD COLUMN IF NOT EXISTS gender TEXT DEFAULT 'Male' CHECK (gender IN ('Male', 'Female'));

-- Update all existing wrestlers to Male
UPDATE nc_roster SET gender = 'Male' WHERE gender IS NULL;

-- Create index for gender filtering
CREATE INDEX IF NOT EXISTS idx_nc_roster_gender ON nc_roster(gender);

-- Show current counts
SELECT 
  gender,
  COUNT(*) as count
FROM nc_roster
GROUP BY gender;

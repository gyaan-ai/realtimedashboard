-- Add status column to nhsca_matches if it doesn't exist
ALTER TABLE nhsca_matches ADD COLUMN IF NOT EXISTS status text DEFAULT 'completed';

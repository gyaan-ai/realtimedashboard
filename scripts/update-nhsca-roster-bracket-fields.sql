-- Add bracket tracking fields to nhsca_roster
ALTER TABLE nhsca_roster 
ADD COLUMN IF NOT EXISTS bracket_side TEXT DEFAULT 'championship' CHECK (bracket_side IN ('championship', 'consolation')),
ADD COLUMN IF NOT EXISTS current_round TEXT DEFAULT 'R32',
ADD COLUMN IF NOT EXISTS seed INTEGER DEFAULT NULL,
ADD COLUMN IF NOT EXISTS placement INTEGER DEFAULT NULL;

-- Add round field to nhsca_matches
ALTER TABLE nhsca_matches
ADD COLUMN IF NOT EXISTS bracket_side TEXT DEFAULT 'championship';

COMMENT ON COLUMN nhsca_roster.bracket_side IS 'championship or consolation - moves to consi after first loss';
COMMENT ON COLUMN nhsca_roster.current_round IS 'Current round: R32, R16, Quarters, Semis, Finals, 3rd, 5th, 7th';
COMMENT ON COLUMN nhsca_roster.seed IS 'Tournament seed 1-16';
COMMENT ON COLUMN nhsca_roster.placement IS 'Final placement 1-8';

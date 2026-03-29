-- Optional: allow both spellings for nhsca_matches.result (SQL vs admin tooling).
-- Run once in Supabase if you want inserts to accept 'W'/'L' as well as 'win'/'loss'.

ALTER TABLE nhsca_matches DROP CONSTRAINT IF EXISTS nhsca_matches_result_check;

ALTER TABLE nhsca_matches ADD CONSTRAINT nhsca_matches_result_check
  CHECK (result IN ('win', 'loss', 'W', 'L'));

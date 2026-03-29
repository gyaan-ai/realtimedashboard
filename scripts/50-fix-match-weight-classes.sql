-- Fix weight classes in live_matches for wrestlers whose weight classes were corrected
-- This ensures their matches are counted correctly in their records

-- Update Jesse Farnsworth's matches to 132 lbs (was 126 lbs)
UPDATE live_matches
SET weight_class = '132'
WHERE nc_wrestler_name ILIKE '%Jesse%' AND nc_wrestler_name ILIKE '%Farnsworth%';

-- Update Jordan Miller's matches to 126 lbs (was 120 lbs)
UPDATE live_matches
SET weight_class = '126'
WHERE nc_wrestler_name ILIKE '%Jordan%' AND nc_wrestler_name ILIKE '%Miller%';

-- Update Jekai Sedgwick's matches to 126 lbs (was 120 lbs)
UPDATE live_matches
SET weight_class = '126'
WHERE nc_wrestler_name ILIKE '%Jekai%' AND nc_wrestler_name ILIKE '%Sedgwick%';

-- Recalculate records for these wrestlers based on their actual match results
UPDATE nc_roster
SET 
  wins = (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_name ILIKE '%Jesse%' AND nc_wrestler_name ILIKE '%Farnsworth%' AND result = 'win'),
  losses = (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_name ILIKE '%Jesse%' AND nc_wrestler_name ILIKE '%Farnsworth%' AND result = 'loss')
WHERE name ILIKE '%Jesse%' AND name ILIKE '%Farnsworth%';

UPDATE nc_roster
SET 
  wins = (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_name ILIKE '%Jordan%' AND nc_wrestler_name ILIKE '%Miller%' AND result = 'win'),
  losses = (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_name ILIKE '%Jordan%' AND nc_wrestler_name ILIKE '%Miller%' AND result = 'loss')
WHERE name ILIKE '%Jordan%' AND name ILIKE '%Miller%';

UPDATE nc_roster
SET 
  wins = (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_name ILIKE '%Jekai%' AND nc_wrestler_name ILIKE '%Sedgwick%' AND result = 'win'),
  losses = (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_name ILIKE '%Jekai%' AND nc_wrestler_name ILIKE '%Sedgwick%' AND result = 'loss')
WHERE name ILIKE '%Jekai%' AND name ILIKE '%Sedgwick%';

-- Verify the updates
SELECT name, weight_class, wins, losses
FROM nc_roster
WHERE name ILIKE '%Farnsworth%' OR name ILIKE '%Jordan%Miller%' OR name ILIKE '%Sedgwick%'
ORDER BY name;

-- Show their matches with corrected weight classes
SELECT nc_wrestler_name, opponent_name, result, weight_class
FROM live_matches
WHERE (nc_wrestler_name ILIKE '%Farnsworth%' OR nc_wrestler_name ILIKE '%Jordan%Miller%' OR nc_wrestler_name ILIKE '%Sedgwick%')
ORDER BY nc_wrestler_name, created_at;

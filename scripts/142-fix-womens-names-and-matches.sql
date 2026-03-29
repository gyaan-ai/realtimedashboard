-- Fix name mismatches and add missing matches for women's roster

-- Fix name: Kierra Korvink → Kierra Rush
UPDATE nc_roster
SET name = 'Kierra Rush'
WHERE name = 'Kierra Korvink' 
  AND weight_class = '138';

-- Fix name: Nola Johnson → Nola Walker
UPDATE nc_roster
SET name = 'Nola Walker'
WHERE name = 'Nola Johnson' 
  AND weight_class = '138';

-- Fix name: Riley White → Rylie White
UPDATE nc_roster
SET name = 'Rylie White'
WHERE name = 'Riley White' 
  AND weight_class = '138';

-- Update all matches to use corrected names
UPDATE live_matches SET nc_wrestler_name = 'Kierra Rush' WHERE nc_wrestler_name = 'Kierra Korvink';
UPDATE live_matches SET nc_wrestler_name = 'Nola Walker' WHERE nc_wrestler_name = 'Nola Johnson';
UPDATE live_matches SET nc_wrestler_name = 'Rylie White' WHERE nc_wrestler_name = 'Riley White';

-- Add Iyanna Crawford's WIN vs Lucia Crossken if it doesn't exist
INSERT INTO live_matches (nc_wrestler_name, weight_class, result, opponent_name, opponent_state, nc_score, opponent_score, win_type, is_notable, opponent_seed)
SELECT 'Iyanna Crawford', '132', 'win', 'Lucia Crossken', 'PA', 15, 0, 'VSU1', false, null
WHERE NOT EXISTS (
  SELECT 1 FROM live_matches 
  WHERE nc_wrestler_name = 'Iyanna Crawford' 
    AND opponent_name = 'Lucia Crossken'
    AND weight_class = '132'
);

-- Add Kierra Rush's LOSS to Vivienne Gitke if it doesn't exist
INSERT INTO live_matches (nc_wrestler_name, weight_class, result, opponent_name, opponent_state, nc_score, opponent_score, win_type, is_notable, opponent_seed)
SELECT 'Kierra Rush', '138', 'loss', 'Vivienne Gitke', 'WI', 0, 10, 'VFA', false, null
WHERE NOT EXISTS (
  SELECT 1 FROM live_matches 
  WHERE nc_wrestler_name = 'Kierra Rush'
    AND opponent_name = 'Vivienne Gitke'
    AND weight_class = '138'
);

-- Add Nola Walker's LOSS to Morgan Lucio if it doesn't exist
INSERT INTO live_matches (nc_wrestler_name, weight_class, result, opponent_name, opponent_state, nc_score, opponent_score, win_type, is_notable, opponent_seed)
SELECT 'Nola Walker', '138', 'loss', 'Morgan Lucio', 'CA', 2, 10, 'VFA', false, null
WHERE NOT EXISTS (
  SELECT 1 FROM live_matches 
  WHERE nc_wrestler_name = 'Nola Walker'
    AND opponent_name = 'Morgan Lucio'
    AND weight_class = '138'
);

-- Add Rylie White's LOSS to Savannah Chao if it doesn't exist
INSERT INTO live_matches (nc_wrestler_name, weight_class, result, opponent_name, opponent_state, nc_score, opponent_score, win_type, is_notable, opponent_seed)
SELECT 'Rylie White', '138', 'loss', 'Savannah Chao', 'CA', 0, 10, 'VFA', false, null
WHERE NOT EXISTS (
  SELECT 1 FROM live_matches 
  WHERE nc_wrestler_name = 'Rylie White'
    AND opponent_name = 'Savannah Chao'
    AND weight_class = '138'
);

-- Recalculate records for all affected wrestlers
UPDATE nc_roster r
SET 
  wins = (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_name = r.name AND result = 'win'),
  losses = (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_name = r.name AND result = 'loss'),
  bracket_status = CASE
    WHEN (SELECT COUNT(*) FROM live_matches WHERE nc_wrestler_name = r.name AND result = 'loss') >= 2 THEN 'eliminated'
    ELSE r.bracket_status
  END
WHERE r.name IN ('Iyanna Crawford', 'Jasmine Laing', 'Kierra Rush', 'Nola Walker', 'Rylie White');

-- Check Jake Amiott's roster entry and record
-- Updated table name from roster to nc_roster
SELECT 
  name,
  weight_class,
  wins,
  losses,
  bracket_status,
  gender
FROM nc_roster
WHERE name ILIKE '%amiott%';

-- Check all of Jake Amiott's matches in live_matches
SELECT 
  nc_wrestler_name,
  opponent_name,
  weight_class,
  result,
  win_type,
  nc_score,
  opponent_score,
  created_at
FROM live_matches
WHERE nc_wrestler_name ILIKE '%amiott%'
ORDER BY created_at DESC;

-- Check if the specific match against Joshua Hale exists
SELECT 
  nc_wrestler_name,
  opponent_name,
  weight_class,
  result,
  win_type,
  nc_score,
  opponent_score,
  created_at
FROM live_matches
WHERE nc_wrestler_name ILIKE '%amiott%'
  AND opponent_name ILIKE '%hale%';

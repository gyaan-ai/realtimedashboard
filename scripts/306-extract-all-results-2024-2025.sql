-- Extract all 2024 and 2025 wrestling results with placement data

-- Combined 2024 and 2025 Results
SELECT 
  '2025' as year,
  name as wrestler_name,
  weight_class,
  gender,
  wins,
  losses,
  bracket_status,
  -- Extract numeric placement from bracket_status
  CASE 
    WHEN bracket_status LIKE '%1st Place%' THEN 1
    WHEN bracket_status LIKE '%2nd Place%' THEN 2
    WHEN bracket_status LIKE '%3rd Place%' THEN 3
    WHEN bracket_status LIKE '%4th Place%' THEN 4
    WHEN bracket_status LIKE '%5th Place%' THEN 5
    WHEN bracket_status LIKE '%6th Place%' THEN 6
    WHEN bracket_status LIKE '%7th Place%' THEN 7
    WHEN bracket_status LIKE '%8th Place%' THEN 8
    ELSE placement
  END as placement_number,
  seed,
  notable_win_count
  -- Removed school and class columns - they don't exist in nc_roster
FROM nc_roster
WHERE bracket_status IS NOT NULL OR placement IS NOT NULL

UNION ALL

-- 2024 Results combined in same query
SELECT 
  '2024' as year,
  full_name as wrestler_name,
  weight_class,
  'Male' as gender,
  wins,
  losses,
  CONCAT(
    COALESCE('Champ: ' || champ_round_exit, ''),
    CASE WHEN champ_round_exit IS NOT NULL AND consi_round_exit IS NOT NULL THEN ' | ' ELSE '' END,
    COALESCE('Consi: ' || consi_round_exit, '')
  ) as bracket_status,
  NULL as placement_number,
  NULL as seed,
  seeded_match_wins as notable_win_count
  -- school column exists in nc_roster_2024, but removing for consistency with 2025 query
FROM nc_roster_2024
WHERE (champ_round_exit IS NOT NULL OR consi_round_exit IS NOT NULL)

-- Single ORDER BY at end of UNION query
ORDER BY year DESC, gender, weight_class, placement_number;

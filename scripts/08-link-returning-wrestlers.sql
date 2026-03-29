-- Link 2025 wrestlers to their 2024 data
-- Matches by name and updates is_returning flag

UPDATE nc_roster nr
SET 
  roster_2024_id = nr24.id,
  is_returning = true
FROM nc_roster_2024 nr24
WHERE nr.name = nr24.full_name;

-- Show matched returning wrestlers
SELECT 
  nr.name,
  nr.weight_class as weight_2025,
  nr24.weight_class as weight_2024,
  nr24.wins as wins_2024,
  nr24.losses as losses_2024,
  nr24.elite,
  nr24.top_performer
FROM nc_roster nr
JOIN nc_roster_2024 nr24 ON nr.roster_2024_id = nr24.id
ORDER BY nr.name;

-- Show count of returning vs new wrestlers
SELECT 
  COUNT(*) FILTER (WHERE is_returning = true) as returning_wrestlers,
  COUNT(*) FILTER (WHERE is_returning = false) as new_wrestlers,
  COUNT(*) as total_wrestlers
FROM nc_roster;

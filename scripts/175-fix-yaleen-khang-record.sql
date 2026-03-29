-- Fix Yaleen Khang's record back to 1-1 (she had a previous match that was deleted)
-- This script checks her current matches and recalculates her record

-- First, let's see what matches exist for Yaleen Khang
SELECT 
  nc_wrestler_name,
  opponent_name,
  result,
  win_type,
  nc_score,
  opponent_score,
  created_at
FROM live_matches
WHERE nc_wrestler_name ILIKE '%Yaleen%Khang%'
ORDER BY created_at;

-- Recalculate her record based on all matches in the database
UPDATE nc_roster
SET 
  wins = (
    SELECT COUNT(*) 
    FROM live_matches 
    WHERE nc_wrestler_name ILIKE '%Yaleen%Khang%' 
    AND result = 'W'
  ),
  losses = (
    SELECT COUNT(*) 
    FROM live_matches 
    WHERE nc_wrestler_name ILIKE '%Yaleen%Khang%' 
    AND result = 'L'
  ),
  bracket_status = CASE 
    WHEN (
      SELECT COUNT(*) 
      FROM live_matches 
      WHERE nc_wrestler_name ILIKE '%Yaleen%Khang%' 
      AND result = 'L'
    ) >= 2 THEN 'eliminated'
    ELSE 'active'
  END
WHERE name ILIKE '%Yaleen%Khang%';

-- Show final record
SELECT name, weight_class, wins, losses, bracket_status
FROM nc_roster
WHERE name ILIKE '%Yaleen%Khang%';

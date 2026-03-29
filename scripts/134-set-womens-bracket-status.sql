-- Set bracket_status for all women wrestlers based on their loss count
-- 0 losses = championship bracket
-- 1 loss = consolation bracket  
-- 2+ losses = eliminated

-- Update women with 0 losses to championship bracket
UPDATE nc_roster
SET bracket_status = 'championship'
WHERE gender = 'Female'
  AND losses = 0;

-- Update women with exactly 1 loss to consolation bracket
UPDATE nc_roster
SET bracket_status = 'consolation'
WHERE gender = 'Female'
  AND losses = 1;

-- Update women with 2+ losses to eliminated
UPDATE nc_roster
SET bracket_status = 'eliminated'
WHERE gender = 'Female'
  AND losses >= 2;

-- Show results
SELECT 
  bracket_status,
  COUNT(*) as count,
  STRING_AGG(name, ', ' ORDER BY name) as wrestlers
FROM nc_roster
WHERE gender = 'Female'
GROUP BY bracket_status
ORDER BY 
  CASE bracket_status
    WHEN 'championship' THEN 1
    WHEN 'consolation' THEN 2
    WHEN 'active' THEN 3
    WHEN 'eliminated' THEN 4
  END;

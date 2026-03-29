-- Remove duplicate big win entries for Lorenzo Alston and Mac Johnson
-- Keep the more complete entries with state and round information

-- Remove Lorenzo Alston's duplicate (keep the one with state "WI" and round info)
DELETE FROM win_alerts
WHERE wrestler_name = 'Lorenzo Alston'
  AND weight_class = '157'
  AND opponent_name = 'D. Koch'
  AND opponent_seed = 6
  AND (opponent_state IS NULL OR opponent_state = '')
  AND (round IS NULL OR round = '');

-- Remove Mac Johnson's duplicate (keep the one with state "OH" and round info)
DELETE FROM win_alerts
WHERE wrestler_name = 'Mac Johnson'
  AND weight_class = '132'
  AND opponent_name = 'T. Ineman'
  AND opponent_seed = 31
  AND (opponent_state IS NULL OR opponent_state = '')
  AND (round IS NULL OR round = '');

-- Verify the cleanup
SELECT wrestler_name, weight_class, opponent_name, opponent_seed, opponent_state, round
FROM win_alerts
WHERE (wrestler_name = 'Lorenzo Alston' AND opponent_name LIKE '%Koch%')
   OR (wrestler_name IN ('Mac Johnson', 'M. Johnson') AND opponent_name LIKE '%Ineman%')
ORDER BY wrestler_name, opponent_name;

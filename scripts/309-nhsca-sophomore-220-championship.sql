-- =============================================================================
-- NHSCA Sophomore 220 lbs — CHAMPIONSHIP bracket only (from your bout sheet)
-- NC wrestlers: Brayton Greene, Caysun Harrison, Jackson Michael,
--               Aaron Ruiz-Angel, Garrett Young
--
-- If you already have consolation matches loaded, do NOT run the DELETE below;
-- instead delete only champ rounds or merge consi in a follow-up script.
--
-- Roster names must exist on nhsca_roster (Sophomore, 220). Adjust ILIKE clauses
-- if your stored names differ (e.g. Aaron Ruiz-Angel vs Aaron Ruiz-angel).
--
-- result MUST be 'win' | 'loss' (nhsca_matches_result_check in Supabase).
-- Double elimination: most eliminated kids end with 2 losses; 3 is rare. Loading
-- championship-only first will show 0–1 or 2–1 until consolation bouts are added.
-- =============================================================================

DELETE FROM nhsca_matches
WHERE classification = 'Sophomore'
  AND weight_class = '220';

-- -----------------------------------------------------------------------------
-- Brayton Greene — R32 L vs Codey Dean (GA)
-- -----------------------------------------------------------------------------
INSERT INTO nhsca_matches (
  nc_wrestler_id, nc_wrestler_name, opponent_name, opponent_state,
  weight_class, classification, result, win_type, nc_score, opponent_score,
  round, status, is_notable, opponent_seed
)
SELECT r.id, r.name, 'Codey Dean', 'GA', '220', 'Sophomore', 'loss', 'fall', 0, 3,
  'R32', 'completed', false, NULL
FROM nhsca_roster r
WHERE r.classification = 'Sophomore' AND r.weight_class = '220'
  AND (r.name ILIKE '%Brayton%Greene%' OR (r.name ILIKE '%Greene%' AND r.name ILIKE '%Mooresboro%'))
LIMIT 1;

-- -----------------------------------------------------------------------------
-- Caysun Harrison — R32 L vs Brannock Barlow (WV)
-- -----------------------------------------------------------------------------
INSERT INTO nhsca_matches (
  nc_wrestler_id, nc_wrestler_name, opponent_name, opponent_state,
  weight_class, classification, result, win_type, nc_score, opponent_score,
  round, status, is_notable, opponent_seed
)
SELECT r.id, r.name, 'Brannock Barlow', 'WV', '220', 'Sophomore', 'loss', 'tech_fall', 0, 16,
  'R32', 'completed', false, NULL
FROM nhsca_roster r
WHERE r.classification = 'Sophomore' AND r.weight_class = '220'
  AND (r.name ILIKE '%Caysun%Harrison%' OR (r.name ILIKE '%Harrison%' AND r.name ILIKE '%Conover%'))
LIMIT 1;

-- -----------------------------------------------------------------------------
-- Jackson Michael — R32 L vs Drew Austin (TN)
-- -----------------------------------------------------------------------------
INSERT INTO nhsca_matches (
  nc_wrestler_id, nc_wrestler_name, opponent_name, opponent_state,
  weight_class, classification, result, win_type, nc_score, opponent_score,
  round, status, is_notable, opponent_seed
)
SELECT r.id, r.name, 'Drew Austin', 'TN', '220', 'Sophomore', 'loss', 'fall', 0, 3,
  'R32', 'completed', false, NULL
FROM nhsca_roster r
WHERE r.classification = 'Sophomore' AND r.weight_class = '220'
  AND (r.name ILIKE '%Jackson%Michael%' OR (r.name ILIKE '%Michael%' AND r.name ILIKE '%Burlington%'))
LIMIT 1;

-- -----------------------------------------------------------------------------
-- Aaron Ruiz-Angel — R32 W, R16 W, QF L
-- -----------------------------------------------------------------------------
INSERT INTO nhsca_matches (
  nc_wrestler_id, nc_wrestler_name, opponent_name, opponent_state,
  weight_class, classification, result, win_type, nc_score, opponent_score,
  round, status, is_notable, opponent_seed
)
SELECT r.id, r.name, 'Aiden Clark', 'RI', '220', 'Sophomore', 'win', 'fall', 9, 2,
  'R32', 'completed', false, NULL
FROM nhsca_roster r
WHERE r.classification = 'Sophomore' AND r.weight_class = '220'
  AND r.name ILIKE '%Ruiz%Angel%'
LIMIT 1;

INSERT INTO nhsca_matches (
  nc_wrestler_id, nc_wrestler_name, opponent_name, opponent_state,
  weight_class, classification, result, win_type, nc_score, opponent_score,
  round, status, is_notable, opponent_seed
)
SELECT r.id, r.name, 'Oliver Ross', 'NY', '220', 'Sophomore', 'win', 'tech_fall', 15, 0,
  'R16', 'completed', false, NULL
FROM nhsca_roster r
WHERE r.classification = 'Sophomore' AND r.weight_class = '220'
  AND r.name ILIKE '%Ruiz%Angel%'
LIMIT 1;

INSERT INTO nhsca_matches (
  nc_wrestler_id, nc_wrestler_name, opponent_name, opponent_state,
  weight_class, classification, result, win_type, nc_score, opponent_score,
  round, status, is_notable, opponent_seed
)
SELECT r.id, r.name, 'Colton Bell', 'FL', '220', 'Sophomore', 'loss', 'tech_fall', 5, 21,
  'QF', 'completed', false, NULL
FROM nhsca_roster r
WHERE r.classification = 'Sophomore' AND r.weight_class = '220'
  AND r.name ILIKE '%Ruiz%Angel%'
LIMIT 1;

-- -----------------------------------------------------------------------------
-- Garrett Young — R32 L vs Koch; R16 W; QF W; SF L  (double-elim / sheet order)
-- -----------------------------------------------------------------------------
INSERT INTO nhsca_matches (
  nc_wrestler_id, nc_wrestler_name, opponent_name, opponent_state,
  weight_class, classification, result, win_type, nc_score, opponent_score,
  round, status, is_notable, opponent_seed
)
SELECT r.id, r.name, 'Hudson Koch', 'NV', '220', 'Sophomore', 'loss', 'fall', 2, 3,
  'R32', 'completed', false, NULL
FROM nhsca_roster r
WHERE r.classification = 'Sophomore' AND r.weight_class = '220'
  AND (r.name ILIKE '%Garrett%Young%' OR (r.name ILIKE '%Young%' AND r.name ILIKE '%Franklin%'))
LIMIT 1;

INSERT INTO nhsca_matches (
  nc_wrestler_id, nc_wrestler_name, opponent_name, opponent_state,
  weight_class, classification, result, win_type, nc_score, opponent_score,
  round, status, is_notable, opponent_seed
)
SELECT r.id, r.name, 'Connor Skidgell', 'ME', '220', 'Sophomore', 'win', 'fall', 3, 0,
  'R16', 'completed', false, NULL
FROM nhsca_roster r
WHERE r.classification = 'Sophomore' AND r.weight_class = '220'
  AND (r.name ILIKE '%Garrett%Young%' OR (r.name ILIKE '%Young%' AND r.name ILIKE '%Franklin%'))
LIMIT 1;

INSERT INTO nhsca_matches (
  nc_wrestler_id, nc_wrestler_name, opponent_name, opponent_state,
  weight_class, classification, result, win_type, nc_score, opponent_score,
  round, status, is_notable, opponent_seed
)
SELECT r.id, r.name, 'Levi Tucker', 'PA', '220', 'Sophomore', 'win', 'decision', 9, 6,
  'QF', 'completed', false, NULL
FROM nhsca_roster r
WHERE r.classification = 'Sophomore' AND r.weight_class = '220'
  AND (r.name ILIKE '%Garrett%Young%' OR (r.name ILIKE '%Young%' AND r.name ILIKE '%Franklin%'))
LIMIT 1;

INSERT INTO nhsca_matches (
  nc_wrestler_id, nc_wrestler_name, opponent_name, opponent_state,
  weight_class, classification, result, win_type, nc_score, opponent_score,
  round, status, is_notable, opponent_seed
)
SELECT r.id, r.name, 'Colton Bell', 'FL', '220', 'Sophomore', 'loss', 'fall', 0, 7,
  'SF', 'completed', false, NULL
FROM nhsca_roster r
WHERE r.classification = 'Sophomore' AND r.weight_class = '220'
  AND (r.name ILIKE '%Garrett%Young%' OR (r.name ILIKE '%Young%' AND r.name ILIKE '%Franklin%'))
LIMIT 1;

-- -----------------------------------------------------------------------------
-- Resync nhsca_roster wins / losses / bracket_status for Sophomore 220
-- -----------------------------------------------------------------------------
UPDATE nhsca_roster r
SET
  wins = (
    SELECT COUNT(*)::int FROM nhsca_matches m
    WHERE m.nc_wrestler_id = r.id
      AND m.classification = r.classification
      AND m.weight_class = r.weight_class
      AND m.result IN ('W', 'win')
  ),
  losses = (
    SELECT COUNT(*)::int FROM nhsca_matches m
    WHERE m.nc_wrestler_id = r.id
      AND m.classification = r.classification
      AND m.weight_class = r.weight_class
      AND m.result IN ('L', 'loss')
  ),
  bracket_status = CASE
    WHEN (
      SELECT COUNT(*) FROM nhsca_matches m
      WHERE m.nc_wrestler_id = r.id
        AND m.classification = r.classification
        AND m.weight_class = r.weight_class
        AND m.result IN ('L', 'loss')
    ) >= 2 THEN 'eliminated'
    ELSE 'active'
  END,
  updated_at = NOW()
WHERE r.classification = 'Sophomore'
  AND r.weight_class = '220';

-- -----------------------------------------------------------------------------
-- Tournament seeds 1–13 (Sophomore 220) — tag opponents + NC seed on roster
-- -----------------------------------------------------------------------------
UPDATE nhsca_roster
SET seed = 7, updated_at = NOW()
WHERE classification = 'Sophomore'
  AND weight_class = '220'
  AND name ILIKE '%Ruiz%Angel%';

UPDATE nhsca_matches SET opponent_seed = 1, updated_at = NOW()
WHERE classification = 'Sophomore' AND weight_class = '220'
  AND opponent_state = 'MT' AND opponent_name ILIKE '%Pallone%';

UPDATE nhsca_matches SET opponent_seed = 2, updated_at = NOW()
WHERE classification = 'Sophomore' AND weight_class = '220'
  AND opponent_state = 'NV' AND opponent_name ILIKE '%Koch%';

UPDATE nhsca_matches SET opponent_seed = 3, updated_at = NOW()
WHERE classification = 'Sophomore' AND weight_class = '220'
  AND opponent_state = 'FL' AND opponent_name ILIKE '%Bell%';

UPDATE nhsca_matches SET opponent_seed = 4, updated_at = NOW()
WHERE classification = 'Sophomore' AND weight_class = '220'
  AND opponent_state = 'FL' AND opponent_name ILIKE '%Chavis%';

UPDATE nhsca_matches SET opponent_seed = 5, updated_at = NOW()
WHERE classification = 'Sophomore' AND weight_class = '220'
  AND opponent_state = 'GA' AND opponent_name ILIKE '%Williford%';

UPDATE nhsca_matches SET opponent_seed = 6, updated_at = NOW()
WHERE classification = 'Sophomore' AND weight_class = '220'
  AND opponent_state = 'OH' AND opponent_name ILIKE '%Garno%';

-- #7 is Ruiz-Angel (NC); opponent_seed only on other wrestlers’ rows when they face him

UPDATE nhsca_matches SET opponent_seed = 8, updated_at = NOW()
WHERE classification = 'Sophomore' AND weight_class = '220'
  AND opponent_state = 'NY' AND opponent_name ILIKE '%Alessi%';

UPDATE nhsca_matches SET opponent_seed = 9, updated_at = NOW()
WHERE classification = 'Sophomore' AND weight_class = '220'
  AND opponent_state = 'FL' AND opponent_name ILIKE '%Ortiz%';

UPDATE nhsca_matches SET opponent_seed = 10, updated_at = NOW()
WHERE classification = 'Sophomore' AND weight_class = '220'
  AND opponent_state = 'WV' AND opponent_name ILIKE '%Barlow%';

UPDATE nhsca_matches SET opponent_seed = 11, updated_at = NOW()
WHERE classification = 'Sophomore' AND weight_class = '220'
  AND opponent_state = 'PA' AND opponent_name ILIKE '%Caris%';

UPDATE nhsca_matches SET opponent_seed = 12, updated_at = NOW()
WHERE classification = 'Sophomore' AND weight_class = '220'
  AND opponent_state = 'TN' AND opponent_name ILIKE '%Pulley%';

UPDATE nhsca_matches SET opponent_seed = 13, updated_at = NOW()
WHERE classification = 'Sophomore' AND weight_class = '220'
  AND opponent_state = 'MO' AND opponent_name ILIKE '%Long%';

-- Optional: verify
-- SELECT nc_wrestler_name, opponent_name, result, nc_score, opponent_score, round
-- FROM nhsca_matches WHERE classification = 'Sophomore' AND weight_class = '220'
-- ORDER BY nc_wrestler_name, round;

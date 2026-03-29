-- =============================================================================
-- NHSCA: clear matches → insert → resync roster → tag seeds
-- Replace WEIGHT_CLASS and CLASSIFICATION (search/replace) before running.
-- =============================================================================
-- nhsca_matches.result: use 'win' / 'loss' (matches DB check nhsca_matches_result_check).
-- The /nhsca UI also accepts legacy 'W' / 'L' when reading. status = 'completed' for dashboard.
-- =============================================================================

-- -----------------------------------------------------------------------------
-- 1) Clear matches for one weight
-- -----------------------------------------------------------------------------
DELETE FROM nhsca_matches
WHERE classification = 'Sophomore'   -- CLASSIFICATION
  AND weight_class = '195';           -- WEIGHT_CLASS

-- -----------------------------------------------------------------------------
-- 2) Insert matches (repeat; set nc_wrestler_id from nhsca_roster)
-- -----------------------------------------------------------------------------
-- Required columns used by /nhsca:
--   nc_wrestler_id, nc_wrestler_name, opponent_name, opponent_state,
--   weight_class, classification, result ('win' or 'loss'), win_type,
--   nc_score, opponent_score, round, status
--
-- INSERT INTO nhsca_matches (
--   nc_wrestler_id,
--   nc_wrestler_name,
--   opponent_name,
--   opponent_state,
--   weight_class,
--   classification,
--   result,
--   win_type,
--   nc_score,
--   opponent_score,
--   round,
--   status,
--   opponent_seed,
--   is_notable
-- ) VALUES (
--   '00000000-0000-0000-0000-000000000000'::uuid,  -- roster id
--   'First Last',                                   -- must match roster name
--   'Opponent Name',
--   'ST',
--   '195',
--   'Sophomore',
--   'win',
--   'DEC',
--   5,
--   2,
--   'R32',
--   'completed',
--   NULL,
--   false
-- );

-- -----------------------------------------------------------------------------
-- 3) Resync roster wins/losses from matches (by wrestler id)
-- -----------------------------------------------------------------------------
UPDATE nhsca_roster r
SET
  wins = (
    SELECT COUNT(*)::int
    FROM nhsca_matches m
    WHERE m.nc_wrestler_id = r.id
      AND m.classification = r.classification
      AND m.weight_class = r.weight_class
      AND m.result IN ('W', 'win')
  ),
  losses = (
    SELECT COUNT(*)::int
    FROM nhsca_matches m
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
  AND r.weight_class = '195';

-- furthest_consi_round: set manually or with your own logic from bracket rounds
-- (no single standard query unless you always populate m.round / m.bracket_side)

-- -----------------------------------------------------------------------------
-- 4) Tag tournament seeds on opponents (after you have the seed list)
-- Prefer ILIKE + state; see scripts/308-nhsca-sophomore-195-seeds.sql for 195 SO.
-- -----------------------------------------------------------------------------
-- UPDATE nhsca_matches
-- SET opponent_seed = 1, updated_at = NOW()
-- WHERE classification = 'Sophomore'
--   AND weight_class = '195'
--   AND opponent_state = 'OH'
--   AND opponent_name ILIKE '%Manley%';

-- -----------------------------------------------------------------------------
-- 5) Tag NC wrestler’s own tournament seed (if they are on the seed list)
-- -----------------------------------------------------------------------------
-- UPDATE nhsca_roster
-- SET seed = 6, updated_at = NOW()
-- WHERE classification = 'Sophomore'
--   AND weight_class = '195'
--   AND name ILIKE '%LastName%';

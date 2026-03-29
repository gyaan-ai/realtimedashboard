-- Update Liam Myles' 2024 record to show 2-2
-- He competed in 2024 with 2 wins and 2 losses

-- First, check if Liam Myles has a 2024 record
DO $$
DECLARE
  liam_2024_id uuid;
  liam_roster_id uuid;
BEGIN
  -- Get Liam's roster ID
  SELECT id INTO liam_roster_id
  FROM nc_roster
  WHERE name ILIKE '%liam%myles%'
  LIMIT 1;

  IF liam_roster_id IS NULL THEN
    RAISE NOTICE 'Liam Myles not found in nc_roster';
    RETURN;
  END IF;

  -- Check if he has a 2024 record
  SELECT roster_2024_id INTO liam_2024_id
  FROM nc_roster
  WHERE id = liam_roster_id;

  -- Removed full_name from INSERT since it's a generated column
  -- If no 2024 record exists, create one
  IF liam_2024_id IS NULL THEN
    INSERT INTO nc_roster_2024 (
      first_name,
      last_name,
      weight_class,
      wins,
      losses,
      school,
      class
    ) VALUES (
      'Liam',
      'Myles',
      '106',
      2,
      2,
      'Whispering Pines',
      '2025'
    )
    RETURNING id INTO liam_2024_id;

    -- Link the 2024 record to the roster
    UPDATE nc_roster
    SET roster_2024_id = liam_2024_id
    WHERE id = liam_roster_id;

    RAISE NOTICE 'Created 2024 record for Liam Myles with 2-2 record';
  ELSE
    -- Update existing 2024 record
    UPDATE nc_roster_2024
    SET 
      wins = 2,
      losses = 2
    WHERE id = liam_2024_id;

    RAISE NOTICE 'Updated Liam Myles 2024 record to 2-2';
  END IF;
END $$;

-- Verify the update
SELECT 
  r.name,
  r.weight_class,
  r2024.wins as "2024_wins",
  r2024.losses as "2024_losses"
FROM nc_roster r
LEFT JOIN nc_roster_2024 r2024 ON r.roster_2024_id = r2024.id
WHERE r.name ILIKE '%liam%myles%';

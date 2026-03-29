DO $$
BEGIN
  -- Add match 1: WIN vs Gregory Harkey
  IF NOT EXISTS (
    SELECT 1 FROM live_matches 
    WHERE nc_wrestler_name = 'Bentley Sly' 
    AND opponent_name = 'Gregory Harkey'
  ) THEN
    INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, result, win_type, nc_score, opponent_score, round, status)
    VALUES ('Bentley Sly', 'Gregory Harkey', 'VA', '150', 'W', 'F', NULL, NULL, 'Round of 64', 'completed');
  END IF;

  -- Add match 2: WIN vs Gunnar Gossett
  IF NOT EXISTS (
    SELECT 1 FROM live_matches 
    WHERE nc_wrestler_name = 'Bentley Sly' 
    AND opponent_name = 'Gunnar Gossett'
  ) THEN
    INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, result, win_type, nc_score, opponent_score, round, status)
    VALUES ('Bentley Sly', 'Gunnar Gossett', 'GA', '150', 'W', 'F', NULL, NULL, 'Round of 32', 'completed');
  END IF;

  -- Add match 3: WIN vs Chance Ruble
  IF NOT EXISTS (
    SELECT 1 FROM live_matches 
    WHERE nc_wrestler_name = 'Bentley Sly' 
    AND opponent_name = 'Chance Ruble'
  ) THEN
    INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, result, win_type, nc_score, opponent_score, round, status)
    VALUES ('Bentley Sly', 'Chance Ruble', 'VA', '150', 'W', 'DEC', 5, 2, 'Round of 16', 'completed');
  END IF;

  -- Add match 4: WIN vs Brooklyn Pickett
  IF NOT EXISTS (
    SELECT 1 FROM live_matches 
    WHERE nc_wrestler_name = 'Bentley Sly' 
    AND opponent_name = 'Brooklyn Pickett'
  ) THEN
    INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, result, win_type, nc_score, opponent_score, round, status)
    VALUES ('Bentley Sly', 'Brooklyn Pickett', 'GA', '150', 'W', 'DEC', 7, 1, 'Quarter-Finals', 'completed');
  END IF;

  -- Add match 5: LOSS vs Joseph Joyce
  IF NOT EXISTS (
    SELECT 1 FROM live_matches 
    WHERE nc_wrestler_name = 'Bentley Sly' 
    AND opponent_name = 'Joseph Joyce'
  ) THEN
    INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, result, win_type, nc_score, opponent_score, round, status)
    VALUES ('Bentley Sly', 'Joseph Joyce', 'PA', '150', 'L', 'DEC', 2, 3, 'Semi-Finals', 'completed');
  END IF;

  -- Add match 6: WIN vs Dominic Wilson
  IF NOT EXISTS (
    SELECT 1 FROM live_matches 
    WHERE nc_wrestler_name = 'Bentley Sly' 
    AND opponent_name = 'Dominic Wilson'
  ) THEN
    INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, result, win_type, nc_score, opponent_score, round, status)
    VALUES ('Bentley Sly', 'Dominic Wilson', 'PA', '150', 'W', 'F', NULL, NULL, 'Consi of 8', 'completed');
  END IF;

  -- Add match 7: WIN vs Colin Rutlin
  IF NOT EXISTS (
    SELECT 1 FROM live_matches 
    WHERE nc_wrestler_name = 'Bentley Sly' 
    AND opponent_name = 'Colin Rutlin'
  ) THEN
    INSERT INTO live_matches (nc_wrestler_name, opponent_name, opponent_state, weight_class, result, win_type, nc_score, opponent_score, round, status)
    VALUES ('Bentley Sly', 'Colin Rutlin', 'PA', '150', 'W', 'DEC', 3, 1, 'Consi of 4', 'completed');
  END IF;

  -- Update Bentley's record
  UPDATE nc_roster
  SET wins = 7, losses = 1, bracket_status = 'active'
  WHERE name = 'Bentley Sly' AND weight_class = '150';

END $$;

-- Show final result
SELECT name, weight_class, wins, losses, bracket_status
FROM nc_roster
WHERE name = 'Bentley Sly';

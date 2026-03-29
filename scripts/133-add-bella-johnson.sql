-- Add Bella Johnson to NC roster (95 lbs women)
INSERT INTO nc_roster (name, weight_class, wins, losses, bracket_status, gender)
VALUES ('Bella Johnson', '95', 0, 1, 'active', 'Female');

-- Add her first match (loss to Lily Enos)
INSERT INTO live_matches (
  nc_wrestler_name,
  weight_class,
  result,
  win_type,
  opponent_name,
  opponent_state,
  nc_score,
  opponent_score
)
VALUES (
  'Bella Johnson',
  '95',
  'loss',
  'DEC',
  'Lily Enos',
  'IL',
  2,
  12
);

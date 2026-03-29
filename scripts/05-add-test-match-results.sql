-- Add test match results to see the ticker in action
-- These are sample results to test the ticker functionality

INSERT INTO live_matches (
  nc_wrestler_name,
  opponent_name,
  weight_class,
  round,
  status,
  nc_score,
  opponent_score,
  result,
  win_type,
  is_notable,
  created_at
) VALUES
('Zack Knott', 'John Smith', '285', 'Round 1', 'completed', 7, 3, 'win', 'DEC', false, NOW() - INTERVAL '5 minutes'),
('Keyshon Morrison', 'Mike Johnson', '215', 'Round 1', 'completed', 12, 4, 'win', 'MD', true, NOW() - INTERVAL '10 minutes'),
('Gavin Lopez', 'Tom Wilson', '215', 'Round 1', 'completed', 3, 5, 'loss', 'DEC', false, NOW() - INTERVAL '15 minutes'),
('Cael Dunn', 'Steve Brown', '215', 'Round 1', 'completed', 18, 3, 'win', 'TF', true, NOW() - INTERVAL '20 minutes'),
('Sam Harper', 'David Lee', '190', 'Round 1', 'completed', 8, 1, 'win', 'MD', false, NOW() - INTERVAL '25 minutes');

-- Verify the test data was added
SELECT COUNT(*) as test_matches_added FROM live_matches WHERE status = 'completed';

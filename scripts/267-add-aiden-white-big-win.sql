-- Add Aiden White's missing big win over #26 Marcus Heck at 132 lbs

INSERT INTO win_alerts (wrestler_name, opponent_name, opponent_seed, opponent_state, weight_class, win_type, score, round, bout_number, is_seeded_win, gender, created_at)
VALUES ('Aiden White', 'Marcus Heck', 26, 'PA', '132', 'Fall', 'at 6:30', 'Unknown round', NULL, true, 'Male', NOW())
ON CONFLICT DO NOTHING;

-- Verify the win was added
SELECT * FROM win_alerts 
WHERE wrestler_name = 'Aiden White' 
AND opponent_name = 'Marcus Heck'
ORDER BY created_at DESC;

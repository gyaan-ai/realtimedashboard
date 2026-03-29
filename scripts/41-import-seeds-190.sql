-- Import Super 32 2025 Seeds - 190 lbs only
DELETE FROM seeded_wrestlers WHERE weight_class = '190';

INSERT INTO seeded_wrestlers (first_name, last_name, seed, weight_class, school, state, is_nc) VALUES
('L.', 'Ricketts', 1, '190', 'Unknown', 'KY', false),
('J.', 'Mastny', 2, '190', 'Unknown', 'IL', false),
('R.', 'Wilder', 3, '190', 'Unknown', 'GA', false),
('L.', 'Holman', 4, '190', 'Unknown', 'UT', false),
('W.', 'Ward', 5, '190', 'Unknown', 'MN', false),
('M.', 'White', 6, '190', 'Unknown', 'IN', false),
('D.', 'Downes', 7, '190', 'Unknown', 'NY', false),
('A.', 'Reyes', 8, '190', 'Unknown', 'NJ', false),
('M.', 'Hutcherson', 9, '190', 'Unknown', 'PA', false),
('T.', 'Craig', 10, '190', 'Unknown', 'MO', false),
('K.', 'Gallo', 11, '190', 'Unknown', 'FL', false),
('S.', 'Kenning', 12, '190', 'Unknown', 'MN', false),
('C.', 'Vannest', 13, '190', 'Unknown', 'CA', false),
('J.', 'Smith', 14, '190', 'Unknown', 'NE', false),
('S.', 'Howard', 15, '190', 'Unknown', 'IN', false),
('R.', 'Johnson', 16, '190', 'Unknown', 'NE', false),
('C.', 'Krueger', 17, '190', 'Unknown', 'MI', false),
('H.', 'Snyder', 18, '190', 'Unknown', 'PA', false),
('M.', 'Savidan', 19, '190', 'Unknown', 'CA', false),
('T.', 'Forsyth', 20, '190', 'Unknown', 'KS', false),
('M.', 'Spielman', 21, '190', 'Unknown', 'PA', false),
('J.', 'Heeg', 22, '190', 'Unknown', 'IL', false),
('J.', 'Simpson', 23, '190', 'Unknown', 'NJ', false),
('E.', 'Hawes', 24, '190', 'Unknown', 'UT', false),
('H.', 'Hoiness', 25, '190', 'Unknown', 'MT', false),
('D.', 'Kohn', 26, '190', 'Unknown', 'VA', false),
('I.', 'Zaky', 27, '190', 'Unknown', 'VA', false);

-- Verify import
SELECT weight_class, COUNT(*) as total_seeds
FROM seeded_wrestlers
WHERE weight_class = '190'
GROUP BY weight_class;

SELECT * FROM seeded_wrestlers WHERE weight_class = '190' ORDER BY seed;

-- Import Super 32 2025 Seeds - 113 lbs only
DELETE FROM seeded_wrestlers WHERE weight_class = '113';

INSERT INTO seeded_wrestlers (first_name, last_name, seed, weight_class, school, state, is_nc) VALUES
('S.', 'Kenny', 1, '113', 'Unknown', 'NJ', false),
('C.', 'Karenbauer', 2, '113', 'Unknown', 'PA', false),
('K.', 'Bassett', 3, '113', 'Unknown', 'PA', false),
('B.', 'Wenrich', 4, '113', 'Unknown', 'PA', false),
('C.', 'Clarke', 5, '113', 'Unknown', 'GA', false),
('L.', 'Davis', 6, '113', 'Unknown', 'FL', false),
('B.', 'Bickerton', 7, '113', 'Unknown', 'OH', false),
('A.', 'Garza', 8, '113', 'Unknown', 'CA', false),
('C.', 'Noble', 9, '113', 'Unknown', 'IL', false),
('J.', 'Walker', 10, '113', 'Unknown', 'OH', false),
('T.', 'Silva', 11, '113', 'Unknown', 'CA', false),
('B.', 'Lotier', 12, '113', 'Unknown', 'PA', false),
('T.', 'Ducking', 13, '113', 'Unknown', 'IN', false),
('T.', 'Mills', 14, '113', 'Unknown', 'GA', false),
('O.', 'Gauna', 15, '113', 'Unknown', 'KS', false),
('L.', 'McEwen', 16, '113', 'Unknown', 'WA', false),
('J.', 'Vang', 17, '113', 'Unknown', 'CA', false),
('A.', 'Brown', 18, '113', 'Unknown', 'MO', false),
('J.', 'Shipley', 19, '113', 'Unknown', 'TX', false),
('G.', 'Benyo', 20, '113', 'Unknown', 'PA', false),
('N.', 'Verduzco', 21, '113', 'Unknown', 'IN', false),
('J.', 'Woodall', 22, '113', 'Unknown', 'MA', false),
('S.', 'Joyce', 23, '113', 'Unknown', 'NJ', false),
('D.', 'Nieuwenhuis', 24, '113', 'Unknown', 'MI', false);

-- Verify import
SELECT weight_class, COUNT(*) as total_seeds
FROM seeded_wrestlers
WHERE weight_class = '113'
GROUP BY weight_class;

SELECT * FROM seeded_wrestlers WHERE weight_class = '113' ORDER BY seed;

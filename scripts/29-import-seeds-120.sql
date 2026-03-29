-- Import Super 32 2025 Seeds - 120 lbs only
DELETE FROM seeded_wrestlers WHERE weight_class = '120';

-- Updated with complete 29 seeds for 120 lbs
INSERT INTO seeded_wrestlers (first_name, last_name, seed, weight_class, school, state, is_nc) VALUES
('R.', 'Zinkin', 1, '120', 'Unknown', 'CA', false),
('M.', 'Jakob', 2, '120', 'Unknown', 'TN', false),
('A.', 'Rozas', 3, '120', 'Unknown', 'LA', false),
('J.', 'McGinty', 4, '120', 'Unknown', 'NJ', false),
('B.', 'Rothermel', 5, '120', 'Unknown', 'PA', false),
('D.', 'Siboman', 6, '120', 'Unknown', 'NY', false),
('D.', 'VomBaur', 7, '120', 'Unknown', 'CO', false),
('A.', 'Dodd', 8, '120', 'Unknown', 'OH', false),
('J.', 'Tovar', 9, '120', 'Unknown', 'FL', false),
('A.', 'Bickerton', 10, '120', 'Unknown', 'OH', false),
('A.', 'Pierce', 11, '120', 'Unknown', 'IA', false),
('S.', 'Wolford', 12, '120', 'Unknown', 'PA', false),
('C.', 'Vandermark', 13, '120', 'Unknown', 'IA', false),
('T.', 'Friederichs', 14, '120', 'Unknown', 'MN', false),
('I.', 'Chavez', 15, '120', 'Unknown', 'TX', false),
('D.', 'Hill', 16, '120', 'Unknown', 'AL', false),
('J.', 'Rios', 17, '120', 'Unknown', 'MA', false),
('J.', 'Burke', 18, '120', 'Unknown', 'NJ', false),
('C.', 'Bell', 19, '120', 'Unknown', 'IN', false),
('J.', 'Friederichs', 20, '120', 'Unknown', 'MN', false),
('V.', 'Luttrell', 21, '120', 'Unknown', 'NM', false),
('M.', 'Bautista', 22, '120', 'Unknown', 'NJ', false),
('C.', 'Chunko', 23, '120', 'Unknown', 'PA', false),
('C.', 'Caniglia', 24, '120', 'Unknown', 'NE', false),
('P.', 'Schoettle', 25, '120', 'Unknown', 'IN', false),
('L.', 'Martin', 26, '120', 'Unknown', 'MI', false),
('J.', 'Carver', 27, '120', 'Unknown', 'IN', false),
('J.', 'Benyo', 28, '120', 'Unknown', 'PA', false),
('C.', 'Bridge', 29, '120', 'Unknown', 'IN', false);

-- Verify import
SELECT weight_class, COUNT(*) as total_seeds
FROM seeded_wrestlers
WHERE weight_class = '120'
GROUP BY weight_class;

SELECT * FROM seeded_wrestlers WHERE weight_class = '120' ORDER BY seed;

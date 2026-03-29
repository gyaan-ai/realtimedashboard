-- Import Super 32 2025 Seeds - 126 lbs only
DELETE FROM seeded_wrestlers WHERE weight_class = '126';

INSERT INTO seeded_wrestlers (first_name, last_name, seed, weight_class, school, state, is_nc) VALUES
('A.', 'Mills III', 1, '126', 'Unknown', 'GA', false),
('I.', 'Villasenor', 2, '126', 'Unknown', 'OK', false),
('D.', 'Deputy', 3, '126', 'Unknown', 'PA', false),
('J.', 'Uhorchuk', 4, '126', 'Unknown', 'TN', false),
('M.', 'Ruiz', 5, '126', 'Unknown', 'TX', false),
('S.', 'Willcox', 6, '126', 'Unknown', 'CA', false),
('M.', 'Hernandez', 7, '126', 'Unknown', 'MN', false),
('K.', 'Larkin', 8, '126', 'Unknown', 'AZ', false),
('Z.', 'Ornelas', 9, '126', 'Unknown', 'NE', false),
('S.', 'Sidhu', 10, '126', 'Unknown', 'CA', false),
('J.', 'Lane', 11, '126', 'Unknown', 'TN', false),
('P.', 'Ruiz', 12, '126', 'Unknown', 'CA', false),
('L.', 'Bosh', 13, '126', 'Unknown', 'UT', false),
('I.', 'Novod', 14, '126', 'Unknown', 'MA', false),
('B.', 'Weaver', 15, '126', 'Unknown', 'PA', false),
('D.', 'Barr', 16, '126', 'Unknown', 'PA', false),
('C.', 'Caines', 17, '126', 'Unknown', 'PA', false),
('E.', 'Albanese', 18, '126', 'Unknown', 'PA', false),
('A.', 'Coronado', 19, '126', 'Unknown', 'NV', false),
('M.', 'Hay', 20, '126', 'Unknown', 'WI', false),
('R.', 'Totten', 21, '126', 'Unknown', 'MI', false),
('P.', 'Terranova', 22, '126', 'Unknown', 'NJ', false),
('B.', 'Wagner', 23, '126', 'Unknown', 'PA', false),
('G.', 'Spurgeon', 24, '126', 'Unknown', 'IA', false),
('E.', 'Collick', 25, '126', 'Unknown', 'MD', false);

-- Verify import
SELECT weight_class, COUNT(*) as total_seeds
FROM seeded_wrestlers
WHERE weight_class = '126'
GROUP BY weight_class;

SELECT * FROM seeded_wrestlers WHERE weight_class = '126' ORDER BY seed;

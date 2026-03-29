DELETE FROM seeded_wrestlers WHERE weight_class = '215';

INSERT INTO seeded_wrestlers (first_name, last_name, seed, weight_class, school, state, is_nc) VALUES
('C.', 'Roscosky', 1, '215', 'Unknown', 'PA', false),
('K.', 'Fluckiger', 2, '215', 'Unknown', 'AZ', false),
('R.', 'An', 3, '215', 'Unknown', 'GA', false),
('A.', 'Cooley', 4, '215', 'Unknown', 'TX', false),
('D.', 'Moylan', 5, '215', 'Unknown', 'CA', false),
('S.', 'Davis', 6, '215', 'Unknown', 'NV', false),
('P.', 'Mocco', 7, '215', 'Unknown', 'FL', false),
('B.', 'Pallone', 8, '215', 'Unknown', 'MT', false),
('C.', 'Salas', 9, '215', 'Unknown', 'IN', false),
('Z.', 'Caldwell', 10, '215', 'Unknown', 'NY', false),
('C.', 'Brown', 11, '215', 'Unknown', 'MO', false),
('K.', 'Hoare', 12, '215', 'Unknown', 'PA', false),
('D.', 'Bechtold', 13, '215', 'Unknown', 'PA', false),
('C.', 'Dunn', 14, '215', 'Unknown', 'NC', true),
('H.', 'Koch', 15, '215', 'Unknown', 'NV', false),
('T.', 'Palumbo', 16, '215', 'Unknown', 'NJ', false),
('J.', 'Chavis', 17, '215', 'Unknown', 'FL', false);

-- Verify import
SELECT weight_class, COUNT(*) as total_seeds, COUNT(*) FILTER (WHERE is_nc = true) as nc_seeds
FROM seeded_wrestlers
WHERE weight_class = '215'
GROUP BY weight_class;

SELECT * FROM seeded_wrestlers WHERE weight_class = '215' ORDER BY seed;

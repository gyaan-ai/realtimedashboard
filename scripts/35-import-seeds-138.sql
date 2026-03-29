-- Import Super 32 2025 Seeds - 138 lbs only
DELETE FROM seeded_wrestlers WHERE weight_class = '138';

INSERT INTO seeded_wrestlers (first_name, last_name, seed, weight_class, school, state, is_nc) VALUES
('T.', 'Dekraker', 1, '138', 'Unknown', 'FL', false),
('S.', 'Herring', 2, '138', 'Unknown', 'PA', false),
('G.', 'Mangano', 3, '138', 'Unknown', 'NY', false),
('D.', 'Anderson', 4, '138', 'Unknown', 'AZ', false),
('C.', 'Baum', 5, '138', 'Unknown', 'PA', false),
('B.', 'Reynolds', 6, '138', 'Unknown', 'IN', false),
('J.', 'Solis', 7, '138', 'Unknown', 'FL', false),
('D.', 'Youngblut', 8, '138', 'Unknown', 'IA', false),
('K.', 'Meink', 9, '138', 'Unknown', 'NE', false),
('J.', 'Stewart', 10, '138', 'Unknown', 'AL', false),
('G.', 'Schinina', 11, '138', 'Unknown', 'NJ', false),
('C.', 'Borge', 12, '138', 'Unknown', 'MO', false),
('V.', 'Popadiuc', 13, '138', 'Unknown', 'NM', false),
('A.', 'Ellis', 14, '138', 'Unknown', 'UT', false),
('Y.', 'Soto-Rivera', 15, '138', 'Unknown', 'IA', false),
('E.', 'Stanley', 16, '138', 'Unknown', 'IN', false),
('A.', 'Herndon', 17, '138', 'Unknown', 'PA', false),
('K.', 'Vielma', 18, '138', 'Unknown', 'PA', false),
('J.', 'Beauvais', 19, '138', 'Unknown', 'AZ', false),
('B.', 'Abbey', 20, '138', 'Unknown', 'MI', false),
('K.', 'Luif', 21, '138', 'Unknown', 'IL', false),
('J.', 'Duque', 22, '138', 'Unknown', 'NJ', false),
('B.', 'Boyer', 23, '138', 'Unknown', 'PA', false),
('B.', 'Johnson', 24, '138', 'Unknown', 'KS', false);

-- Verify import
SELECT weight_class, COUNT(*) as total_seeds
FROM seeded_wrestlers
WHERE weight_class = '138'
GROUP BY weight_class;

SELECT * FROM seeded_wrestlers WHERE weight_class = '138' ORDER BY seed;

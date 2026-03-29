-- Import Super 32 2025 Seeds - 132 lbs only
DELETE FROM seeded_wrestlers WHERE weight_class = '132';

INSERT INTO seeded_wrestlers (first_name, last_name, seed, weight_class, school, state, is_nc) VALUES
('M.', 'Mendoza', 1, '132', 'Unknown', 'CA', false),
('I.', 'Borge', 2, '132', 'Unknown', 'MO', false),
('F.', 'Bachmann', 3, '132', 'Unknown', 'PA', false),
('D.', 'Corbin', 4, '132', 'Unknown', 'PA', false),
('S.', 'Hicks', 5, '132', 'Unknown', 'CA', false),
('J.', 'Zuniga', 6, '132', 'Unknown', 'WA', false),
('V.', 'Jasinski', 7, '132', 'Unknown', 'IL', false),
('S.', 'Regan', 8, '132', 'Unknown', 'SC', false),
('A.', 'Haley', 9, '132', 'Unknown', 'NY', false),
('C.', 'Quintanilla', 10, '132', 'Unknown', 'WA', false),
('C.', 'Huerta', 11, '132', 'Unknown', 'CA', false),
('N.', 'Rioux', 12, '132', 'Unknown', 'IN', false),
('A.', 'DiAndrea', 13, '132', 'Unknown', 'NJ', false),
('A.', 'Cejudo Jr.', 14, '132', 'Unknown', 'AZ', false),
('G.', 'Landers', 15, '132', 'Unknown', 'IA', false),
('D.', 'Clarke', 16, '132', 'Unknown', 'GA', false),
('M.', 'Carlson', 17, '132', 'Unknown', 'UT', false),
('B.', 'Agcaoili', 18, '132', 'Unknown', 'NV', false),
('S.', 'Myers', 19, '132', 'Unknown', 'WV', false),
('E.', 'Casula', 20, '132', 'Unknown', 'OK', false),
('A.', 'Ortiz', 21, '132', 'Unknown', 'FL', false),
('K.', 'Muyleart', 22, '132', 'Unknown', 'PA', false),
('N.', 'Attisano', 23, '132', 'Unknown', 'OH', false),
('W.', 'Lees', 24, '132', 'Unknown', 'MI', false),
('Y.', 'Morales', 25, '132', 'Unknown', 'FL', false),
('M.', 'Heck', 26, '132', 'Unknown', 'PA', false),
('M.', 'Cumbee', 27, '132', 'Unknown', 'IL', false),
('A.', 'Boni', 28, '132', 'Unknown', 'PA', false),
('T.', 'Guenot', 29, '132', 'Unknown', 'PA', false),
('S.', 'Borrometi', 30, '132', 'Unknown', 'NJ', false),
('T.', 'Ineman', 31, '132', 'Unknown', 'OH', false),
('L.', 'Gallegos', 32, '132', 'Unknown', 'NM', false),
('M.', 'Goelz', 33, '132', 'Unknown', 'IN', false);

-- Verify import
SELECT weight_class, COUNT(*) as total_seeds
FROM seeded_wrestlers
WHERE weight_class = '132'
GROUP BY weight_class;

SELECT * FROM seeded_wrestlers WHERE weight_class = '132' ORDER BY seed;

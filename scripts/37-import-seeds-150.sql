DELETE FROM seeded_wrestlers WHERE weight_class = '150';

INSERT INTO seeded_wrestlers (first_name, last_name, seed, weight_class, school, state, is_nc) VALUES
('B.', 'Bassett', 1, '150', 'Unknown', 'PA', false),
('M.', 'Turi', 2, '150', 'Unknown', 'PA', false),
('J.', 'Joyce', 3, '150', 'Unknown', 'RI', false),
('R.', 'Cassioppi', 4, '150', 'Unknown', 'IL', false),
('D.', 'Parrow', 5, '150', 'Unknown', 'MN', false),
('D.', 'Wilson', 6, '150', 'Unknown', 'TX', false),
('C.', 'Desena', 7, '150', 'Unknown', 'FL', false),
('J.', 'Jesuroga', 8, '150', 'Unknown', 'IA', false),
('B.', 'Hand', 9, '150', 'Unknown', 'VA', false),
('T.', 'Gibbs', 10, '150', 'Unknown', 'IN', false),
('M.', 'Petersen', 11, '150', 'Unknown', 'NE', false),
('C.', 'Rutlin', 12, '150', 'Unknown', 'MO', false),
('J.', 'Dube', 13, '150', 'Unknown', 'PA', false),
('B.', 'Sly', 14, '150', 'Unknown', 'NC', true),
('M.', 'Crosson', 15, '150', 'Unknown', 'IA', false),
('J.', 'Weller', 16, '150', 'Unknown', 'NJ', false),
('H.', 'Hohman', 17, '150', 'Unknown', 'PA', false),
('T.', 'Cardenas', 18, '150', 'Unknown', 'AZ', false),
('C.', 'Ruble', 19, '150', 'Unknown', 'MO', false),
('X.', 'Chavez', 20, '150', 'Unknown', 'AZ', false),
('B.', 'Pickett', 21, '150', 'Unknown', 'MD', false),
('A.', 'Williams', 22, '150', 'Unknown', 'FL', false),
('Z.', 'Leitzel', 23, '150', 'Unknown', 'MD', false),
('A.', 'Hobson', 24, '150', 'Unknown', 'IL', false),
('G.', 'Torosian', 25, '150', 'Unknown', 'CA', false),
('D.', 'Way', 26, '150', 'Unknown', 'WV', false),
('I.', 'Acosta', 27, '150', 'Unknown', 'WA', false),
('J.', 'Butler', 28, '150', 'Unknown', 'PA', false),
('B.', 'James', 29, '150', 'Unknown', 'OH', false);

-- Verify import
SELECT weight_class, COUNT(*) as total_seeds, COUNT(*) FILTER (WHERE is_nc = true) as nc_seeds
FROM seeded_wrestlers
WHERE weight_class = '150'
GROUP BY weight_class;

SELECT * FROM seeded_wrestlers WHERE weight_class = '150' ORDER BY seed;

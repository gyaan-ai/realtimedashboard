DELETE FROM seeded_wrestlers WHERE weight_class = '285';

INSERT INTO seeded_wrestlers (first_name, last_name, seed, weight_class, school, state, is_nc) VALUES
('M.', 'Mocco', 1, '285', 'Unknown', 'FL', false),
('K.', 'Hazelett', 2, '285', 'Unknown', 'IN', false),
('P.', 'Wagner', 3, '285', 'Unknown', 'NE', false),
('C.', 'Leisgang', 4, '285', 'Unknown', 'WI', false),
('L.', 'Tollison', 5, '285', 'Unknown', 'MI', false),
('J.', 'Hartleroad', 6, '285', 'Unknown', 'IN', false),
('I.', 'Taylor', 7, '285', 'Unknown', 'PA', false),
('Z.', 'Candelaria', 8, '285', 'Unknown', 'AZ', false),
('E.', 'Schunke', 9, '285', 'Unknown', 'SD', false),
('R.', 'Molenda', 10, '285', 'Unknown', 'OK', false),
('L.', 'Day', 11, '285', 'Unknown', 'CO', false),
('T.', 'Ceja', 12, '285', 'Unknown', 'CA', false);

-- Verify import
SELECT weight_class, COUNT(*) as total_seeds
FROM seeded_wrestlers
WHERE weight_class = '285'
GROUP BY weight_class;

SELECT * FROM seeded_wrestlers WHERE weight_class = '285' ORDER BY seed;

DELETE FROM seeded_wrestlers WHERE weight_class = '165';

INSERT INTO seeded_wrestlers (first_name, last_name, seed, weight_class, school, state, is_nc) VALUES
('M.', 'Miller', 1, '165', 'Unknown', 'PA', false),
('M.', 'Dhabolt', 2, '165', 'Unknown', 'IA', false),
('L.', 'Boe', 3, '165', 'Unknown', 'FL', false),
('D.', 'Perez', 4, '165', 'Unknown', 'RI', false),
('N.', 'Nafshi', 5, '165', 'Unknown', 'FL', false),
('M.', 'Fortier', 6, '165', 'Unknown', 'WV', false),
('J.', 'Culp', 7, '165', 'Unknown', 'SC', false),
('L.', 'Crook', 8, '165', 'Unknown', 'WI', false),
('J.', 'Smith', 9, '165', 'Unknown', 'PA', false),
('K.', 'Walters', 10, '165', 'Unknown', 'MN', false),
('A.', 'Waltenbaugh', 11, '165', 'Unknown', 'PA', false),
('M.', 'Horwat', 12, '165', 'Unknown', 'PA', false),
('S.', 'Meyers', 13, '165', 'Unknown', 'TX', false),
('A.', 'Smith', 14, '165', 'Unknown', 'AR', false),
('E.', 'Kammerud', 15, '165', 'Unknown', 'WI', false),
('Z.', 'Gerlach', 16, '165', 'Unknown', 'AK', false),
('M.', 'Speece', 17, '165', 'Unknown', 'PA', false),
('T.', 'Schechterly', 18, '165', 'Unknown', 'PA', false),
('J.', 'Piparo', 19, '165', 'Unknown', 'NJ', false),
('J.', 'Rheaume', 20, '165', 'Unknown', 'GA', false),
('S.', 'Wagner', 21, '165', 'Unknown', 'PA', false),
('S.', 'Almedina', 22, '165', 'Unknown', 'PA', false);

SELECT weight_class, COUNT(*) as total_seeds
FROM seeded_wrestlers
WHERE weight_class = '165'
GROUP BY weight_class;

SELECT * FROM seeded_wrestlers WHERE weight_class = '165' ORDER BY seed;

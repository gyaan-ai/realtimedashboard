DELETE FROM seeded_wrestlers WHERE weight_class = '144';

INSERT INTO seeded_wrestlers (first_name, last_name, seed, weight_class, school, state, is_nc) VALUES
('B.', 'Harer', 1, '144', 'Unknown', 'PA', false),
('C.', 'Shepherd', 2, '144', 'Unknown', 'IN', false),
('J.', 'Toscano', 3, '144', 'Unknown', 'CA', false),
('A.', 'Kikiniou', 4, '144', 'Unknown', 'CA', false),
('M.', 'Romero', 5, '144', 'Unknown', 'CA', false),
('I.', 'Arias', 6, '144', 'Unknown', 'CA', false),
('G.', 'Fuchs', 7, '144', 'Unknown', 'MI', false),
('T.', 'Traves', 8, '144', 'Unknown', 'VA', false),
('T.', 'Verrette', 9, '144', 'Unknown', 'OK', false),
('D.', 'Barrows', 10, '144', 'Unknown', 'CO', false),
('A.', 'DePaul', 11, '144', 'Unknown', 'NJ', false),
('P.', 'Hornsby', 12, '144', 'Unknown', 'IN', false),
('H.', 'Stevens', 13, '144', 'Unknown', 'WI', false),
('G.', 'Lohr', 14, '144', 'Unknown', 'SD', false),
('L.', 'Robideau', 15, '144', 'Unknown', 'MN', false),
('C.', 'Jelle', 16, '144', 'Unknown', 'MN', false),
('G.', 'Dennis', 17, '144', 'Unknown', 'KY', false),
('L.', 'Shaffer', 18, '144', 'Unknown', 'NY', false),
('G.', 'Gonzalez', 19, '144', 'Unknown', 'NJ', false),
('L.', 'Milsaps', 20, '144', 'Unknown', 'TX', false),
('D.', 'Hooiman', 21, '144', 'Unknown', 'NV', false),
('S.', 'McKissick-Staley', 22, '144', 'Unknown', 'NY', false),
('M.', 'McDermott', 23, '144', 'Unknown', 'NY', false),
('M.', 'Sipes', 24, '144', 'Unknown', 'MO', false),
('K.', 'Garvey', 25, '144', 'Unknown', 'CA', false),
('C.', 'Neubert', 26, '144', 'Unknown', 'WI', false),
('G.', 'Green', 27, '144', 'Unknown', 'PA', false),
('M.', 'Basile', 28, '144', 'Unknown', 'FL', false),
('M.', 'Beckwith', 29, '144', 'Unknown', 'NY', false),
('O.', 'McMullen', 30, '144', 'Unknown', 'PA', false),
('K.', 'Roberts', 31, '144', 'Unknown', 'KY', false),
('K.', 'Green Jr', 32, '144', 'Unknown', 'NE', false),
('A.', 'Arnett', 33, '144', 'Unknown', 'IL', false),
('E.', 'Horton', 34, '144', 'Corinth Holders', 'NC', true),
('J.', 'Huyvaert', 35, '144', 'Unknown', 'IN', false);

-- Verify import
SELECT weight_class, COUNT(*) as total_seeds, COUNT(*) FILTER (WHERE is_nc = true) as nc_seeds
FROM seeded_wrestlers
WHERE weight_class = '144'
GROUP BY weight_class;

SELECT * FROM seeded_wrestlers WHERE weight_class = '144' ORDER BY seed;

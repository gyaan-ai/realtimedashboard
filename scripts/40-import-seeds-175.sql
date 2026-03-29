DELETE FROM seeded_wrestlers WHERE weight_class = '175';

INSERT INTO seeded_wrestlers (first_name, last_name, seed, weight_class, school, state, is_nc) VALUES
('S.', 'Tsarni', 1, '175', 'Unknown', 'MD', false),
('W.', 'Cressell', 2, '175', 'Unknown', 'IA', false),
('E.', 'Leonard', 3, '175', 'Unknown', 'WI', false),
('I.', 'Fernandez', 4, '175', 'Unknown', 'CA', false),
('J.', 'O''Farrill', 5, '175', 'Unknown', 'PA', false),
('M.', 'Carini', 6, '175', 'Unknown', 'CA', false),
('K.', 'Ybarra', 7, '175', 'Unknown', 'CO', false),
('G.', 'Wentzel', 8, '175', 'Unknown', 'PA', false),
('B.', 'Warwick', 9, '175', 'Unknown', 'OH', false),
('B.', 'Oizerowitz', 10, '175', 'Unknown', 'NJ', false),
('A.', 'Verdi', 11, '175', 'Unknown', 'NJ', false),
('N.', 'Tucker', 12, '175', 'Unknown', 'MD', false),
('J.', 'Robie', 13, '175', 'Unknown', 'VA', false),
('S.', 'Rodriguez', 14, '175', 'Unknown', 'NJ', false),
('B.', 'Hostetter', 15, '175', 'Unknown', 'PA', false),
('B.', 'Koester', 16, '175', 'Unknown', 'IA', false),
('E.', 'Secoy', 17, '175', 'Unknown', 'GA', false),
('J.', 'Moffit', 18, '175', 'Unknown', 'GA', false),
('A.', 'Corp', 19, '175', 'Unknown', 'PA', false),
('T.', 'Whitford', 20, '175', 'Unknown', 'NJ', false),
('K.', 'Crooks', 21, '175', 'Unknown', 'OH', false),
('W.', 'Boice', 22, '175', 'Unknown', 'NY', false),
('C.', 'Liess', 23, '175', 'Unknown', 'NY', false),
('I.', 'Dheel', 24, '175', 'Unknown', 'VA', false);

SELECT weight_class, COUNT(*) as total_seeds
FROM seeded_wrestlers
WHERE weight_class = '175'
GROUP BY weight_class;

SELECT * FROM seeded_wrestlers WHERE weight_class = '175' ORDER BY seed;

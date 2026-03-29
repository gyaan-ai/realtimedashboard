DELETE FROM seeded_wrestlers WHERE weight_class = '157';

INSERT INTO seeded_wrestlers (first_name, last_name, seed, weight_class, school, state, is_nc) VALUES
('Z.', 'Moore', 1, '157', 'Unknown', 'FL', false),
('G.', 'LaPlante', 2, '157', 'Unknown', 'NY', false),
('J.', 'Heeg', 3, '157', 'Unknown', 'IL', false),
('L.', 'Alston', 4, '157', 'Unknown', 'NC', true),
('C.', 'Rowe', 5, '157', 'Unknown', 'MN', false),
('D.', 'Koch', 6, '157', 'Unknown', 'WI', false),
('G.', 'Cardinal', 7, '157', 'Unknown', 'AZ', false),
('J.', 'Wardlow', 8, '157', 'Unknown', 'IL', false),
('M.', 'Staples', 9, '157', 'Unknown', 'IN', false),
('B.', 'Tyler', 10, '157', 'Unknown', 'VA', false),
('B.', 'Williams', 11, '157', 'Unknown', 'AL', false),
('N.', 'Fellers', 12, '157', 'Unknown', 'IA', false),
('L.', 'Kelly', 13, '157', 'Unknown', 'IL', false),
('A.', 'Paris', 14, '157', 'Unknown', 'UT', false),
('A.', 'Bacon', 15, '157', 'Unknown', 'PA', false),
('B.', 'Weaver', 16, '157', 'Unknown', 'GA', false),
('L.', 'Dixon', 17, '157', 'Unknown', 'OH', false),
('B.', 'Chamberlain', 18, '157', 'Unknown', 'PA', false),
('C.', 'Albert', 19, '157', 'Unknown', 'PA', false),
('W.', 'Fry', 20, '157', 'Unknown', 'NJ', false),
('E.', 'Sonne', 21, '157', 'Unknown', 'IL', false),
('H.', 'Murdock', 22, '157', 'Unknown', 'GA', false),
('C.', 'Anguiano', 23, '157', 'Unknown', 'CA', false),
('M.', 'Killgore', 24, '157', 'Unknown', 'AZ', false),
('T.', 'Page', 25, '157', 'Unknown', 'KS', false),
('Z.', 'Engels', 26, '157', 'Unknown', 'MN', false),
('D.', 'Morrison', 27, '157', 'Unknown', 'ID', false),
('J.', 'Whitbred', 28, '157', 'Unknown', 'PA', false),
('K.', 'Vazquez Jr', 29, '157', 'Unknown', 'FL', false),
('J.', 'Hughes', 30, '157', 'Unknown', 'OH', false),
('N.', 'Replogle', 31, '157', 'Unknown', 'PA', false);

SELECT weight_class, COUNT(*) as total_seeds
FROM seeded_wrestlers
WHERE weight_class = '157'
GROUP BY weight_class;

SELECT * FROM seeded_wrestlers WHERE weight_class = '157' ORDER BY seed;

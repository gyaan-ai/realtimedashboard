-- Import Super 32 2025 Seeds: 106 lbs ONLY
-- Using exact data provided by user

-- Clear existing 106 lbs seeds
DELETE FROM seeded_wrestlers WHERE weight_class = '106';

-- Insert 106 lbs seeds (29 total)
INSERT INTO seeded_wrestlers (first_name, last_name, seed, weight_class, state, is_nc) VALUES
('A.', 'Mills', 1, '106', 'GA', false),
('K.', 'Deputy', 2, '106', 'PA', false),
('N.', 'Odiotti', 3, '106', 'IL', false),
('T.', 'Sweet', 4, '106', 'CA', false),
('A.', 'Pandey', 5, '106', 'PA', false),
('T.', 'Silva', 6, '106', 'CA', false),
('H.', 'Chittum', 7, '106', 'TN', false),
('L.', 'Valdez', 8, '106', 'CO', false),
('N.', 'Watkins', 9, '106', 'TN', false),
('B.', 'Compau', 10, '106', 'MI', false),
('C.', 'Maddox', 11, '106', 'IN', false),
('L.', 'Loren', 12, '106', 'CA', false),
('S.', 'Hoffman', 13, '106', 'PA', false),
('M.', 'Bernabe', 14, '106', 'CA', false),
('C.', 'Gannon', 15, '106', 'IA', false),
('V.', 'von Bernewitz', 16, '106', 'VA', false),
('A.', 'Hall', 17, '106', 'MO', false),
('C.', 'Smith', 18, '106', 'OH', false),
('C.', 'Newton', 19, '106', 'GA', false),
('J.', 'Beltran Jr.', 20, '106', 'AZ', false),
('E.', 'Restivo', 21, '106', 'PA', false),
('B.', 'Fiore', 22, '106', 'FL', false),
('K.', 'Kaneshige', 23, '106', 'AZ', false),
('R.', 'Wax', 24, '106', 'OH', false),
('P.', 'Alyea', 25, '106', 'VA', false),
('D.', 'Kiefer', 26, '106', 'GA', false),
('J.', 'Synan', 27, '106', 'PA', false),
('L.', 'Forman', 28, '106', 'PA', false),
('C.', 'Smith', 29, '106', 'PA', false);

-- Verify import
SELECT 
    weight_class,
    COUNT(*) as total_seeds
FROM seeded_wrestlers
WHERE weight_class = '106';

-- Show all 106 lbs seeds
SELECT seed, first_name, last_name, state 
FROM seeded_wrestlers 
WHERE weight_class = '106'
ORDER BY seed;

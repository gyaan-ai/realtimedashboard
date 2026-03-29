-- Import Super 32 2025 Seeds: 106, 113, 120 lbs
-- Part 1 of seed imports

-- Clear existing seeds for these weight classes
DELETE FROM seeded_wrestlers WHERE weight_class IN ('106', '113', '120');

-- Insert 106 lbs seeds (24 total)
INSERT INTO seeded_wrestlers (first_name, last_name, seed, weight_class, state, is_nc) VALUES
('Ariah', 'Mills', 1, '106', 'GA', false),
('Keegan', 'Bassett', 2, '106', 'PA', false),
('Niko', 'Odiotti', 3, '106', 'IL', false),
('Tyler', 'Sweet', 4, '106', 'CA', false),
('Arav', 'Pandey', 5, '106', 'PA', false),
('Thales', 'Silva', 6, '106', 'CA', false),
('Hudson', 'Chittum', 7, '106', 'TN', false),
('Lincoln', 'Valdez', 8, '106', 'CO', false),
('Noah', 'Watkins', 9, '106', 'TN', false),
('Brody', 'Compau', 10, '106', 'MI', false),
('Connor', 'Maddox', 11, '106', 'IN', false),
('Luke', 'Loren', 12, '106', 'CA', false),
('Shaefer', 'Hoffman', 13, '106', 'PA', false),
('Michael', 'Bernabe', 14, '106', 'CA', false),
('Cruz', 'Gannon', 15, '106', 'IA', false),
('Vince', 'von Bernewitz', 16, '106', 'VA', false),
('Alex', 'Hall', 17, '106', 'MO', false),
('Chris', 'Smith', 18, '106', 'OH', false),
('Nolan', 'DeShon', 20, '106', 'OH', false),
('Evan', 'Restivo', 21, '106', 'PA', false),
('Brock', 'Fiore', 22, '106', 'FL', false),
('Dylan', 'Kiefer', 26, '106', 'GA', false),
('Luke', 'Forman', 28, '106', 'PA', false),
('Cody', 'Smith', 29, '106', 'PA', false),

-- Insert 113 lbs seeds (26 total)
('Sean', 'Kenny', 1, '113', 'NJ', false),
('Chase', 'Karenbauer', 2, '113', 'PA', false),
('Killian', 'Coluccio', 3, '113', 'NJ', false),
('Brayden', 'Wenrich', 4, '113', 'PA', false),
('Cody', 'Clarke', 5, '113', 'GA', false),
('Liam', 'Davis', 6, '113', 'FL', false),
('Brandon', 'Bickerton', 7, '113', 'OH', false),
('Anthony', 'Garza', 8, '113', 'CA', false),
('Caleb', 'Noble', 9, '113', 'IL', false),
('Jarreau', 'Walker', 10, '113', 'OH', false),
('Thiago', 'Silva', 11, '113', 'CA', false),
('Braiden', 'Lotier', 12, '113', 'PA', false),
('Layne', 'Martin', 13, '113', 'MI', false),
('Traevon', 'Ducking', 14, '113', 'IN', false),
('Oscar', 'Gauna', 15, '113', 'KS', false),
('Teequavious', 'Mills', 16, '113', 'GA', false),
('Jax', 'Vang', 17, '113', 'CA', false),
('Lazarus', 'McEwen', 18, '113', 'WA', false),
('Austin', 'Brown', 19, '113', 'MO', false),
('Gabe', 'Benyo', 20, '113', 'PA', false),
('Nick', 'Verduzco', 21, '113', 'IN', false),
('Jeremy', 'Carver', 22, '113', 'IN', false),
('Shiloh', 'Joyce', 23, '113', 'NJ', false),
('Dylan', 'Nieuwenhuis', 24, '113', 'MI', false),
('Thunder', 'Page', 25, '113', 'KS', false),
('Analu', 'Woode', 26, '113', 'HI', false),

-- Insert 120 lbs seeds (32 total)
('Landon', 'Sidun', 1, '120', 'PA', false),
('Rocklin', 'Zinkin', 2, '120', 'CA', false),
('Dom', 'Munaretto', 3, '120', 'IL', false),
('Mason', 'Jakob', 4, '120', 'TN', false),
('Brock', 'Rothermel', 5, '120', 'PA', false),
('Cameron', 'Sontz', 6, '120', 'NJ', false),
('Alex', 'Rozas', 7, '120', 'LA', false),
('Johnathon', 'McGinty', 8, '120', 'NJ', false),
('Joseph', 'Uhorchuk', 9, '120', 'TN', false),
('Dunia', 'Siboman', 10, '120', 'NY', false),
('Drake', 'VomBaur', 11, '120', 'CO', false),
('Ayden', 'Dodd', 12, '120', 'OH', false),
('Jovanni', 'Tovar', 13, '120', 'FL', false),
('Austin', 'Bickerton', 14, '120', 'OH', false),
('Alexander', 'Pierce', 15, '120', 'IA', false),
('Samuel', 'Wolford', 16, '120', 'PA', false),
('Cale', 'Vandermark', 17, '120', 'IA', false),
('Cooper', 'Merli', 18, '120', 'NY', false),
('Titan', 'Friederichs', 19, '120', 'MN', false),
('Izayiah', 'Chavez', 20, '120', 'TX', false),
('David', 'Hill', 21, '120', 'AL', false),
('Julian', 'Rios', 22, '120', 'MA', false),
('JoJo', 'Burke', 23, '120', 'NJ', false),
('Cole', 'Caniglia', 24, '120', 'NE', false),
('Joel', 'Friederichs', 25, '120', 'MN', false),
('Case', 'Bell', 26, '120', 'IN', false),
('Vincent', 'Luttrell', 27, '120', 'NM', false),
('Carter', 'Chunko', 28, '120', 'PA', false),
('Nicholas', 'McGarrity', 29, '120', 'PA', false),
('Wyatt', 'Stauffer', 30, '120', 'PA', false),
('Peyton', 'Schoettle', 31, '120', 'IN', false),
('Kavin', 'Muyleart', 32, '120', 'PA', false);

-- Verify import
SELECT 
    weight_class,
    COUNT(*) as total_seeds
FROM seeded_wrestlers
WHERE weight_class IN ('106', '113', '120')
GROUP BY weight_class
ORDER BY CAST(weight_class AS INTEGER);

-- Show all imported seeds
SELECT * FROM seeded_wrestlers 
WHERE weight_class IN ('106', '113', '120')
ORDER BY CAST(weight_class AS INTEGER), seed;

-- Clear existing data and seed with the 37 nationally ranked wrestlers at NHSCA
DELETE FROM nhsca_ranked_wrestlers;

-- Freshman Division (1 wrestler)
INSERT INTO nhsca_ranked_wrestlers (name, weight_class, classification, national_rank) VALUES
('Ariah Mills', '113', 'Freshman', 3);

-- Sophomore Division (8 wrestlers)
INSERT INTO nhsca_ranked_wrestlers (name, weight_class, classification, national_rank) VALUES
('Sammy Sanchez', '120', 'Sophomore', 4),
('Jovani Solis', '138', 'Sophomore', 10),
('Cam Howard', '157', 'Sophomore', 1),
('Justus Heeg', '157', 'Sophomore', 2),
('Matty Staples', '165', 'Sophomore', 4),
('Mario Hutcherson', '190', 'Sophomore', 14),
('Ceaser Salas', '215', 'Sophomore', 9),
('Kam Hazelett', '285', 'Sophomore', 10);

-- Junior Division (12 wrestlers)
INSERT INTO nhsca_ranked_wrestlers (name, weight_class, classification, national_rank) VALUES
('Justin Farnsworth', '113', 'Junior', 2),
('Landon Sidun', '120', 'Junior', 2),
('Grey Burnett', '126', 'Junior', 2),
('Dale Corbin', '138', 'Junior', 3),
('Israel Borge', '144', 'Junior', 5),
('Clinton Shepherd', '150', 'Junior', 2),
('Gabe Ballard', '157', 'Junior', 14),
('Melvin Miller', '165', 'Junior', 2),
('Mario Carini', '175', 'Junior', 1),
('Ladd Holman', '190', 'Junior', 3),
('Michael Boyle', '215', 'Junior', 1),
('Lukas Zalota', '285', 'Junior', 9);

-- Senior Division (16 wrestlers)
INSERT INTO nhsca_ranked_wrestlers (name, weight_class, classification, national_rank) VALUES
('Dunia Sibomana', '120', 'Senior', 16),
('Antonio Mills', '126', 'Senior', 1),
('Joe Uhorchuk', '132', 'Senior', 3),
('Yandel Morales', '138', 'Senior', 13),
('Brandt Harer', '144', 'Senior', 3),
('Hunter Stevens', '144', 'Senior', 9),
('Bentley Sly', '150', 'Senior', 8),
('Michael Turi', '150', 'Senior', 18),
('Zeno Moore', '157', 'Senior', 3),
('Austin Paris', '157', 'Senior', 10),
('Lucas Boe', '165', 'Senior', 16),
('Lorenzo Alston', '175', 'Senior', 20),
('Michael White', '190', 'Senior', 1),
('Max Konopka', '215', 'Senior', 2),
('Tanner Hodgins', '215', 'Senior', 4),
('Isaiah Taylor', '285', 'Senior', 23);

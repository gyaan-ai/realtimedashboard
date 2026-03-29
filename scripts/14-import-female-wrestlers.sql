-- Import Female NC United Super 32 2025 Roster
INSERT INTO nc_roster (name, weight_class, gender) VALUES
('Jaclyn TaylorBouzakis', '100', 'Female'),
('Sydney Martin', '100', 'Female'),
('Yaleen Khang', '100', 'Female'),
('Charlotte VanPelt', '106', 'Female'),
('Brianna Palmer', '106', 'Female'),
('Peyton Smith', '112', 'Female'),
('Savannah Kerr', '112', 'Female'),
('Zainab Hijawi', '112', 'Female'),
('Veronika Wilson', '118', 'Female'),
('Sydney Mark', '118', 'Female'),
('Layla Abdenbi', '118', 'Female'),
('Jiselle Riley', '118', 'Female'),
('Lauren Samuel', '124', 'Female'),
('Claire Ballard', '124', 'Female'),
('Abby Milbery', '124', 'Female'),
('Averi Baisley', '132', 'Female'),
('Isabella Hernandez', '132', 'Female'),
('Lyanna Crawford', '132', 'Female'),
('Jasmine Laing', '132', 'Female'),
('JuliaKate Mcgee', '132', 'Female'),
('LilyAnn Hayes', '132', 'Female'),
('Rylie Blair', '132', 'Female'),
('Riley White', '138', 'Female'),
('Nola Johnson', '138', 'Female'),
('Mia Walker', '138', 'Female'),
('Madelyn Lavigne', '138', 'Female'),
('Kierra Korvink', '138', 'Female'),
('Georgia Rush', '138', 'Female'),
('Aydelynn McGee', '138', 'Female'),
('Riley Collins', '138', 'Female'),
('Laila Williams', '148', 'Female'),
('Faith SavadaPaden', '148', 'Female'),
('Amelia Tellez', '148', 'Female'),
('Michaila Bane', '148', 'Female'),
('Kelly Pranka', '148', 'Female'),
('Kaylah Johnson', '160', 'Female'),
('Emma McCarthy', '160', 'Female'),
('Casey Evans', '160', 'Female'),
('Riley Yopp', '160', 'Female'),
('Amelia Dixon', '160', 'Female'),
('Michaila Kitchen', '200', 'Female');

-- Display summary
SELECT 
  COUNT(*) as total_female_wrestlers,
  COUNT(DISTINCT weight_class) as weight_classes
FROM nc_roster
WHERE gender = 'Female';

-- Show overall roster counts
SELECT 
  gender,
  COUNT(*) as count
FROM nc_roster
GROUP BY gender
ORDER BY gender;

-- Sample NC Roster Data
INSERT INTO nc_roster (name, weight_class, seed, wins, losses, bracket_status) VALUES
('John Smith', '106', 3, 2, 0, 'active'),
('Mike Johnson', '113', 1, 3, 0, 'active'),
('Chris Davis', '120', 5, 1, 1, 'active'),
('Tyler Brown', '126', 2, 2, 0, 'active'),
('Jake Wilson', '132', 4, 1, 1, 'eliminated'),
('Ryan Martinez', '138', 6, 0, 2, 'eliminated'),
('Alex Garcia', '145', 1, 3, 0, 'active'),
('Brandon Lee', '152', 3, 2, 1, 'active'),
('Connor White', '160', 2, 2, 0, 'active'),
('Dylan Harris', '170', 4, 1, 1, 'active'),
('Ethan Clark', '182', 5, 1, 1, 'eliminated'),
('Mason Lewis', '195', 3, 2, 0, 'active'),
('Noah Walker', '220', 2, 2, 1, 'active'),
('Liam Hall', '285', 1, 3, 0, 'active');

-- Sample Ranked Wrestlers (opponents to track)
INSERT INTO ranked_wrestlers (name, weight_class, ranking, state, team) VALUES
('David Thompson', '106', 1, 'PA', 'Blair Academy'),
('Marcus Rodriguez', '113', 2, 'NJ', 'Bergen Catholic'),
('Anthony Noto', '120', 5, 'NY', 'Minisink Valley'),
('Jesse Vasquez', '126', 3, 'CA', 'Buchanan'),
('Kyle Dake Jr', '132', 1, 'NY', 'Ithaca'),
('Spencer Lee III', '138', 4, 'PA', 'Franklin Regional'),
('Yianni Diakomihalis II', '145', 2, 'NY', 'Hilton'),
('Carter Starocci Jr', '152', 1, 'PA', 'Notre Dame GP'),
('Aaron Brooks II', '160', 3, 'MD', 'Hagerstown'),
('Keegan OToole Jr', '170', 2, 'MO', 'CBC'),
('Michael Kemerer Jr', '182', 4, 'OH', 'Franklin Heights'),
('Trent Hidlay Jr', '195', 5, 'NC', 'Mifflin County'),
('Greg Kerkvliet Jr', '220', 1, 'MN', 'Simley'),
('Gable Steveson II', '285', 1, 'MN', 'Apple Valley');

-- Sample Live Match
INSERT INTO live_matches (nc_wrestler_name, opponent_name, weight_class, round, status, nc_score, opponent_score, is_notable)
VALUES ('Mike Johnson', 'Marcus Rodriguez', '113', 'Semifinals', 'live', 4, 2, true);

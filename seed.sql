INSERT INTO users (first_name, last_name, email, bio, major, graduation_year, profile_picture_url, availability)
VALUES
  ('Maya', 'Chen', 'maya@example.com', 'Always up for a lakefill walk, a new cafe, or a playlist swap.', 'Economics + Data Science', '2029', NULL, 'Free after class'),
  ('Jordan', 'Lee', 'jordan@example.com', 'Building side projects and looking for a gym buddy and good coffee.', 'Computer Science', '2027', NULL, 'Evenings'),
  ('Nora', 'Patel', 'nora@example.com', 'I like playlists with a strong narrative arc, pickup volleyball, and bakeries.', 'Psychology', '2028', NULL, 'Weekends'),
  ('Ethan', 'Brooks', 'ethan@example.com', 'Looking for good conversations and campus activities.', 'Economics', '2027', NULL, 'Weekday evenings'),
  ('Priya', 'Shah', 'priya@example.com', 'Happy to meet for coffee or a study session.', 'Biology', '2026', NULL, 'Flexible'),
  ('Daniel', 'Park', 'daniel@example.com', 'Always interested in design, sports, and campus life.', 'Mechanical Engineering', '2027', NULL, 'This weekend'),
  ('Emma', 'Lewis', 'emma@example.com', 'Interested in wellness, yoga, and thoughtful conversations.', 'Psychology', '2026', NULL, 'Afternoons'),
  ('Kevin', 'Liu', 'kevin@example.com', 'Looking for study groups and side-project collaborators.', 'Data Science', '2027', NULL, 'Evenings'),
  ('Sofia', 'Ramos', 'sofia@example.com', 'I enjoy campus events and meeting people across Northwestern.', 'Political Science', '2026', NULL, 'This week'),
  ('Jack', 'Miller', 'jack@example.com', 'Music, coffee, and finding a good campus rhythm.', 'Bienen Music', '2027', NULL, 'Flexible')
ON CONFLICT (email) DO NOTHING;
UPDATE users SET availability = 'Free after class' WHERE email = 'maya@example.com';
UPDATE users SET availability = 'Evenings' WHERE email = 'jordan@example.com';
UPDATE users SET availability = 'Weekends' WHERE email = 'nora@example.com';
UPDATE users SET interests = ARRAY['Algorithms', 'Running'] WHERE email = 'maya@example.com';
UPDATE users SET interests = ARRAY['Markets', 'Basketball'] WHERE email = 'ethan@example.com';
UPDATE users SET interests = ARRAY['Pre-med', 'Coffee'] WHERE email = 'priya@example.com';
UPDATE users SET interests = ARRAY['Design', 'Intramurals'] WHERE email = 'daniel@example.com';
UPDATE users SET interests = ARRAY['Mental health', 'Yoga'] WHERE email = 'emma@example.com';
UPDATE users SET interests = ARRAY['AI/ML', 'Study groups'] WHERE email = 'kevin@example.com';
UPDATE users SET interests = ARRAY['Policy', 'Campus events'] WHERE email = 'sofia@example.com';
UPDATE users SET interests = ARRAY['Music', 'Coffee'] WHERE email = 'jack@example.com';

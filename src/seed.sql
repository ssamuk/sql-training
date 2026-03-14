TRUNCATE TABLE enrollments, profiles, courses, students, instructors RESTART IDENTITY CASCADE;

INSERT INTO instructors (full_name, email, expertise)
SELECT
  'Instructor ' || i,
  'instructor' || i || '@example.com',
  (ARRAY['Data Modeling', 'Backend APIs', 'Analytics', 'Database Performance', 'Transactions', 'Indexing'])[1 + (i % 6)]
FROM generate_series(1, 400) AS g(i);

INSERT INTO students (full_name, email, enrollment_year)
SELECT
  'Student ' || i,
  'student' || i || '@example.com',
  2020 + (i % 7)
FROM generate_series(1, 800) AS g(i);

INSERT INTO profiles (student_id, bio, github_url, birth_date)
SELECT
  s.id,
  (ARRAY['Enjoys SQL puzzles.', 'Interested in backend engineering.', 'Learning analytics and BI.', 'Prefers practical query exercises.', 'Focuses on data quality.', 'Wants to optimize query speed.'])[1 + (s.id % 6)],
  CASE WHEN s.id % 5 = 0 THEN NULL ELSE 'https://github.com/student' || s.id END,
  DATE '1998-01-01' + ((s.id * 17) % 3200)
FROM students s;

INSERT INTO courses (title, code, instructor_id, level, credits)
SELECT
  'Course ' || i,
  'C' || LPAD(i::text, 4, '0'),
  ((i - 1) % 400) + 1,
  (ARRAY['beginner', 'intermediate', 'advanced'])[1 + (i % 3)],
  2 + (i % 4)
FROM generate_series(1, 600) AS g(i);

INSERT INTO enrollments (student_id, course_id, enrolled_at, grade)
SELECT
  ((n - 1) % 800) + 1,
  ((n * 7) % 600) + 1,
  CURRENT_DATE - ((n % 180)::int),
  CASE
    WHEN n % 17 = 0 THEN NULL
    WHEN n % 13 = 0 THEN ROUND((40 + RANDOM() * 20)::numeric, 2)
    ELSE ROUND((65 + RANDOM() * 35)::numeric, 2)
  END
FROM generate_series(1, 1300) AS g(n);

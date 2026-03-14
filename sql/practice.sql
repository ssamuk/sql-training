-- 1) List all students with their enrollment year.
SELECT full_name, enrollment_year
FROM students
ORDER BY enrollment_year, full_name;

-- 2) Show each course and instructor name.
SELECT c.code, c.title, i.full_name AS instructor
FROM courses c
JOIN instructors i ON i.id = c.instructor_id
ORDER BY c.code;

-- 3) Count students per course.
SELECT c.code, c.title, COUNT(e.student_id) AS student_count
FROM courses c
LEFT JOIN enrollments e ON e.course_id = c.id
GROUP BY c.id, c.code, c.title
ORDER BY student_count DESC, c.code;

-- 4) Find students enrolled in more than one course.
SELECT s.full_name, COUNT(*) AS courses_taken
FROM enrollments e
JOIN students s ON s.id = e.student_id
GROUP BY s.id, s.full_name
HAVING COUNT(*) > 1
ORDER BY courses_taken DESC, s.full_name;

-- 5) Average grade per course (skip NULL grades).
SELECT c.code, ROUND(AVG(e.grade), 2) AS avg_grade
FROM courses c
JOIN enrollments e ON e.course_id = c.id
WHERE e.grade IS NOT NULL
GROUP BY c.id, c.code
ORDER BY avg_grade DESC;

-- 6) Students not enrolled in any course.
SELECT s.full_name
FROM students s
LEFT JOIN enrollments e ON e.student_id = s.id
WHERE e.student_id IS NULL
ORDER BY s.full_name;

-- 7) Course(s) with the highest average grade.
WITH averages AS (
  SELECT c.id, c.code, c.title, AVG(e.grade) AS avg_grade
  FROM courses c
  JOIN enrollments e ON e.course_id = c.id
  WHERE e.grade IS NOT NULL
  GROUP BY c.id, c.code, c.title
)
SELECT code, title, ROUND(avg_grade, 2) AS avg_grade
FROM averages
WHERE avg_grade = (SELECT MAX(avg_grade) FROM averages);

-- 8) Update all NULL grades to 0 for practice.
UPDATE enrollments
SET grade = 0
WHERE grade IS NULL;

-- 9) Delete a student and observe cascade behavior (run carefully).
-- DELETE FROM students WHERE id = 8;

-- 10) Show profile + student email (1:1 relation check).
SELECT s.full_name, s.email, p.github_url
FROM students s
JOIN profiles p ON p.student_id = s.id
ORDER BY s.full_name;


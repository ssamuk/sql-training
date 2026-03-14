# SQL-harjoitukset – vastaukset

## Perusteet
1.
```sql
SELECT full_name, email
FROM students
ORDER BY full_name;
```

2.
```sql
SELECT code, title
FROM courses
ORDER BY code;
```

3.
```sql
SELECT full_name, enrollment_year
FROM students
WHERE enrollment_year >= 2024
ORDER BY full_name;
```

4.
```sql
SELECT full_name, email, expertise
FROM instructors
WHERE expertise = 'Analytics'
ORDER BY full_name;
```

5.
```sql
SELECT student_id, github_url
FROM profiles
WHERE github_url IS NULL
ORDER BY student_id;
```

6.
```sql
SELECT code, title, credits
FROM courses
WHERE credits >= 4
ORDER BY credits DESC, code;
```

## JOIN-harjoitukset
7.
```sql
SELECT c.title AS course_title, i.full_name AS instructor_name
FROM courses c
JOIN instructors i ON i.id = c.instructor_id
ORDER BY c.title;
```

8.
```sql
SELECT s.full_name, p.github_url
FROM students s
JOIN profiles p ON p.student_id = s.id
ORDER BY s.full_name;
```

9.
```sql
SELECT s.full_name, c.code, e.grade
FROM enrollments e
JOIN students s ON s.id = e.student_id
JOIN courses c ON c.id = e.course_id
ORDER BY s.full_name, c.code;
```

10.
```sql
SELECT s.id, s.full_name
FROM students s
LEFT JOIN enrollments e ON e.student_id = s.id
WHERE e.student_id IS NULL
ORDER BY s.id;
```

11.
```sql
SELECT c.id, c.code, c.title
FROM courses c
LEFT JOIN enrollments e ON e.course_id = c.id
WHERE e.course_id IS NULL
ORDER BY c.id;
```

12.
```sql
SELECT i.id, i.full_name, COUNT(c.id) AS course_count
FROM instructors i
LEFT JOIN courses c ON c.instructor_id = i.id
GROUP BY i.id, i.full_name
ORDER BY course_count DESC, i.full_name;
```

## Suodatus ja lajittelu
13.
```sql
SELECT student_id, course_id, grade
FROM enrollments
WHERE grade IS NOT NULL
ORDER BY grade DESC;
```

14.
```sql
SELECT id, full_name, email
FROM students
WHERE full_name LIKE 'Student 1%'
ORDER BY full_name;
```

15.
```sql
SELECT code, title, level
FROM courses
WHERE level = 'advanced'
ORDER BY code;
```

16.
```sql
SELECT student_id, course_id, enrolled_at
FROM enrollments
WHERE enrolled_at >= CURRENT_DATE - INTERVAL '30 days'
ORDER BY enrolled_at DESC;
```

17.
```sql
SELECT s.id, s.full_name, p.bio
FROM students s
JOIN profiles p ON p.student_id = s.id
WHERE p.bio ILIKE '%SQL%'
ORDER BY s.full_name;
```

18.
```sql
SELECT s.full_name, s.email
FROM students s
JOIN profiles p ON p.student_id = s.id
WHERE p.github_url IS NULL
ORDER BY s.full_name ASC;
```

## Ryhmittely ja aggregaatit
19.
```sql
SELECT COUNT(*) AS student_count
FROM students;
```

20.
```sql
SELECT level, COUNT(*) AS course_count
FROM courses
GROUP BY level
ORDER BY level;
```

21.
```sql
SELECT c.id, c.code, c.title, COUNT(e.student_id) AS student_count
FROM courses c
LEFT JOIN enrollments e ON e.course_id = c.id
GROUP BY c.id, c.code, c.title
ORDER BY student_count DESC, c.code;
```

22.
```sql
SELECT c.code, ROUND(AVG(e.grade), 2) AS avg_grade
FROM courses c
JOIN enrollments e ON e.course_id = c.id
WHERE e.grade IS NOT NULL
GROUP BY c.id, c.code
ORDER BY avg_grade DESC;
```

23.
```sql
SELECT c.code, MAX(e.grade) AS max_grade, MIN(e.grade) AS min_grade
FROM courses c
JOIN enrollments e ON e.course_id = c.id
WHERE e.grade IS NOT NULL
GROUP BY c.id, c.code
ORDER BY c.code;
```

24.
```sql
SELECT s.id, s.full_name, COUNT(*) AS enrollment_count
FROM students s
JOIN enrollments e ON e.student_id = s.id
GROUP BY s.id, s.full_name
HAVING COUNT(*) > 2
ORDER BY enrollment_count DESC, s.full_name;
```

## Alikyselyt ja CTE:t
25.
```sql
WITH avg_per_course AS (
  SELECT c.id, c.code, c.title, AVG(e.grade) AS avg_grade
  FROM courses c
  JOIN enrollments e ON e.course_id = c.id
  WHERE e.grade IS NOT NULL
  GROUP BY c.id, c.code, c.title
)
SELECT code, title, ROUND(avg_grade, 2) AS avg_grade
FROM avg_per_course
WHERE avg_grade = (SELECT MAX(avg_grade) FROM avg_per_course);
```

26.
```sql
SELECT s.id, s.full_name, ROUND(AVG(e.grade), 2) AS student_avg
FROM students s
JOIN enrollments e ON e.student_id = s.id
WHERE e.grade IS NOT NULL
GROUP BY s.id, s.full_name
HAVING AVG(e.grade) > (
  SELECT AVG(grade) FROM enrollments WHERE grade IS NOT NULL
)
ORDER BY student_avg DESC;
```

27.
```sql
SELECT i.id, i.full_name, COUNT(e.student_id) AS total_enrollments
FROM instructors i
JOIN courses c ON c.instructor_id = i.id
LEFT JOIN enrollments e ON e.course_id = c.id
GROUP BY i.id, i.full_name
HAVING COUNT(e.student_id) > 20
ORDER BY total_enrollments DESC, i.full_name;
```

28.
```sql
SELECT DISTINCT c.id, c.code, c.title
FROM courses c
JOIN enrollments e ON e.course_id = c.id
WHERE e.grade IS NULL
ORDER BY c.code;
```

## Muokkauslauseet (INSERT/UPDATE/DELETE)
29.
```sql
UPDATE enrollments
SET grade = 0
WHERE grade IS NULL;
```

30.
```sql
DELETE FROM students
WHERE id = 1;

-- Tarkistus:
SELECT * FROM profiles WHERE student_id = 1;
SELECT * FROM enrollments WHERE student_id = 1;
```


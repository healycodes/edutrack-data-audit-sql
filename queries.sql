-- EduTrack Data Audit
-- Table audited: enrollments
-- Run edutrack.sql first, then run these queries in order (Q1 -> Q12).
-- To run the whole file again, re-import edutrack.sql first (Q6 adds a fixed id).

-- ========== READING AND FILTERING ==========

-- Q1: enrollments in 'Intro to Python'
SELECT student_name, student_email, completion_percentage
FROM enrollments
WHERE course_title = 'Intro to Python'
ORDER BY id;

-- Q2: potential dropouts (completion below 10%)
SELECT *
FROM enrollments
WHERE completion_percentage < 10
ORDER BY completion_percentage, id;

-- Q3: enrollments with no instructor
SELECT *
FROM enrollments
WHERE instructor IS NULL
ORDER BY id;

-- Q4: top 5 by completion among those who have not passed yet
SELECT student_name, student_email, course_title, completion_percentage
FROM enrollments
WHERE passed = FALSE
ORDER BY completion_percentage DESC, id
LIMIT 5;

-- Q5: enrollments on or after 2024-07-01, newest first
SELECT *
FROM enrollments
WHERE enrollment_date >= '2024-07-01'
ORDER BY enrollment_date DESC;

-- ========== DATA CORRECTIONS ==========

-- Q6: missing enrollment
INSERT INTO enrollments (
    id, student_id, student_name, student_email, course_id, course_title,
    category, enrollment_date, completion_percentage, passed,
    monthly_fee_paid, instructor
) VALUES (
    18, 3, 'Lucia Fernandes', 'lucia.fernandes@student.edutrack.com', 5, 'Advanced Python',
    'Programming', '2025-04-01', 0, FALSE,
    69.99, 'Carlos Vega'
);

-- Q7: default value for missing instructors
-- Check the rows first:
SELECT id, student_name, course_title, instructor
FROM enrollments
WHERE instructor IS NULL;

UPDATE enrollments
SET instructor = 'Pending assignment'
WHERE instructor IS NULL;

-- Q8: remove test accounts
-- Check the rows first:
SELECT id, student_name, student_email, course_title
FROM enrollments
WHERE student_email LIKE '%@test.com';

DELETE FROM enrollments
WHERE student_email LIKE '%@test.com';

-- ========== AGGREGATION AND REPORTING ==========

-- Q9: enrollments by category
SELECT category, COUNT(*) AS total_enrollments
FROM enrollments
GROUP BY category
ORDER BY total_enrollments DESC, category;

-- Q10: average completion by course, lowest first
SELECT course_title, ROUND(AVG(completion_percentage), 2) AS avg_completion
FROM enrollments
GROUP BY course_title
ORDER BY avg_completion ASC;

-- Q11: courses with more than 3 enrollments
SELECT course_title, COUNT(*) AS total_enrollments
FROM enrollments
GROUP BY course_title
HAVING COUNT(*) > 3
ORDER BY total_enrollments DESC;

-- Q12: total revenue by category, highest first
SELECT category, SUM(monthly_fee_paid) AS total_revenue
FROM enrollments
GROUP BY category
ORDER BY total_revenue DESC;

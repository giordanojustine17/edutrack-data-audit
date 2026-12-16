-- EduTrack Data Audit

-- Q1: Enrollments in Intro to Python

SELECT student_name, student_email, completion_percentage
FROM enrollments
WHERE course_title = 'Intro to Python';

-- Q2: Potential dropouts

SELECT *
FROM enrollments 
WHERE completion_percentage < 10;

-- Q3: Missing instructors

SELECT *
FROM enrollments
WHERE instructor IS NULL;

-- Q4: Highest completion without passing

SELECT *
FROM enrollments
WHERE passed = false
ORDER BY completion_percentage DESC
LIMIT 5;

-- Q5: Recent enrollments

SELECT *
FROM enrollments
WHERE enrollment_date >= '2024-07-01'
ORDER BY enrollment_date DESC;

-- Q6: Insert missing enrollment

INSERT INTO enrollments (id, student_id, student_name, student_email, course_id, course_title, category, enrollment_date, completion_percentage, passed, monthly_fee_paid, instructor)
VALUES (18, 3, 'Lucia Fernandes', 'lucia.fernandes@student.edutrack.com', 5, 'Advanced Python', 'Programming', '2025-04-01', 0, false, 69.99, 'Carlos Vega');

-- Q7: Update missing instructors

SELECT *
FROM enrollments
WHERE instructor IS NULL;

UPDATE enrollments
SET instructor = 'Pending assignment'
WHERE instructor IS NULL;

-- Q8: Delete test enrollments

SELECT *
FROM enrollments
WHERE student_email LIKE '%@test.com';

DELETE FROM enrollments
WHERE student_email LIKE '%@test.com';

-- Q9: Enrollments by category

SELECT category, COUNT (*)
FROM enrollments 
GROUP BY category;

-- Q10: Average completion by course

SELECT course_title, AVG (completion_percentage)
FROM enrollments 
GROUP BY course_title
ORDER BY AVG (completion_percentage) ASC;

-- Q11: Courses with more than 3 enrollments

SELECT course_title, COUNT (*)
FROM enrollments 
GROUP BY course_title 
HAVING COUNT (*) > 3;

-- Q12: Revenue by category

SELECT category, SUM (monthly_fee_paid)
FROM enrollments 
GROUP BY category 
ORDER BY SUM (monthly_fee_paid) DESC;
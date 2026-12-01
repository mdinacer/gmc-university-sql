-- 1. Retrieve all students enrolled in the course "Database Systems"
SELECT s.student_id, s.name, s.email, s.age, e.grade
FROM students s
JOIN enrollments e ON s.student_id = e.student_id
JOIN courses c ON e.course_id = c.course_id
WHERE c.title = 'Database Systems';

-- 2. List all courses along with the names of their instructors
SELECT c.course_id, c.title, c.credits, i.name AS instructor_name, i.department
FROM courses c
JOIN instructors i ON c.instructor_id = i.instructor_id
ORDER BY c.course_id;

-- 3. Find students who are not enrolled in any course
SELECT s.student_id, s.name, s.email, s.age
FROM students s
LEFT JOIN enrollments e ON s.student_id = e.student_id
WHERE e.student_id IS NULL;

-- 4. Update the email address of a student
UPDATE students
SET email = 'yasmine.benali@univ.dz'
WHERE student_id = 1;

-- 5. Delete a course by its ID
DELETE FROM courses
WHERE course_id = 4;

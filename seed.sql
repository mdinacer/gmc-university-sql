-- Sample Data

INSERT INTO students (student_id, name, email, age) VALUES
  (1, 'Yasmine Benali', 'yasmine@example.com', 20),
  (2, 'Karim Mansouri', 'karim@example.com', 22),
  (3, 'Lina Khelifi', 'lina@example.com', 19),
  (4, 'Amine Boudiaf', 'amine@example.com', 21);

INSERT INTO instructors (instructor_id, name, department) VALUES
  (1, 'Dr. Nadia Haddad', 'Computer Science'),
  (2, 'Prof. Omar Ziani', 'Software Engineering'),
  (3, 'Dr. Samir Toumi', 'Mathematics');

INSERT INTO courses (course_id, title, credits, instructor_id) VALUES
  (1, 'Database Systems', 4, 1),
  (2, 'Web Development', 3, 2),
  (3, 'Discrete Mathematics', 3, 3),
  (4, 'Operating Systems', 4, 1);

INSERT INTO enrollments (student_id, course_id, grade) VALUES
  (1, 1, 'A'),
  (1, 2, 'B'),
  (2, 1, 'B'),
  (3, 3, 'A'),
  (2, 4, NULL);

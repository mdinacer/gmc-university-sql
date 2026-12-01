-- University Information System Schema (3NF)

CREATE TABLE students (
  student_id INT PRIMARY KEY,
  name VARCHAR(100) NOT NULL,
  email VARCHAR(150) NOT NULL UNIQUE,
  age INT NOT NULL CHECK (age > 17)
);

CREATE TABLE instructors (
  instructor_id INT PRIMARY KEY,
  name VARCHAR(100) NOT NULL,
  department VARCHAR(100) NOT NULL
);

CREATE TABLE courses (
  course_id INT PRIMARY KEY,
  title VARCHAR(150) NOT NULL UNIQUE,
  credits INT NOT NULL CHECK (credits BETWEEN 1 AND 6),
  instructor_id INT NOT NULL,
  FOREIGN KEY (instructor_id) REFERENCES instructors(instructor_id)
    ON UPDATE CASCADE
    ON DELETE RESTRICT
);

CREATE TABLE enrollments (
  student_id INT NOT NULL,
  course_id INT NOT NULL,
  grade CHAR(1) CHECK (grade IN ('A', 'B', 'C', 'D', 'F') OR grade IS NULL),
  PRIMARY KEY (student_id, course_id),
  FOREIGN KEY (student_id) REFERENCES students(student_id)
    ON UPDATE CASCADE
    ON DELETE CASCADE,
  FOREIGN KEY (course_id) REFERENCES courses(course_id)
    ON UPDATE CASCADE
    ON DELETE CASCADE
);

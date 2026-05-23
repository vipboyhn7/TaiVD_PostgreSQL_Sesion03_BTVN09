CREATE DATABASE schoolDB;

CREATE TABLE students
(
    student_id   SERIAL PRIMARY KEY,
    student_name VARCHAR(100) NOT NULL,
    dob          DATE
);

CREATE TABLE courses
(
    course_id   SERIAL PRIMARY KEY,
    course_name VARCHAR(100),
    credits     INT
);

CREATE TABLE enrollments
(
    enrollment_id SERIAL PRIMARY KEY,
    course_id     INT,
    student_id    INT,
    grade         CHAR(1) CHECK ( grade IN ('A', 'B', 'C', 'D', 'F') ),
    CONSTRAINT students_enrollments FOREIGN KEY (student_id) REFERENCES students (student_id),
    CONSTRAINT courses_enrollment FOREIGN KEY (course_id) REFERENCES courses (course_id)
);


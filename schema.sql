-- Create schema
CREATE SCHEMA IF NOT EXISTS college;

SET search_path = college, public;

-- Departments
CREATE TABLE college.departments (
    id SERIAL PRIMARY KEY,
    code VARCHAR(10) NOT NULL UNIQUE,
    name VARCHAR(150) NOT NULL,
    head_instructor_id INT
);

-- Instructors
CREATE TABLE college.instructors (
    id SERIAL PRIMARY KEY,
    employee_no VARCHAR(32) UNIQUE NOT NULL,
    first_name VARCHAR(80) NOT NULL,
    last_name VARCHAR(80) NOT NULL,
    email VARCHAR(200) UNIQUE,
    phone VARCHAR(30),
    department_id INT REFERENCES college.departments(id),
    hire_date DATE
);

-- Students
CREATE TABLE college.students (
    id SERIAL PRIMARY KEY,
    student_no VARCHAR(32) UNIQUE NOT NULL,
    first_name VARCHAR(80) NOT NULL,
    last_name VARCHAR(80) NOT NULL,
    dob DATE,
    gender VARCHAR(12),
    email VARCHAR(200) UNIQUE,
    phone VARCHAR(30),
    address TEXT,
    department_id INT REFERENCES college.departments(id),
    admission_date DATE,
    status VARCHAR(30) DEFAULT 'active'
);

-- Courses
CREATE TABLE college.courses (
    id SERIAL PRIMARY KEY,
    code VARCHAR(20) NOT NULL UNIQUE,
    title VARCHAR(200) NOT NULL,
    credits NUMERIC(3,1) NOT NULL DEFAULT 3.0,
    department_id INT REFERENCES college.departments(id),
    description TEXT
);

-- Classrooms
CREATE TABLE college.classrooms (
    id SERIAL PRIMARY KEY,
    building VARCHAR(100),
    room_no VARCHAR(20),
    capacity INT DEFAULT 0
);

-- Course offerings (a course in a semester/year)
CREATE TABLE college.course_offerings (
    id SERIAL PRIMARY KEY,
    course_id INT REFERENCES college.courses(id) ON DELETE CASCADE,
    instructor_id INT REFERENCES college.instructors(id),
    semester VARCHAR(20) NOT NULL,  -- e.g. 'Fall'
    year INT NOT NULL,
    section VARCHAR(10),
    capacity INT,
    classroom_id INT REFERENCES college.classrooms(id),
    start_date DATE,
    end_date DATE,
    UNIQUE(course_id, semester, year, section)
);

-- Enrollments
CREATE TABLE college.enrollments (
    id SERIAL PRIMARY KEY,
    offering_id INT REFERENCES college.course_offerings(id) ON DELETE CASCADE,
    student_id INT REFERENCES college.students(id) ON DELETE CASCADE,
    enroll_date DATE DEFAULT CURRENT_DATE,
    status VARCHAR(30) DEFAULT 'enrolled', -- enrolled, dropped, completed
    CONSTRAINT unique_enrollment UNIQUE (offering_id, student_id)
);

-- Grades
CREATE TABLE college.grades (
    id SERIAL PRIMARY KEY,
    enrollment_id INT UNIQUE REFERENCES college.enrollments(id) ON DELETE CASCADE,
    grade VARCHAR(5),   -- e.g. A, B+, 85
    grade_points NUMERIC(4,2),
    recorded_on TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Simple users and roles for app auth
CREATE TABLE college.roles (
    id SERIAL PRIMARY KEY,
    name VARCHAR(50) UNIQUE NOT NULL
);

CREATE TABLE college.users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    full_name VARCHAR(200),
    email VARCHAR(200),
    role_id INT REFERENCES college.roles(id)
);

-- Sample data
INSERT INTO college.roles (name) VALUES ('admin'), ('instructor'), ('student');

INSERT INTO college.departments (code, name) VALUES
('CS', 'Computer Science'),
('MATH', 'Mathematics'),
('ENG', 'English');

INSERT INTO college.instructors (employee_no, first_name, last_name, email, department_id, hire_date) VALUES
('E1001','Alice','Nguyen','alice.nguyen@example.edu', 1, '2018-08-15'),
('E1002','Robert','Chen','robert.chen@example.edu', 2, '2019-01-10');

INSERT INTO college.classrooms (building, room_no, capacity) VALUES
('Main','101',40),
('Science','B12',60);

INSERT INTO college.courses (code, title, credits, department_id, description) VALUES
('CS101','Introduction to Programming',3.0,1,'Basics of programming in Python'),
('CS201','Data Structures',3.5,1,'Lists, trees, hash tables'),
('MATH101','Calculus I',4.0,2,'Limits, derivatives, integrals');

INSERT INTO college.students (student_no, first_name, last_name, dob, email, department_id, admission_date) VALUES
('S2025001','John','Doe','2004-05-12','john.doe@example.edu',1,'2025-08-20'),
('S2025002','Sara','Khan','2003-11-02','sara.khan@example.edu',2,'2025-08-20');

-- Offerings
INSERT INTO college.course_offerings (course_id, instructor_id, semester, year, section, capacity, classroom_id, start_date, end_date) VALUES
(1, 1, 'Fall', 2025, 'A', 40, 1, '2025-09-01', '2025-12-15'),
(2, 1, 'Fall', 2025, 'A', 35, 2, '2025-09-01', '2025-12-15');

-- Enrollments
INSERT INTO college.enrollments (offering_id, student_id) VALUES
(1, 1),
(1, 2),
(2, 1);

-- Grades
INSERT INTO college.grades (enrollment_id, grade, grade_points) VALUES
(1, 'A', 4.00),
(2, 'B+', 3.33);

-- Set head of department
UPDATE college.departments SET head_instructor_id = 1 WHERE id = 1;
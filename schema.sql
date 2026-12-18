-- =====================================================
-- Schema: Online Course Enrollment Database (PostgreSQL)
-- =====================================================

DROP TABLE IF EXISTS enrollments;
DROP TABLE IF EXISTS courses;
DROP TABLE IF EXISTS students;

CREATE TABLE students (
  student_id      INT PRIMARY KEY,
  first_name      VARCHAR(50),
  last_name       VARCHAR(50),
  email           VARCHAR(100),
  phone           VARCHAR(20) NULL,
  country         VARCHAR(50),
  enrollment_date DATE
);

CREATE TABLE courses (
  course_id      INT PRIMARY KEY,
  course_title   VARCHAR(150),
  category       VARCHAR(50),
  price          DECIMAL(10,2),
  instructor     VARCHAR(100),
  published_year INT
);

CREATE TABLE enrollments (
  enrollment_id       INT PRIMARY KEY,
  student_id          INT REFERENCES students(student_id),
  course_id           INT REFERENCES courses(course_id),
  enrollment_date     DATE,
  progress_percentage INT NULL,
  paid_amount         DECIMAL(10,2)
);


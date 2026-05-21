CREATE SCHEMA university;

CREATE TABLE university.Students (
    student_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    birth_date DATE,
    email VARCHAR(100) NOT NULL UNIQUE
);
CREATE TABLE university.Courses (
    course_id SERIAL PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL,
    credits INT
);
-- Bảng đăng kí ( 1:N Students, Courses)
CREATE TABLE university.Enrollments (
    enrollment_id SERIAL PRIMARY KEY,
    student_id    INT REFERENCES university.Students (student_id),
    course_id     INT REFERENCES university.Courses (course_id),
    enroll_date   DATE
);
ALTER TABLE university.Students
ADD CONSTRAINT chk_student_age
    CHECK (EXTRACT(YEAR FROM AGE(CURRENT_DATE, birth_date)) >= 18);
/* AGE(CURRENT_DATE, birth_date): ngày hiện tại trừ ngày sinh nhật
   EXTRACT(YEAR FROM...): Lấy năm th
 */
-- Xóa 3 bảng Students, Courses, Enrollments
DROP TABLE university.Enrollments;
DROP TABLE university.Students;
DROP TABLE university.Courses;




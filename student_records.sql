-- Creating the students' database
CREATE DATABASE student_records_db;
USE student_records_db;



-- CREATING TABLES


-- create the departments table,
CREATE TABLE departments (
    dept_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    code VARCHAR(20) NOT NULL UNIQUE
);


-- create the programs table for programs like IT, Computer Science
CREATE TABLE programs (
    program_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    duration_years INT NOT NULL,
    dept_id INT,
    FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);


-- create the students' table
CREATE TABLE students (
    student_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    dob DATE NOT NULL,
    gender ENUM('Male','Female','Other') NOT NULL,
    email VARCHAR(150) UNIQUE,
    phone VARCHAR(30),
    program_id INT,
    admission_year YEAR NOT NULL,
    FOREIGN KEY (program_id) REFERENCES programs(program_id)
);


-- create the staff table
CREATE TABLE staff (
    staff_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    role ENUM('Lecturer','Admin','Registrar','Support') NOT NULL,
    email VARCHAR(150) UNIQUE,
    phone VARCHAR(30),
    dept_id INT,
    FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);


-- creating the courses table
CREATE TABLE courses (
    course_id INT AUTO_INCREMENT PRIMARY KEY,
    code VARCHAR(20) NOT NULL UNIQUE,
    title VARCHAR(150) NOT NULL,
    credit_hours INT NOT NULL,
    dept_id INT,
    FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);


-- create table for assigning courses to lecturers
CREATE TABLE course_assignments (
    staff_id INT,
    course_id INT,
    semester VARCHAR(5) NOT NULL CHECK (semester IN ('one','two')), -- First or Second semester
    year YEAR NOT NULL,
    PRIMARY KEY (staff_id, course_id, semester, year),
    FOREIGN KEY (staff_id) REFERENCES staff(staff_id) ON DELETE CASCADE,
    FOREIGN KEY (course_id) REFERENCES courses(course_id) ON DELETE CASCADE
);


-- create course enrollments table
CREATE TABLE enrollments (
    student_id INT,
    course_id INT,
    semester VARCHAR(5) NOT NULL CHECK (semester IN ('one','two')), -- First or Second semester
    year YEAR NOT NULL,
    grade CHAR(2),
    PRIMARY KEY (student_id, course_id, semester, year),
    FOREIGN KEY (student_id) REFERENCES students(student_id) ON DELETE CASCADE,
    FOREIGN KEY (course_id) REFERENCES courses(course_id) ON DELETE CASCADE
);

-- creating attendance table
CREATE TABLE attendance (
    attendance_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    date DATE NOT NULL,
    status ENUM('Present','Absent','Excused') NOT NULL,
    FOREIGN KEY (student_id) REFERENCES students(student_id) ON DELETE CASCADE,
    FOREIGN KEY (course_id) REFERENCES courses(course_id) ON DELETE CASCADE
);


-- create table for fees
CREATE TABLE fees (
    fee_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT NOT NULL,
    amount DECIMAL(10,2) NOT NULL,
    due_date DATE NOT NULL,
    status ENUM('Pending','Paid','Overdue') DEFAULT 'Pending',
    FOREIGN KEY (student_id) REFERENCES students(student_id) ON DELETE CASCADE
);


-- create table for fee payment options
CREATE TABLE payments (
    payment_id INT AUTO_INCREMENT PRIMARY KEY,
    fee_id INT NOT NULL,
    amount DECIMAL(10,2) NOT NULL,
    payment_date DATE NOT NULL,
    method ENUM('Cash','Card','Bank','MobileMoney') DEFAULT 'Cash',
    FOREIGN KEY (fee_id) REFERENCES fees(fee_id) ON DELETE CASCADE
);



-- INSERTING DATA INTO THE RESPECTIVE TABLES

-- inserting into departments table
INSERT INTO departments (name, code) 
VALUES
    ('Computer Science','CS'),
    ('Business Administration','BA'),
    ('Electrical Engineering','EE'),
    ('Education','EDU'),
    ('Health Sciences','HS');


-- inserting into programs table 
INSERT INTO programs (name, 
                     duration_years, 
                     dept_id) 
VALUES
    ('BSc Computer Science',4,1),
    ('BBA Business Administration',3,2),
    ('BSc Electrical Engineering',5,3),
    ('BEd Education',4,4),
    ('BSc Nursing',4,5);
    

-- inserting into students table
INSERT INTO students (first_name,
                      last_name,
                      dob,
                      gender,
                      email,
                      phone,
                      program_id,
                      admission_year) 
VALUES
        ('John','Doe','2002-05-12','Male','john.doe@example.com','0700000001',1,2021),
        ('Mary','Wanjiku','2001-09-23','Female','mary.wanjiku@example.com','0700000002',2,2020),
        ('Kevin','Otieno','2003-02-14','Male','kevin.otieno@example.com','0700000003',3,2022),
        ('Grace','Achieng','2000-11-08','Female','grace.achieng@example.com','0700000004',4,2019),
        ('Samuel','Kiptoo','2002-07-19','Male','samuel.kiptoo@example.com','0700000005',5,2021);


-- inserting into staffs
INSERT INTO staff (first_name,
            last_name,
            role,
            email,
            phone,
            dept_id) 
VALUES
    ('Alice','Mwangi','Lecturer','alice.mwangi@university.ac.ke','0700000006',1),
    ('Peter','Otieno','Registrar','peter.otieno@university.ac.ke','0700000007',2),
    ('James','Kariuki','Lecturer','james.kariuki@university.ac.ke','0700000008',3),
    ('Elizabeth','Njeri','Admin','elizabeth.njeri@university.ac.ke','0700000009',4),
    ('Michael','Omondi','Support','michael.omondi@university.ac.ke','0700000010',5);


-- inserting into courses
INSERT INTO courses (code,
                    title,
                    credit_hours,
                    dept_id) 
VALUES
    ('CS101','Introduction to Programming',3,1),
    ('BA201','Principles of Management',3,2),
    ('EE301','Circuits and Electronics',4,3),
    ('EDU101','Foundations of Education',3,4),
    ('HS201','Anatomy and Physiology',4,5);


-- inserting into course_assignments
INSERT INTO course_assignments (staff_id,
                                course_id,
                                semester,
                                year) 
VALUES
    (1,1,'one',2025),
    (2,2,'two',2025),
    (3,3,'one',2025),
    (4,4,'two',2025),
    (5,5,'one',2025);



-- inserting into enrollments
INSERT INTO enrollments (student_id,
                        course_id,
                        semester,
                        year,
                        grade) 
VALUES
    (1,1,'one',2025,'A'),
    (2,2,'two',2025,'B'),
    (3,3,'one',2025,'B+'),
    (4,4,'two',2025,'A-'),
    (5,5,'one',2025,'B');



-- inserting into attendance
INSERT INTO attendance (student_id,
                        course_id,
                        date,
                        status) 
VALUES
    (1,1,'2025-09-01','Present'),
    (2,2,'2025-09-01','Absent'),
    (3,3,'2025-09-01','Present'),
    (4,4,'2025-09-01','Excused'),
    (5,5,'2025-09-01','Present');



-- inserting into fees table
INSERT INTO fees (student_id,
                  amount,
                  due_date,
                  status) 
VALUES
    (1,50000,'2025-09-30','Pending'),
    (2,45000,'2025-09-30','Paid'),
    (3,60000,'2025-09-30','Overdue'),
    (4,40000,'2025-09-30','Pending'),
    (5,55000,'2025-09-30','Paid');


-- inserting into payments table
INSERT INTO payments (fee_id,amount,
                      payment_date,
                      method) 
VALUES
    (1,25000,'2025-09-05','Cash'),
    (2,45000,'2025-09-01','MobileMoney'),
    (3,30000,'2025-09-10','Bank'),
    (4,20000,'2025-09-15','Card'),
    (5,55000,'2025-09-20','MobileMoney');

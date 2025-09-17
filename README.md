# 📚 Student Records Management System (MySQL)

## 📖 Overview
This project is a **Relational Database Management System (RDBMS)** built using **MySQL** for managing student academic records.  
It is designed to model a **university/college environment**, handling departments, programs, students, staff, courses, enrollments, attendance, and fees.

---

## 🎯 Objectives
- Store and manage **student records** efficiently.
- Track **departments, programs, and courses**.
- Manage **staff assignments** to courses.
- Record **student enrollments and performance**.
- Monitor **attendance** for each student in each course.
- Handle **fees and payments** transactions.

---

## 🗂️ Database Schema

### Entities (Tables)
1. **Departments**
   - Stores academic departments (e.g., Computer Science, Business Administration).
   - Each department has unique `dept_id`, `name`, and `code`.

2. **Programs**
   - Academic programs offered under departments.
   - Linked to departments via `dept_id`.

3. **Students**
   - Personal and academic information for each student.
   - Linked to programs via `program_id`.

4. **Staff**
   - University staff (Lecturers, Admin, Registrar, Support).
   - Linked to departments via `dept_id`.

5. **Courses**
   - Courses offered under each department.
   - Each course has a unique `code` and belongs to a department.

6. **Course Assignments**
   - Maps staff to courses in a given `semester` and `year`.

7. **Enrollments**
   - Records which students enroll in which courses.
   - Tracks `semester`, `year`, and `grade`.

8. **Attendance**
   - Tracks student attendance for each course session.
   - `status` can be `Present`, `Absent`, or `Excused`.

9. **Fees**
   - Stores student fee obligations.
   - Tracks `amount`, `due_date`, and `status` (`Pending`, `Paid`, `Overdue`).

10. **Payments**
    - Records student fee payments.
    - Includes `amount`, `payment_date`, and `method` (Cash, Card, Bank, MobileMoney).

---

## 🔑 Relationships
- **One-to-Many**:
  - A department has many programs, staff, and courses.
  - A program has many students.
  - A student can have many enrollments, fees, and payments.
- **Many-to-Many**:
  - Students ↔ Courses (through `enrollments`).
  - Staff ↔ Courses (through `course_assignments`).
- **One-to-One**:
  - Each fee entry links to specific payments.

---

## 📝 Constraints
- **Primary Keys**: Auto-increment IDs for uniqueness.
- **Foreign Keys**: Maintain referential integrity (e.g., `program_id`, `dept_id`).
- **NOT NULL**: Ensures required fields are always filled.
- **UNIQUE**: Prevents duplicate values in fields like email and department codes.
- **CHECK Constraints**: Restrict semester values to `'one'` or `'two'`.

---

## 📊 Sample Data
Each table has at least **5 sample entries**:
- **Departments**: CS, BA, EE, EDU, HS  
- **Programs**: BSc CS, BBA, BSc EE, BEd, BSc Nursing  
- **Students**: 5 example students across programs  
- **Staff**: 5 example staff members in different departments  
- **Courses**: 5 courses across all departments  
- **Course Assignments**: 5 staff-course allocations  
- **Enrollments**: 5 student enrollments with grades  
- **Attendance**: 5 daily attendance records  
- **Fees**: 5 student fee entries  
- **Payments**: 5 payment transactions  

---



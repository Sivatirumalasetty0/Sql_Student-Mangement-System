# 🎓 Student Information Management System (SQL Project)

A basic, beginner-friendly SQL-based mini-project to manage student records, courses, and grades using MySQL. This system includes database creation, relational table setup with **primary & foreign keys**, CRUD operations, constraints, and **JOIN queries** for generating academic reports.

---

## 📌 Features

- ✅ Create & use the `StudentDB` database
- ✅ Relational table setup (`Students`, `Courses`, `Enrollments`)
- ✅ Primary and foreign key constraints with `ON DELETE CASCADE`
- ✅ Data validation using `CHECK` constraints
- ✅ CRUD operations (Create, Read, Update, Delete)
- ✅ Searching, sorting, and filtering records
- ✅ Aggregate functions: `COUNT()`, `GROUP BY`
- ✅ `JOIN` queries to fetch student grades and course reports

---

## 🧱 Database Schema

### 📂 Students Table

| Column       | Type        | Constraints      |
| ------------ | ----------- | ---------------- |
| student_id   | INT         | PRIMARY KEY (Auto)|
| name         | VARCHAR     | NOT NULL         |
| email        | VARCHAR     | UNIQUE, NOT NULL |
| dob          | DATE        |                  |
| gender       | VARCHAR     | CHECK ('Male', 'Female', 'Other') |

### 📚 Courses Table

| Column       | Type        | Constraints      |
| ------------ | ----------- | ---------------- |
| course_id    | INT         | PRIMARY KEY (Auto)|
| course_name  | VARCHAR     | UNIQUE, NOT NULL |
| credits      | INT         | NOT NULL         |

### 📝 Enrollments Table (Grades)

| Column         | Type        | Constraints                       |
| -------------- | ----------- | --------------------------------- |
| enrollment_id  | INT         | PRIMARY KEY (Auto)                |
| student_id     | INT         | FOREIGN KEY → Students(student_id)|
| course_id      | INT         | FOREIGN KEY → Courses(course_id)  |
| grade          | VARCHAR     | CHECK ('A', 'B', 'C', 'D', 'F', 'Pending') |

---

## 🎨 UI Template Included

For presentation purposes, a simple HTML/CSS template (`index.html` and `style.css`) is included in the project directory. You can open `index.html` in any web browser to see a mock-up of how the application would look visually.

---

## 📂 How to Run

1. Install MySQL and open any MySQL client (Workbench / CLI / phpMyAdmin).
2. Open the `Student Management System.sql` file.
3. Run the SQL script step-by-step from top to bottom.
4. Experiment with the sample `SELECT`, `UPDATE`, and `DELETE` queries to see how data relationships function!

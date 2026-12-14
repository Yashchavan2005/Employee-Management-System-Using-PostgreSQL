# Employee Management System Using PostgreSQL

## Project Information
- **Project Name:** Employee Management System
- **Database:** employee_db
- **Author:** Yash Chavan
- **Technology:** PostgreSQL
- **Language:** SQL

## Project Description
The Employee Management System is a database project developed using PostgreSQL. It is designed to manage employee and department information efficiently using SQL queries.

This project demonstrates database creation, table management, employee records management, data retrieval, and SQL operations.

## Objectives
- Create and manage employee databases.
- Store employee and department information.
- Perform CRUD operations.
- Retrieve and filter employee records.
- Calculate salary statistics.
- Generate department-wise employee reports.

## Technologies Used
- PostgreSQL
- SQL
- pgAdmin 4

## Database Structure

### 1. Departments Table
Stores department information.

| Column Name | Data Type | Constraint |
|---|---|---|
| department_id | SERIAL | PRIMARY KEY |
| department_name | VARCHAR(100) | NOT NULL, UNIQUE |
| location | VARCHAR(100) | - |

### 2. Employees Table
Stores employee information.

| Column Name | Data Type | Constraint |
|---|---|---|
| employee_id | SERIAL | PRIMARY KEY |
| employee_name | VARCHAR(100) | NOT NULL |
| email | VARCHAR(100) | UNIQUE, NOT NULL |
| age | INT | CHECK (age >= 18) |
| gender | VARCHAR(10) | - |
| salary | NUMERIC(10,2) | CHECK (salary > 0) |
| hire_date | DATE | - |
| department_id | INT | FOREIGN KEY |
| city | VARCHAR(100) | - |

## SQL Concepts Covered
1. Database Creation
2. Table Creation
3. Primary Key
4. Foreign Key
5. Constraints
6. INSERT, UPDATE, DELETE
7. SELECT
8. WHERE
9. ORDER BY
10. Aggregate Functions
11. GROUP BY
12. HAVING
13. INNER JOIN
14. LEFT JOIN
15. Subqueries
16. LIKE Operator
17. BETWEEN Operator
18. IN Operator

## Project Execution Steps
1. Install PostgreSQL and pgAdmin 4.
2. Create the `employee_db` database.
3. Connect to the `employee_db` database.
4. Open the SQL file from the `SQL` folder.
5. Execute the queries step by step.
6. Verify the results using SELECT queries.

## Project Structure

```text
Employee-Management-System-Using-PostgreSQL/
│
├── README.md
│
├── SQL/
│   └── Employee_Management_System.sql
│
└── .gitignore
```

## Author
**Yash Chavan**

GitHub: [Yashchavan2005](https://github.com/Yashchavan2005)

LinkedIn: [Yash Kumar Chavan](https://www.linkedin.com/in/yashkumarchavan)

---

**Project Status:** Completed

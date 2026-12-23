# Global Population & Geographic Insights Using SQL

![MySQL](https://img.shields.io/badge/MySQL-8.0-4479A1?style=flat&logo=mysql&logoColor=white)
![SQL](https://img.shields.io/badge/SQL-Data%20Analysis-00758F?style=flat)
![Status](https://img.shields.io/badge/Status-Completed-brightgreen?style=flat)

## Project Overview
A business-oriented SQL analytics project analysing global demographic and geographic data using the **MySQL World Sample Database** (`Country`, `City`, and `CountryLanguage` tables). The project covers end-to-end querying—from foundational exploration and relational joins to window functions, stored procedures, and automated change tracking using triggers.

## Objectives & SQL Concepts Covered

| Objective | Focus Area | Key SQL Concepts Used |
| :--- | :--- | :--- |
| **Objective 1** | Explore Country & City Information | `SELECT`, `WHERE`, `IN`, `ORDER BY`, `LIMIT` |
| **Objective 2** | Connect Multiple Tables | `INNER JOIN`, `LEFT JOIN`, `IS NULL` |
| **Objective 3** | Population Aggregation & Reporting | `COUNT()`, `SUM()`, `AVG()`, `GROUP BY`, `HAVING` |
| **Objective 4** | Advanced Data Analysis | CTEs (`WITH`), `ROW_NUMBER()`, Window `SUM()`, Correlated Subqueries |
| **Objective 5** | Automate Regular Business Reports | `CREATE PROCEDURE`, `IN` Parameters, `DELIMITER`, `CALL` |
| **Objective 6** | Maintain & Track Data Changes | Audit Tables (`AUTO_INCREMENT`, `TIMESTAMP`), `AFTER UPDATE` Triggers |

## Repository Structure

```text
├── database/
│   └── world.sql                        # MySQL World sample database dump
├── docs/
│   ├── Project_Objectives_Brief.pdf     # Original project brief & task list
│   └── SQL_Solutions_and_Outputs.pdf    # Complete queries with MySQL Workbench screenshots
├── sql/
│   └── global_population_analysis.sql   # Executable SQL script for all 6 objectives
└── README.md


# LLM Prompt Performance Analytics

A SQL Server database project that simulates the backend of a Large Language Model (LLM) analytics platform. The project stores prompt interactions, AI model responses, user feedback, and performance metrics, enabling meaningful analysis using SQL.

This project was built using **Microsoft SQL Server 2022** and **SQL Server Management Studio (SSMS)** to strengthen practical SQL skills through database design, data manipulation, and analytical querying.

---

## Project Objective

The goal of this project is to design and implement a relational database capable of storing and analyzing LLM prompt interactions. The database captures user activity, AI model performance, response quality, token usage, latency, and ratings, allowing business insights to be generated entirely with SQL.

---

## Features

* Relational database design with normalized tables
* Realistic AI prompt analytics dataset
* Primary Keys and Foreign Keys
* Data integrity using constraints
* DML operations (INSERT, UPDATE, DELETE)
* Views for reporting and analytics
* Stored Procedures
* User Defined Functions
* Triggers
* Indexes for query optimization
* Analytical SQL queries

---

## Database Schema

The project includes the following tables:

* Users
* Sessions
* AI_Models
* Prompt_Categories
* Prompts
* Responses
* Performance_Metrics
* Ratings
* Tags
* Prompt_Tags

---

## Project Structure

```text
LLM-Prompt-Performance-Analytics
│
├── 01_Create_Database.sql
├── 02_Create_Tables.sql
├── 03_Insert_Data.sql
├── 04_DML_Operations.sql
├── 05_Views.sql
├── 06_Stored_Procedures.sql
├── 07_Functions.sql
├── 08_Triggers.sql
├── 09_Indexes.sql
├── 10_Analytical_Queries.sql
└── README.md
```

---

## SQL Concepts Demonstrated

### Database Design

* Database Creation
* Table Creation
* Relationships
* Normalization
* Constraints

### Data Definition Language (DDL)

* CREATE DATABASE
* CREATE TABLE
* ALTER TABLE
* CREATE VIEW
* CREATE PROCEDURE
* CREATE FUNCTION
* CREATE TRIGGER
* CREATE INDEX

### Data Manipulation Language (DML)

* INSERT
* UPDATE
* DELETE

### Querying

* SELECT
* WHERE
* ORDER BY
* GROUP BY
* HAVING
* INNER JOIN
* LEFT JOIN
* Aggregate Functions

### Advanced SQL

* Views
* Stored Procedures
* Scalar Functions
* Triggers
* Indexes

---

## Sample Business Questions Answered

* Which AI model generates the highest average rating?
* Which users submit the most prompts?
* Which prompt categories have the highest latency?
* What is the average response time for each model?
* Which prompts consume the most tokens?
* Which sessions generate the highest activity?
* What is the average response cost per model?
* Which categories receive the best user ratings?

---

## Technologies Used

* Microsoft SQL Server 2022
* SQL Server Management Studio (SSMS)
* T-SQL

---

## Learning Outcomes

Through this project, I gained hands-on experience with:

* Designing relational databases
* Working with normalized schemas
* Writing complex SQL queries
* Building reusable Views
* Developing Stored Procedures and Functions
* Using Triggers for automation
* Creating Indexes for performance optimization
* Solving analytical business problems using SQL

---

## Future Improvements

* Add AI provider table for better normalization
* Build a Power BI dashboard using this database
* Integrate with a Python application for real-time data ingestion
* Generate synthetic prompt data automatically
* Add role-based database security

---

## Interactive Visual Dashboard

This project includes a live, zero-dependency interactive web dashboard in `dashboard/` powered directly by the parsed SQL Server dataset (`573` rows across `10` tables, `6` views, `5` stored procedures, `5` functions, `5` triggers, `6` indexes, and `40` analytical queries).

### Features
* **Overview Studio**: Global filters (Model, Category, Device, Rating), 5 KPI cards with sparklines, Model Performance comparison chart, daily Token Consumption trend, Category Performance Matrix, Feedback Sentiment donut chart, Device/Role splits, Tag breakdown, and clickable Featured Prompt details drawer.
* **Models Lab**: Cost vs Quality / Latency scatter plot, Provider breakdown, and benchmark cards for all 8 AI models.
* **SQL Views Live Explorer**: Interactive preview of all 6 SQL views with live search, column sorting, pagination, CSV export, and syntax-highlighted copyable T-SQL.
* **Schema & Objects**: Interactive 10-table ER diagram with foreign-key highlighting and sample row preview, plus a searchable library of all Stored Procedures, Functions, Triggers, Indexes, and 40 Analytical Queries.
* **Dark & Light Themes**: Toggle seamlessly from the top navigation bar.

### Run Locally
```bash
# Optional: rebuild dashboard/data.json and dashboard/data.js from the SQL files
python scripts/build_data.py

# Serve the live dashboard locally
python -m http.server 4173 --bind 127.0.0.1 --directory dashboard
```
Then open `http://127.0.0.1:4173` in your browser.

---

## Author

**Sweta Das**

MCA Graduate

SQL | Data Analytics | Database Systems

---

## License

This project is intended for educational and portfolio purposes.

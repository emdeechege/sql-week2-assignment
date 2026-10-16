# SQL Fundamentals

Practical PostgreSQL examples for transforming data, combining tables, and answering analytical questions across education, healthcare, and retail datasets.

**Author:** Tom Chege  
**Technologies:** PostgreSQL · SQL · PL/pgSQL

## Overview

This project demonstrates SQL skills from text formatting and summary statistics to window functions, reusable database logic, and transactions. Queries are grouped by topic, with comments explaining the questions they explore.

The sales and inventory script extends these fundamentals to questions about customer spending, product performance, revenue trends, and stock availability.

## Explore the SQL

| Topic | Techniques demonstrated | File |
| --- | --- | --- |
| String functions | Format names, change letter case, measure text length, and extract characters | [String functions](part_1_string_functions.sql) |
| Numeric functions | Round marks, apply percentage increases, and calculate summary statistics | [Numeric functions](part_2_number_functions.sql) |
| Dates and times | Extract date components, calculate ages, and format dates | [Date and time functions](part_3_datetime.sql) |
| Joins | Combine patient, doctor, appointment, and prescription records; identify patients without appointments | [Joins](part_4_joins.sql) |
| Window functions | Rank results, create performance bands, calculate student averages, and compare successive results | [Window functions](part_5_window_functions.sql) |
| Set operations | Combine and compare records across school and hospital datasets with `UNION`, `UNION ALL`, and `INTERSECT` | [Set operations](part_6_set_operators.sql) |
| Sales and inventory | Define related tables, load sample data, analyze sales, and explore views, functions, procedures, indexes, and transactions | [Sales and inventory](data/Sales_inventory%20master%20document.sql) |

## Included datasets

All three datasets are provided as plain SQL scripts in `data/`, with table definitions and sample records.

| Dataset | Setup file | Used by |
| --- | --- | --- |
| Nairobi Academy | [School dataset](data/nairobi_academy.sql) | String, numeric, date, and window functions; set operations |
| City Hospital | [Hospital dataset](data/city_hospital.sql) | Joins and set operations |
| Sales and inventory | [Sales dataset](data/sales.sql) | Retail analysis and database programming |

The sales and inventory master document contains the extended analytical queries and database programming examples.

## Data models

| Dataset | Schema | Tables | Focus |
| --- | --- | --- | --- |
| School | `nairobi_academy` | `students`, `subjects`, `exam_results` | Student details and exam performance |
| Hospital | `city_hospital` | `patients`, `doctors`, `departments`, `appointments`, `prescriptions` | Patient appointments and care relationships |
| Sales and inventory | `sales` | `customers`, `products`, `sales`, `inventory` | Customer purchases, revenue, and stock levels |

In the retail model, sales reference customers and products through foreign keys, while inventory records reference products by `product_id`.

## Selected examples

### Compare each result with a student's average

This query preserves individual exam results while adding a summary for each student.

```sql
SELECT
    student_id,
    marks,
    ROUND(AVG(marks) OVER (PARTITION BY student_id), 2) AS student_avg
FROM nairobi_academy.exam_results;
```

### Find patients without appointments

A left join keeps every patient in scope; filtering for a missing appointment identifies those without a matching record.

```sql
SELECT
    p.full_name AS patient_name,
    p.city
FROM city_hospital.patients AS p
LEFT JOIN city_hospital.appointments AS a
    ON p.patient_id = a.patient_id
WHERE a.patient_id IS NULL;
```

## Getting started

Use a local PostgreSQL database and a SQL client such as `psql`, pgAdmin, or DBeaver.

1. Download or clone this repository and connect your SQL client to a fresh practice database.
2. Load the datasets into the **same database** so the set operations can query both the school and hospital schemas. With `psql`, replace `sql_fundamentals` with your database name:

   ```sh
   psql -d sql_fundamentals -v ON_ERROR_STOP=1 -f data/nairobi_academy.sql
   psql -d sql_fundamentals -v ON_ERROR_STOP=1 -f data/city_hospital.sql
   psql -d sql_fundamentals -v ON_ERROR_STOP=1 -f data/sales.sql
   ```

   In pgAdmin or DBeaver, open each file and execute it against that database. The school dataset contains 10 students, 10 subjects, and 10 exam results. The hospital dataset contains 10 records in each table. The retail dataset contains 50 customers, 15 products, 15 sales, and 15 inventory records.

3. Open the topic files and run queries individually. Parts 1–3 and 5 use the school schema, Part 4 uses the hospital schema, and Part 6 uses both. Each file sets its session's `search_path`.
4. For retail analysis, open the [sales and inventory master document](data/Sales_inventory%20master%20document.sql). After loading `data/sales.sql`, start with the numbered analytical queries following the setup section and run this in the same session first:

   ```sql
   SET search_path TO sales;
   ```

   The master document also contains its original setup section under a separate schema. Skip that section when working with the standalone sales dataset.
5. Compare results with the query comments and experiment with filters, ordering, and grouping.

Run dataset setup once in a fresh practice database; the scripts are not designed for repeated execution. The master document includes updates, schema changes, and transaction examples alongside analytical queries. Some sections remain incomplete or differ from their comments, so review each section before treating it as a reference solution.

## Further reading

[Understanding SQL Window Functions](https://dev.to/tom_chege/understanding-sql-window-functions-2hp3) — a companion article on window functions.

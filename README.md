# Task 1 - Database Schema (Library Management System)

This project is part of my **SQL Developer Internship at Elevate Labs**.  
It implements a **Library Management System** schema in Oracle SQL with DDL (schema), DML (sample data), and verification queries.

---

## Project structure

- `schema_oracle.sql` — DDL: CREATE TABLE statements (Oracle-compatible).  
- `sample_data_oracle.sql` — DML: INSERT sample data (authors, books, members, borrowings).  
- `verification_queries.sql` — SELECT & JOIN queries to verify the schema.  
- `ER/er_diagram.png` — ER diagram image (exported).  
- `screenshots/` — screenshots of query results:
  - `books_with_authors.png`
  - `borrowings_with_members.png`
  - `select_authors.png`

---

## ER Diagram

![ER Diagram](ER/er_diagram.png)

---

## How to run

1. Open [Oracle Live SQL](https://livesql.oracle.com) **or** any Oracle client.  
2. Execute files in this order:
   1. `schema_oracle.sql` — creates the tables and constraints.  
   2. `sample_data_oracle.sql` — inserts sample rows to test relationships.  
   3. `verification_queries.sql` — run the verification queries and check outputs.  

> **Note:** This repository contains the Oracle-ready version. If you need a MySQL version, I can add `schema_mysql.sql` on request.

---

## Key queries (paste into your SQL worksheet)

**Show all authors**
```sql
SELECT * FROM authors;

SELECT b.title, a.name AS author
FROM books b
JOIN book_authors ba ON b.book_id = ba.book_id
JOIN authors a ON ba.author_id = a.author_id;

SELECT m.name AS member, b.title AS book, br.borrow_date, br.due_date, br.status
FROM borrowings br
JOIN members m ON br.member_id = m.member_id
JOIN books b ON br.book_id = b.book_id;

---
## Sample outputs

- Books with Authors  
  ![Books with Authors](books_with_authors.png)

- Borrowings  
  ![Borrowings](borrowings_with_members.png)

- Authors  
  ![Authors](select_authors.png)

---

## Author
- **Sachin Dimri**  
- SQL Developer Intern — Elevate Labs


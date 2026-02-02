# Danny’s Diner SQL Case Study 🍜

This project analyzes customer purchasing behavior at **Danny’s Diner** using SQL.
The objective is to answer key business questions related to customer spending,
visit frequency, menu popularity, and the impact of a loyalty membership program.

This case study is part of the **8 Week SQL Challenge** and is implemented using **MySQL**.

---

## 📊 Business Objective

Danny wants to understand:
- How much each customer spends
- How often customers visit
- Which menu items are most popular
- Customer behavior before and after joining the membership program
- How loyalty points should be calculated

These insights help improve menu strategy, customer retention, and rewards planning.

---

## 🗂 Dataset Overview

The database contains **three tables**:

### `sales`
Records every purchase made by customers.
- `customer_id`
- `order_date`
- `product_id`

### `menu`
Contains menu item details.
- `product_id`
- `product_name`
- `price`

### `members`
Stores loyalty program information.
- `customer_id`
- `join_date`

---

## 🛠 Tools & Skills Used

- **MySQL**
- **MySQL Workbench**
- SQL Concepts:
  - JOINs
  - GROUP BY & Aggregations
  - Subqueries
  - CASE WHEN
  - Window Functions (DENSE_RANK)
  - Date filtering and comparisons

---

## 📁 Project Structure


---

## 📌 Questions Answered

1. Total amount spent by each customer  
2. Number of days each customer visited  
3. First item purchased by each customer  
4. Most purchased item overall  
5. Most popular item for each customer  
6. First item purchased after becoming a member  
7. Item purchased just before becoming a member  
8. Total items and amount spent before membership  
9. Loyalty points earned with sushi multiplier  
10. Points earned with first-week membership bonus  

Each question is clearly labeled and solved in `queries.sql`.

---

## 🔍 Key Insights

- Sushi generates higher loyalty points due to a 2× multiplier.
- Customers show increased value after joining the membership program.
- A small number of menu items drive the majority of sales.

---

## 🚀 How to Run This Project

1. Open **MySQL Workbench**
2. Run `schema.sql` to create tables and insert data
3. Run queries from `queries.sql`
4. Review results for each business question

---

## 📈 What This Project Demonstrates

- Ability to translate business questions into SQL queries
- Strong understanding of relational databases
- Clean, readable, and well-documented SQL
- Portfolio-ready SQL analysis project

---

## 👤 Author

**Ronit Bhatia**  
Aspiring Data Analyst | SQL | Data Analysis

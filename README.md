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

## 📊 Sample Outputs

Below are example outputs from selected queries to demonstrate
the insights generated from the analysis.

---

### Total Amount Spent by Each Customer

| customer_id | total_spent |
|------------|-------------|
| A          | 76          |
| B          | 74          |
| C          | 36          |

---

### Most Popular Item for Each Customer

| customer_id | product_name | purchase_count |
|------------|--------------|----------------|
| A          | ramen        | 3              |
| B          | curry        | 2              |
| C          | ramen        | 3              |

---

### Loyalty Points Summary

| customer_id | total_points |
|------------|--------------|
| A          | 860          |
| B          | 940          |
| C          | 360          |

These outputs highlight customer spending patterns,
item preferences, and the effect of loyalty reward rules.

---

## 🚀 How to Run This Project

1. Open **MySQL Workbench**
2. Run `schema.sql` to create the database and insert data
3. Run queries from `queries.sql`
4. Review outputs for each business question

---

## 📈 What This Project Demonstrates

- Translating business problems into SQL queries
- Strong understanding of relational databases
- Clean, readable, and well-documented SQL
- A portfolio-ready SQL analytics project

---

## 👤 Author

**Ronit Bhatia**  
Aspiring Data Analyst | SQL | Data Analysis


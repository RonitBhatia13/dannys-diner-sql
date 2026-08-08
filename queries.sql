-- ============================================================
-- DANNY'S DINER - SQL CASE STUDY
-- MySQL
-- ============================================================

-- Database tables assumed:
-- sales(customer_id, order_date, product_id)
-- menu(product_id, product_name, price)
-- members(customer_id, join_date)


-- ============================================================
-- Q1. What is the total amount each customer spent at the restaurant?
-- ============================================================

SELECT 
    s.customer_id,
    SUM(m.price) AS total_amount_spent
FROM sales s
JOIN menu m
    ON s.product_id = m.product_id
GROUP BY s.customer_id
ORDER BY s.customer_id;


-- ============================================================
-- Q2. How many days has each customer visited the restaurant?
-- ============================================================

SELECT 
    customer_id,
    COUNT(DISTINCT order_date) AS days_visited
FROM sales
GROUP BY customer_id
ORDER BY customer_id;


-- ============================================================
-- Q3. What was the first item from the menu purchased by each customer?
-- ============================================================

SELECT
    s.customer_id,
    s.order_date,
    m.product_name
FROM sales s
JOIN menu m
    ON s.product_id = m.product_id
WHERE s.order_date = (
    SELECT MIN(s2.order_date)
    FROM sales s2
    WHERE s2.customer_id = s.customer_id
)
ORDER BY s.customer_id;


-- ============================================================
-- Q4. What is the most purchased item on the menu and
-- how many times was it purchased?
-- ============================================================

SELECT
    m.product_name,
    COUNT(*) AS times_purchased
FROM sales s
JOIN menu m
    ON s.product_id = m.product_id
GROUP BY m.product_name
ORDER BY times_purchased DESC
LIMIT 1;


-- ============================================================
-- Q5. Which item was the most popular for each customer?
-- ============================================================

WITH item_counts AS (
    SELECT
        s.customer_id,
        m.product_name,
        COUNT(*) AS purchase_count
    FROM sales s
    JOIN menu m
        ON s.product_id = m.product_id
    GROUP BY
        s.customer_id,
        m.product_name
),
ranked_items AS (
    SELECT
        customer_id,
        product_name,
        purchase_count,
        RANK() OVER (
            PARTITION BY customer_id
            ORDER BY purchase_count DESC
        ) AS item_rank
    FROM item_counts
)
SELECT
    customer_id,
    product_name,
    purchase_count
FROM ranked_items
WHERE item_rank = 1
ORDER BY customer_id;


-- ============================================================
-- Q6. Which item was purchased first by the customer
-- after they became a member?
-- ============================================================

SELECT
    s.customer_id,
    s.order_date,
    m.product_name
FROM sales s
JOIN members mem
    ON s.customer_id = mem.customer_id
JOIN menu m
    ON s.product_id = m.product_id
WHERE s.order_date >= mem.join_date
  AND s.order_date = (
      SELECT MIN(s2.order_date)
      FROM sales s2
      WHERE s2.customer_id = s.customer_id
        AND s2.order_date >= mem.join_date
  )
ORDER BY s.customer_id;


-- ============================================================
-- Q7. Which item was purchased just before the customer
-- became a member?
-- ============================================================

SELECT
    s.customer_id,
    s.order_date,
    m.product_name
FROM sales s
JOIN members mem
    ON s.customer_id = mem.customer_id
JOIN menu m
    ON s.product_id = m.product_id
WHERE s.order_date < mem.join_date
  AND s.order_date = (
      SELECT MAX(s2.order_date)
      FROM sales s2
      WHERE s2.customer_id = s.customer_id
        AND s2.order_date < mem.join_date
  )
ORDER BY s.customer_id;


-- ============================================================
-- Q8. What is the total number of items and amount spent
-- for each member before they became a member?
-- ============================================================

SELECT
    s.customer_id,
    COUNT(*) AS total_items,
    SUM(m.price) AS total_amount_spent
FROM sales s
JOIN members mem
    ON s.customer_id = mem.customer_id
JOIN menu m
    ON s.product_id = m.product_id
WHERE s.order_date < mem.join_date
GROUP BY s.customer_id
ORDER BY s.customer_id;


-- ============================================================
-- Q9. If each $1 spent equates to 10 points and sushi has
-- a 2x points multiplier, how many points would each
-- customer have?
-- ============================================================

SELECT
    s.customer_id,
    SUM(
        CASE
            WHEN m.product_name = 'sushi'
                THEN m.price * 20
            ELSE m.price * 10
        END
    ) AS total_points
FROM sales s
JOIN menu m
    ON s.product_id = m.product_id
GROUP BY s.customer_id
ORDER BY s.customer_id;


-- ============================================================
-- Q10. In the first week after joining, including the join date,
-- customers earn 2x points on all items.
-- How many points do customers have at the end of January?
-- ============================================================

SELECT
    s.customer_id,
    SUM(
        CASE
            WHEN s.order_date BETWEEN mem.join_date
                                  AND DATE_ADD(mem.join_date, INTERVAL 6 DAY)
                THEN m.price * 20

            WHEN m.product_name = 'sushi'
                THEN m.price * 20

            ELSE m.price * 10
        END
    ) AS total_points
FROM sales s
JOIN members mem
    ON s.customer_id = mem.customer_id
JOIN menu m
    ON s.product_id = m.product_id
WHERE s.order_date <= '2021-01-31'
GROUP BY s.customer_id
ORDER BY s.customer_id;

-- ============================================================
--   ASSIGNMENT 03 — GROUP BY, HAVING & SUBQUERIES
--   Database  : BikeStores
--   Topics    : GROUP BY · Aggregate Functions · HAVING
--               Subqueries · JOINs with GROUP BY
-- ============================================================


-- ============================================================
--  SECTION A — GROUP BY & AGGREGATE FUNCTIONS
-- ============================================================

-- Q1.
-- Count the total number of orders placed by each customer.
-- Show customer_id and order_count.
-- Sort by order_count descending.

SELECT
    customer_id,
    COUNT(order_id) AS total_order
FROM
    sales.orders
GROUP BY
    customer_id
ORDER BY
    total_order DESC;


-- Q2.
-- For each store, find the total number of orders placed.
-- Show store_id and total_orders.

SELECT store_id, COUNT(order_id) as total_orders FROM sales.orders
GROUP BY store_id

-- Q3.
-- Calculate the net revenue per order.
-- Net revenue formula: SUM( quantity * list_price * (1 - discount) )
-- Show order_id and net_revenue, sorted by net_revenue descending.
-- (Hint: use sales.order_items)

SELECT
    order_id,
    SUM(quantity * list_price * (1 - discount))
FROM
    sales.order_items
GROUP BY order_id

-- Q4.
-- Find the average list price of products in each category.
-- Show category_id and avg_price (rounded to 2 decimal places).
-- (Hint: use ROUND())

SELECT pc.category_id, ROUND(avg(pp.list_price), 2) as avg_price FROM production.categories pc
LEFT JOIN production.products pp
ON pc.category_id = pp.category_id
GROUP BY pc.category_id

-- Q5.
-- Find the total number of orders placed in each year.
-- Show order_year and total_orders, sorted by order_year.
-- (Hint: use YEAR(order_date))

SELECT
    COUNT(order_id) as total_orders,
    YEAR(order_date) as order_year
FROM
    sales.orders
GROUP BY 
    YEAR(order_date)


-- ============================================================
--  SECTION B — HAVING CLAUSE
-- ============================================================

-- Q6.
-- Find customers who have placed MORE than 5 orders in total.
-- Show customer_id and order_count.

SELECT
    sc.customer_id,
    COUNT(so.order_id)
FROM 
    sales.customers sc
LEFT JOIN sales.orders so
ON
    sc.customer_id = so.customer_id
GROUP BY
    sc.customer_id
HAVING 
    COUNT(so.order_id) > 2
    

-- Q7.
-- Find categories where the AVERAGE list price is greater than $1,500.
-- Show category_id and avg_price.

SELECT
    pc.category_id,
    avg(pp.list_price) as ang_price
FROM
    production.categories pc
LEFT JOIN production.products pp
ON
    pc.category_id = pp.category_id
GROUP BY
    pc.category_id
HAVING
    avg(pp.list_price) > $1500

-- Q8.
-- Find customers who placed at least 2 orders in the year 2017.
-- Show customer_id, order_year, and order_count.

SELECT
    sc.customer_id, COUNT(so.order_id) as total_order, YEAR(so.order_date) year FROM sales.customers sc
INNER join sales.orders so
ON sc.customer_id = so.customer_id
GROUP BY sc.customer_id,  YEAR(so.order_date)
HAVING (COUNT(so.order_id) > 1) AND (YEAR(so.order_date) =  2017)

-- ============================================================
--  SECTION C — SUBQUERIES
-- ============================================================

-- Q9.
-- Find all orders placed by customers who live in 'Houston'.
-- Use a subquery to get the customer_ids first.
-- Show all columns from sales.orders.

SELECT * FROM sales.orders
WHERE customer_id IN (
SELECT
    customer_id
FROM
    sales.customers
WHERE city =  'Houston')

-- Q10.
-- Find all products whose list_price is greater than the
-- AVERAGE list_price of ALL products.
-- Show product_name and list_price.

SELECT
    product_name,
    list_price
FROM
    production.products
WHERE list_price > (SELECT avg(list_price) FROM production.products)

-- Q11.
-- Find all products that belong to the category 'Mountain Bikes'
-- or 'Road Bikes'. Use a subquery on production.categories.
-- Show product_name and list_price.

SELECT
    product_name,
    list_price
FROM
    production.products
WHERE
    category_id IN (
    SELECT
        category_id
    FROM
        production.categories
    WHERE  category_name IN ('Mountain Bikes','Road Bikes' ))

-- Q12.
-- Find all customers who have NEVER placed an order.
-- Show customer_id, first_name, and last_name.
-- (Hint: use NOT IN with a subquery on sales.orders)

SELECT customer_id, first_name, last_name FROM sales.customers
WHERE customer_id NOT IN (SELECT customer_id FROM sales.orders)

-- ============================================================
--  SECTION D — JOINs WITH GROUP BY
-- ============================================================

-- Q13.
-- Find the total number of orders per city (customer's city).
-- Join sales.orders with sales.customers.
-- Show city and total_orders, sorted by total_orders descending.

SELECT c.city, COUNT(o.order_id) as total_orders FROM sales.customers c
LEFT JOIN sales.orders o
ON c.customer_id = o.customer_id
GROUP BY c.city
ORDER BY COUNT(o.order_id)

-- Q14.
-- For each staff member, count how many orders they handled.
-- Join sales.orders with sales.staffs.
-- Show staff full name (first_name + ' ' + last_name) as staff_name
-- and order_count, sorted by order_count descending.

SELECT 
    ss.first_name + ' ' + ss.last_name as full_Name,
    COUNT(so.order_id) as total_orders 
FROM
    sales.orders so
LEFT JOIN sales.staffs ss
ON
    so.staff_id = ss.staff_id
GROUP BY
    ss.first_name + ' ' + ss.last_name
ORDER BY COUNT(so.order_id) DESC;

-- Q15. (BONUS — Multi-concept)
-- Find customers who have spent more than $10,000 in total.
-- Join sales.customers → sales.orders → sales.order_items.
-- Show customer full name as customer_name and total_spent.
-- Sort by total_spent descending.
-- (Hint: JOIN + GROUP BY + HAVING)

SELECT
    sc.first_name + ' ' + sc.last_name as full_Name,
    SUM(soi.quantity * soi.list_price * (1- soi.discount)) as total_price
FROM sales.customers sc
INNER JOIN sales.orders so
ON sc.customer_id = so.customer_id
INNER JOIN sales.order_items soi
ON so.order_id = soi.order_id
GROUP BY sc.first_name + ' ' + sc.last_name
HAVING SUM(soi.quantity * soi.list_price * (1- soi.discount)) > $10000




-- ============================================================
--  END OF ASSIGNMENT 03
-- ============================================================

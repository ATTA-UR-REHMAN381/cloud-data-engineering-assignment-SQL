-- ============================================================
--  ASSIGNMENT 02 — Joins
--  Database : BikeStores
-- ============================================================


-- ============================================================
--  Question 1
--  Retrieve the product_name, list_price, and category_name
--  for every product.
--  Use production.products and production.categories.
--  Sort the results by product_name ascending.
-- ============================================================

-- Write your query below:

SELECT
    p.product_name,
    c.category_name,
    p.list_price 
FROM 
    production.products p
INNER JOIN
    production.categories c
ON
    p.category_id = c.category_id
ORDER BY 
    p.product_name;
   

-- ============================================================
--  Question 2
--  Show the customer full name (as full_name), order_id,
--  and order_date for all customers who have placed an order.
--  Use sales.customers and sales.orders.
--  Sort by order_date descending.
-- ============================================================

-- Write your query below:

SELECT 
    c.first_name + ' ' + c.last_name as Full_name,
    o.order_id,
    o.order_date
FROM
    sales.customers c
INNER JOIN
    sales.orders o
ON
    c.customer_id = o.order_id
ORDER BY o.order_date DESC;




-- ============================================================
--  Question 3
--  Retrieve product_name, list_price, category_name, and
--  brand_name for every product.
--  Use production.products, production.categories,
--  and production.brands.
--  Sort by brand_name then product_name (both ascending).
-- ============================================================

-- Write your query below:

SELECT 
    p.product_name,
    c.category_name,
    b.brand_name,
    p.list_price
FROM 
    production.products p
INNER JOIN 
    production.categories c
ON
    p.product_id = c.category_id
INNER JOIN 
    production.brands b
ON 
    p.brand_id = b.brand_id
ORDER BY 
    b.brand_name, p.product_name;

-- ============================================================
--  Question 4
--  List all products along with their order_id and item_id.
--  Make sure products that have NEVER been ordered also appear
--  in the result (those rows will have NULL for order_id
--  and item_id).
--  Use production.products and sales.order_items.
--  Sort by order_id ascending.
-- ============================================================

-- Write your query below:

SELECT * FROM production.products
SELECT * FROM sales.order_items

SELECT
    pp.product_name,
    so.order_id,
    so.item_id
FROM
    production.products pp
LEFT JOIN
    sales.order_items so
    ON 
    pp.product_id = so.product_id


-- ============================================================
--  Question 5
--  Using your answer from Question 4 as a base, filter the
--  results to show ONLY the products that have never been
--  ordered.
--  Display only product_id and product_name.
-- ============================================================

-- Write your query below:

SELECT
    pp.product_name,
    pp.product_id
FROM
    production.products pp
LEFT JOIN
    sales.order_items so
    ON 
    pp.product_id = so.product_id
WHERE so.order_id IS NULL;




-- ============================================================
--  Question 6
--  Show all stores along with any orders placed at each store.
--  Display store_name, store_id (from stores), order_id,
--  and order_date.
--  Every store must appear in the result, even if it has
--  no orders yet.
--  Use sales.orders and sales.stores.
-- ============================================================

-- Write your query below:

SELECT
    ss.store_id,
    ss.store_name,
    so.order_id,
    so.order_date
FROM
    sales.stores ss
LEFT JOIN 
    sales.orders so
    ON
    ss.store_id = so.store_id


-- ============================================================
--  Question 7
--  List every staff member alongside their manager's name.
--  Display:
--    • staff full name   (as staff_name)
--    • manager full name (as manager_name)
--  Use only the sales.staffs table.
--  Staff who have no manager should NOT appear in the result.
-- ============================================================

-- Write your query below:

SELECT
    s.first_name + ' ' + s.last_name as Full_name_Staff,
    m.first_name + ' ' + m.last_name as Full_Name_Manager
FROM 
    sales.staffs s
INNER JOIN 
    sales.staffs m
    ON
    s.staff_id = m.manager_id
   

-- ============================================================
--  Question 8
--  Generate every possible combination of store name and
--  brand name.
--  Display store_name and brand_name.
--  Use sales.stores and production.brands.
--  How many total rows do you expect?
--  Write the expected count as a comment next to your query.
-- ============================================================

-- Write your query below:

SELECT 
    ss.store_name,
    pb.brand_name
FROM
    sales.stores ss
CROSS JOIN 
    production.brands pb

-- 27 rows


-- ============================================================
--  Question 9
--  Retrieve the customer full name (as full_name), order_id,
--  order_date, product_name, and list_price for every order
--  that has been placed.
--  Use sales.customers, sales.orders, sales.order_items,
--  and production.products.
--  Sort by order_date ascending, then full_name ascending.
-- ============================================================

-- Write your query below:

SELECT * FROM sales.customers
SELECT * FROM sales.orders
SELECT * FROM sales.order_items
SELECT * FROM production.products

SELECT
    sc.first_name + ' ' + sc.last_name as Full_Name,
    pp.product_name,
    so.order_id,
    so.order_date,
    soi.list_price
FROM
    sales.customers sc
INNER JOIN 
    sales.orders so
    ON 
    sc.customer_id = so.customer_id
INNER JOIN 
    sales.order_items soi
    ON
    so.order_id = soi.order_id
INNER JOIN
    production.products pp
    ON
    soi.product_id = pp.product_id
ORDER BY 
    so.order_date,
    Full_Name
    


    

-- =====================================================
-- Supply Chain & Inventory Intelligence Platform
-- File: 07_Supplier_Analysis.sql
-- =====================================================

-- =====================================================
-- 1. Total Suppliers
-- =====================================================
SELECT COUNT(*) AS total_suppliers
FROM suppliers;

-- =====================================================
-- 2. Average Supplier Rating
-- =====================================================
SELECT
ROUND(AVG(supplier_rating),2) AS average_rating
FROM suppliers;

-- =====================================================
-- 3. Average Lead Time
-- =====================================================
SELECT
ROUND(AVG(lead_time_days),2) AS average_lead_time
FROM suppliers;

-- =====================================================
-- 4. Average Defect Rate
-- =====================================================
SELECT
ROUND(AVG(defect_rate),2) AS average_defect_rate
FROM suppliers;

-- =====================================================
-- 5. Top 10 Highest Rated Suppliers
-- =====================================================
SELECT *
FROM suppliers
ORDER BY supplier_rating DESC
LIMIT 10;

-- =====================================================
-- 6. Bottom 10 Rated Suppliers
-- =====================================================
SELECT *
FROM suppliers
ORDER BY supplier_rating
LIMIT 10;

-- =====================================================
-- 7. Suppliers with Highest Lead Time
-- =====================================================
SELECT *
FROM suppliers
ORDER BY lead_time_days DESC
LIMIT 10;

-- =====================================================
-- 8. Suppliers with Lowest Lead Time
-- =====================================================
SELECT *
FROM suppliers
ORDER BY lead_time_days
LIMIT 10;

-- =====================================================
-- 9. Suppliers with Highest Defect Rate
-- =====================================================
SELECT *
FROM suppliers
ORDER BY defect_rate DESC
LIMIT 10;

-- =====================================================
-- 10. Suppliers with Lowest Defect Rate
-- =====================================================
SELECT *
FROM suppliers
ORDER BY defect_rate
LIMIT 10;

-- =====================================================
-- 11. Products Supplied by Each Supplier
-- =====================================================
SELECT
supplier_id,
COUNT(product_id) AS total_products
FROM products
GROUP BY supplier_id
ORDER BY total_products DESC;

-- =====================================================
-- 12. Inventory Value by Supplier
-- =====================================================
SELECT
p.supplier_id,
ROUND(SUM(i.inventory_value),2) AS inventory_value
FROM inventory i
JOIN products p
ON i.product_id=p.product_id
GROUP BY p.supplier_id
ORDER BY inventory_value DESC;

-- =====================================================
-- 13. Revenue by Supplier
-- =====================================================
SELECT
p.supplier_id,
ROUND(SUM(od.total_amount),2) revenue
FROM products p
JOIN order_details od
ON p.product_id=od.product_id
GROUP BY p.supplier_id
ORDER BY revenue DESC;

-- =====================================================
-- 14. Quantity Sold by Supplier
-- =====================================================
SELECT
p.supplier_id,
SUM(od.quantity) quantity_sold
FROM products p
JOIN order_details od
ON p.product_id=od.product_id
GROUP BY p.supplier_id
ORDER BY quantity_sold DESC;

-- =====================================================
-- 15. Average Product Cost by Supplier
-- =====================================================
SELECT
supplier_id,
ROUND(AVG(cost_price),2) avg_cost
FROM products
GROUP BY supplier_id
ORDER BY avg_cost DESC;

-- =====================================================
-- 16. Average Selling Price by Supplier
-- =====================================================
SELECT
supplier_id,
ROUND(AVG(selling_price),2) avg_price
FROM products
GROUP BY supplier_id
ORDER BY avg_price DESC;

-- =====================================================
-- 17. Profit Potential by Supplier
-- =====================================================
SELECT
supplier_id,
ROUND(AVG(selling_price-cost_price),2) avg_profit
FROM products
GROUP BY supplier_id
ORDER BY avg_profit DESC;

-- =====================================================
-- 18. Suppliers by Country
-- =====================================================
SELECT
country,
COUNT(*) total_suppliers
FROM suppliers
GROUP BY country
ORDER BY total_suppliers DESC;

-- =====================================================
-- 19. Suppliers by City
-- =====================================================
SELECT
city,
COUNT(*) total_suppliers
FROM suppliers
GROUP BY city
ORDER BY total_suppliers DESC;

-- =====================================================
-- 20. Supplier Rating Distribution
-- =====================================================
SELECT
supplier_rating,
COUNT(*) suppliers
FROM suppliers
GROUP BY supplier_rating
ORDER BY supplier_rating DESC;

-- =====================================================
-- 21. Supplier Lead Time Ranking
-- =====================================================
SELECT
supplier_id,
lead_time_days,
RANK() OVER(
ORDER BY lead_time_days)
lead_time_rank
FROM suppliers;

-- =====================================================
-- 22. Supplier Rating Ranking
-- =====================================================
SELECT
supplier_id,
supplier_rating,
DENSE_RANK() OVER(
ORDER BY supplier_rating DESC)
rating_rank
FROM suppliers;

-- =====================================================
-- 23. Supplier Defect Rate Ranking
-- =====================================================
SELECT
supplier_id,
defect_rate,
RANK() OVER(
ORDER BY defect_rate)
quality_rank
FROM suppliers;

-- =====================================================
-- 24. Suppliers with More Than 20 Products
-- =====================================================
SELECT
supplier_id,
COUNT(product_id) total_products
FROM products
GROUP BY supplier_id
HAVING COUNT(product_id)>20
ORDER BY total_products DESC;

-- =====================================================
-- 25. Suppliers with Less Than 10 Products
-- =====================================================
SELECT
supplier_id,
COUNT(product_id) total_products
FROM products
GROUP BY supplier_id
HAVING COUNT(product_id)<10
ORDER BY total_products;

-- =====================================================
-- 26. Supplier Performance Score
-- =====================================================
SELECT
supplier_id,
supplier_rating,
lead_time_days,
defect_rate,
ROUND(
(supplier_rating*20)
-(lead_time_days*0.5)
-(defect_rate*2),
2
) performance_score
FROM suppliers
ORDER BY performance_score DESC;

-- =====================================================
-- 27. Supplier Revenue Rank
-- =====================================================
SELECT
p.supplier_id,
SUM(od.total_amount) revenue,
RANK() OVER(
ORDER BY SUM(od.total_amount) DESC)
revenue_rank
FROM products p
JOIN order_details od
ON p.product_id=od.product_id
GROUP BY p.supplier_id;

-- =====================================================
-- 28. Supplier Inventory Summary
-- =====================================================
SELECT
p.supplier_id,
SUM(i.current_stock) stock,
ROUND(SUM(i.inventory_value),2) inventory_value
FROM products p
JOIN inventory i
ON p.product_id=i.product_id
GROUP BY p.supplier_id
ORDER BY inventory_value DESC;

-- =====================================================
-- 29. Top 5 Best Suppliers
-- =====================================================
SELECT
supplier_name,
supplier_rating,
lead_time_days,
defect_rate
FROM suppliers
ORDER BY supplier_rating DESC,
lead_time_days ASC,
defect_rate ASC
LIMIT 5;

-- =====================================================
-- 30. Supplier Executive Summary
-- =====================================================
SELECT
COUNT(*) total_suppliers,
ROUND(AVG(supplier_rating),2) avg_rating,
ROUND(AVG(lead_time_days),2) avg_lead_time,
ROUND(AVG(defect_rate),2) avg_defect_rate
FROM suppliers;
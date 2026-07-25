-- =====================================================
-- Supply Chain & Inventory Intelligence Platform
-- File: 05_Inventory_Analysis.sql
-- =====================================================

-- =====================================================
-- 1. Current Inventory by Product
-- =====================================================
SELECT
    product_id,
    SUM(current_stock) AS total_stock
FROM inventory
GROUP BY product_id
ORDER BY total_stock DESC;

-- =====================================================
-- 2. Total Inventory Value by Product
-- =====================================================
SELECT
    product_id,
    SUM(inventory_value) AS inventory_value
FROM inventory
GROUP BY product_id
ORDER BY inventory_value DESC;

-- =====================================================
-- 3. Top 10 Most Valuable Products
-- =====================================================
SELECT
    product_id,
    SUM(inventory_value) AS inventory_value
FROM inventory
GROUP BY product_id
ORDER BY inventory_value DESC
LIMIT 10;

-- =====================================================
-- 4. Bottom 10 Inventory Value Products
-- =====================================================
SELECT
    product_id,
    SUM(inventory_value) AS inventory_value
FROM inventory
GROUP BY product_id
ORDER BY inventory_value
LIMIT 10;

-- =====================================================
-- 5. Products Below Minimum Stock
-- =====================================================
SELECT *
FROM inventory
WHERE current_stock < minimum_stock;

-- =====================================================
-- 6. Products Below Reorder Point
-- =====================================================
SELECT *
FROM inventory
WHERE current_stock <= reorder_point;

-- =====================================================
-- 7. Overstock Products
-- =====================================================
SELECT *
FROM inventory
WHERE current_stock > maximum_stock;

-- =====================================================
-- 8. Safety Stock Analysis
-- =====================================================
SELECT
product_id,
current_stock,
safety_stock,
(current_stock-safety_stock) AS stock_difference
FROM inventory;

-- =====================================================
-- 9. Average Stock per Warehouse
-- =====================================================
SELECT
warehouse_id,
ROUND(AVG(current_stock),2) avg_stock
FROM inventory
GROUP BY warehouse_id
ORDER BY warehouse_id;

-- =====================================================
-- 10. Inventory Value per Warehouse
-- =====================================================
SELECT
warehouse_id,
ROUND(SUM(inventory_value),2) inventory_value
FROM inventory
GROUP BY warehouse_id
ORDER BY inventory_value DESC;

-- =====================================================
-- 11. Maximum Stock Product
-- =====================================================
SELECT *
FROM inventory
ORDER BY current_stock DESC
LIMIT 1;

-- =====================================================
-- 12. Minimum Stock Product
-- =====================================================
SELECT *
FROM inventory
ORDER BY current_stock
LIMIT 1;

-- =====================================================
-- 13. Average Inventory Value
-- =====================================================
SELECT
ROUND(AVG(inventory_value),2)
FROM inventory;

-- =====================================================
-- 14. Warehouse Utilization
-- =====================================================
SELECT
warehouse_name,
capacity,
current_utilization
FROM warehouses
ORDER BY current_utilization DESC;

-- =====================================================
-- 15. Products by Warehouse
-- =====================================================
SELECT
warehouse_id,
COUNT(product_id) total_products
FROM inventory
GROUP BY warehouse_id;

-- =====================================================
-- 16. Inventory Aging
-- =====================================================
SELECT
product_id,
CURRENT_DATE-last_updated AS aging_days
FROM inventory
ORDER BY aging_days DESC;

-- =====================================================
-- 17. Top 20 Fast Moving Products
-- =====================================================
SELECT
product_id,
SUM(quantity) total_quantity
FROM order_details
GROUP BY product_id
ORDER BY total_quantity DESC
LIMIT 20;

-- =====================================================
-- 18. Top 20 Slow Moving Products
-- =====================================================
SELECT
product_id,
SUM(quantity) total_quantity
FROM order_details
GROUP BY product_id
ORDER BY total_quantity
LIMIT 20;

-- =====================================================
-- 19. Stock Coverage
-- =====================================================
SELECT
i.product_id,
SUM(i.current_stock) stock,
SUM(od.quantity) sold,
ROUND(
SUM(i.current_stock)::numeric/
NULLIF(SUM(od.quantity),0),2)
AS stock_coverage
FROM inventory i
JOIN order_details od
ON i.product_id=od.product_id
GROUP BY i.product_id;

-- =====================================================
-- 20. Inventory Turnover by Product
-- =====================================================
SELECT
i.product_id,
ROUND(
SUM(od.quantity)::numeric/
NULLIF(SUM(i.current_stock),0),2)
turnover
FROM inventory i
JOIN order_details od
ON i.product_id=od.product_id
GROUP BY i.product_id
ORDER BY turnover DESC;

-- =====================================================
-- 21. Warehouse Stock Distribution
-- =====================================================
SELECT
warehouse_id,
SUM(current_stock) total_stock
FROM inventory
GROUP BY warehouse_id
ORDER BY total_stock DESC;

-- =====================================================
-- 22. Warehouse Inventory Value Ranking
-- =====================================================
SELECT
warehouse_id,
SUM(inventory_value) value,
RANK() OVER(
ORDER BY SUM(inventory_value) DESC)
warehouse_rank
FROM inventory
GROUP BY warehouse_id;

-- =====================================================
-- 23. Average Reorder Point
-- =====================================================
SELECT
ROUND(AVG(reorder_point),2)
FROM inventory;

-- =====================================================
-- 24. Average Safety Stock
-- =====================================================
SELECT
ROUND(AVG(safety_stock),2)
FROM inventory;

-- =====================================================
-- 25. Products Needing Immediate Replenishment
-- =====================================================
SELECT *
FROM inventory
WHERE current_stock<reorder_point
ORDER BY current_stock;

-- =====================================================
-- 26. Inventory Value by Category
-- =====================================================
SELECT
c.category_name,
ROUND(SUM(i.inventory_value),2) inventory_value
FROM inventory i
JOIN products p
ON i.product_id=p.product_id
JOIN categories c
ON p.category_id=c.category_id
GROUP BY c.category_name
ORDER BY inventory_value DESC;

-- =====================================================
-- 27. Average Inventory Value by Category
-- =====================================================
SELECT
c.category_name,
ROUND(AVG(i.inventory_value),2)
FROM inventory i
JOIN products p
ON i.product_id=p.product_id
JOIN categories c
ON p.category_id=c.category_id
GROUP BY c.category_name;

-- =====================================================
-- 28. Warehouse with Highest Inventory Value
-- =====================================================
SELECT
warehouse_id,
SUM(inventory_value) value
FROM inventory
GROUP BY warehouse_id
ORDER BY value DESC
LIMIT 1;

-- =====================================================
-- 29. Warehouse with Lowest Inventory Value
-- =====================================================
SELECT
warehouse_id,
SUM(inventory_value) value
FROM inventory
GROUP BY warehouse_id
ORDER BY value
LIMIT 1;

-- =====================================================
-- 30. Inventory Summary
-- =====================================================
SELECT
COUNT(*) inventory_records,
SUM(current_stock) total_stock,
ROUND(SUM(inventory_value),2) total_inventory_value,
ROUND(AVG(current_stock),2) average_stock
FROM inventory;
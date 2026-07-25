-- =====================================================
-- Supply Chain & Inventory Intelligence Platform
-- File: 06_Warehouse_Analysis.sql
-- =====================================================

-- =====================================================
-- 1. Total Inventory per Warehouse
-- =====================================================
SELECT
    warehouse_id,
    SUM(current_stock) AS total_stock
FROM inventory
GROUP BY warehouse_id
ORDER BY total_stock DESC;

-- =====================================================
-- 2. Total Inventory Value per Warehouse
-- =====================================================
SELECT
    warehouse_id,
    ROUND(SUM(inventory_value),2) AS inventory_value
FROM inventory
GROUP BY warehouse_id
ORDER BY inventory_value DESC;

-- =====================================================
-- 3. Warehouse Capacity Utilization
-- =====================================================
SELECT
    warehouse_name,
    capacity,
    current_utilization
FROM warehouses
ORDER BY current_utilization DESC;

-- =====================================================
-- 4. Average Stock per Warehouse
-- =====================================================
SELECT
    warehouse_id,
    ROUND(AVG(current_stock),2) AS average_stock
FROM inventory
GROUP BY warehouse_id;

-- =====================================================
-- 5. Products Stored per Warehouse
-- =====================================================
SELECT
    warehouse_id,
    COUNT(product_id) AS total_products
FROM inventory
GROUP BY warehouse_id
ORDER BY total_products DESC;

-- =====================================================
-- 6. Orders Processed per Warehouse
-- =====================================================
SELECT
    warehouse_id,
    COUNT(*) AS total_orders
FROM orders
GROUP BY warehouse_id
ORDER BY total_orders DESC;

-- =====================================================
-- 7. Revenue by Warehouse
-- =====================================================
SELECT
    o.warehouse_id,
    ROUND(SUM(od.total_amount),2) AS revenue
FROM orders o
JOIN order_details od
ON o.order_id = od.order_id
GROUP BY o.warehouse_id
ORDER BY revenue DESC;

-- =====================================================
-- 8. Average Order Value by Warehouse
-- =====================================================
SELECT
    o.warehouse_id,
    ROUND(AVG(od.total_amount),2) AS avg_order_value
FROM orders o
JOIN order_details od
ON o.order_id = od.order_id
GROUP BY o.warehouse_id;

-- =====================================================
-- 9. Quantity Sold by Warehouse
-- =====================================================
SELECT
    o.warehouse_id,
    SUM(od.quantity) AS quantity_sold
FROM orders o
JOIN order_details od
ON o.order_id = od.order_id
GROUP BY o.warehouse_id
ORDER BY quantity_sold DESC;

-- =====================================================
-- 10. Average Delivery Cost by Warehouse
-- =====================================================
SELECT
    warehouse_id,
    ROUND(AVG(transport_cost),2) AS avg_transport_cost
FROM shipments
GROUP BY warehouse_id
ORDER BY avg_transport_cost DESC;

-- =====================================================
-- 11. Delivered Shipments
-- =====================================================
SELECT
    warehouse_id,
    COUNT(*) delivered_shipments
FROM shipments
WHERE delivery_status='Delivered'
GROUP BY warehouse_id;

-- =====================================================
-- 12. Delayed Shipments
-- =====================================================
SELECT
    warehouse_id,
    COUNT(*) delayed_shipments
FROM shipments
WHERE delay_days>0
GROUP BY warehouse_id
ORDER BY delayed_shipments DESC;

-- =====================================================
-- 13. Average Delay
-- =====================================================
SELECT
    warehouse_id,
    ROUND(AVG(delay_days),2) avg_delay
FROM shipments
GROUP BY warehouse_id;

-- =====================================================
-- 14. Transportation Cost by Warehouse
-- =====================================================
SELECT
    warehouse_id,
    ROUND(SUM(transport_cost),2) total_transport_cost
FROM shipments
GROUP BY warehouse_id
ORDER BY total_transport_cost DESC;

-- =====================================================
-- 15. Highest Revenue Warehouse
-- =====================================================
SELECT
    o.warehouse_id,
    ROUND(SUM(od.total_amount),2) revenue
FROM orders o
JOIN order_details od
ON o.order_id=od.order_id
GROUP BY o.warehouse_id
ORDER BY revenue DESC
LIMIT 1;

-- =====================================================
-- 16. Lowest Revenue Warehouse
-- =====================================================
SELECT
    o.warehouse_id,
    ROUND(SUM(od.total_amount),2) revenue
FROM orders o
JOIN order_details od
ON o.order_id=od.order_id
GROUP BY o.warehouse_id
ORDER BY revenue
LIMIT 1;

-- =====================================================
-- 17. Warehouse Inventory Rank
-- =====================================================
SELECT
    warehouse_id,
    SUM(inventory_value) value,
    DENSE_RANK() OVER(
        ORDER BY SUM(inventory_value) DESC
    ) warehouse_rank
FROM inventory
GROUP BY warehouse_id;

-- =====================================================
-- 18. Warehouse Revenue Rank
-- =====================================================
SELECT
    o.warehouse_id,
    ROUND(SUM(od.total_amount),2) revenue,
    DENSE_RANK() OVER(
        ORDER BY SUM(od.total_amount) DESC
    ) revenue_rank
FROM orders o
JOIN order_details od
ON o.order_id=od.order_id
GROUP BY o.warehouse_id;

-- =====================================================
-- 19. Warehouse Order Rank
-- =====================================================
SELECT
    warehouse_id,
    COUNT(*) total_orders,
    DENSE_RANK() OVER(
        ORDER BY COUNT(*) DESC
    ) order_rank
FROM orders
GROUP BY warehouse_id;

-- =====================================================
-- 20. Warehouse Utilization Rank
-- =====================================================
SELECT
    warehouse_name,
    current_utilization,
    RANK() OVER(
        ORDER BY current_utilization DESC
    ) utilization_rank
FROM warehouses;

-- =====================================================
-- 21. Warehouse with Maximum Stock
-- =====================================================
SELECT
    warehouse_id,
    SUM(current_stock) total_stock
FROM inventory
GROUP BY warehouse_id
ORDER BY total_stock DESC
LIMIT 1;

-- =====================================================
-- 22. Warehouse with Minimum Stock
-- =====================================================
SELECT
    warehouse_id,
    SUM(current_stock) total_stock
FROM inventory
GROUP BY warehouse_id
ORDER BY total_stock
LIMIT 1;

-- =====================================================
-- 23. Orders by Status per Warehouse
-- =====================================================
SELECT
    warehouse_id,
    order_status,
    COUNT(*) total_orders
FROM orders
GROUP BY warehouse_id,order_status
ORDER BY warehouse_id;

-- =====================================================
-- 24. Shipments by Transport Mode
-- =====================================================
SELECT
    warehouse_id,
    transport_mode,
    COUNT(*) total_shipments
FROM shipments
GROUP BY warehouse_id,transport_mode
ORDER BY warehouse_id;

-- =====================================================
-- 25. Average Inventory Value
-- =====================================================
SELECT
    warehouse_id,
    ROUND(AVG(inventory_value),2) avg_inventory_value
FROM inventory
GROUP BY warehouse_id;

-- =====================================================
-- 26. Average Products Stored
-- =====================================================
SELECT
    ROUND(AVG(product_count),2)
FROM
(
SELECT
warehouse_id,
COUNT(product_id) product_count
FROM inventory
GROUP BY warehouse_id
)x;

-- =====================================================
-- 27. Warehouse Performance Score
-- =====================================================
SELECT
warehouse_id,
COUNT(DISTINCT order_id) orders_processed,
SUM(current_stock) stock_available,
ROUND(SUM(inventory_value),2) inventory_value
FROM inventory
JOIN orders USING(warehouse_id)
GROUP BY warehouse_id;

-- =====================================================
-- 28. Warehouse Shipment Summary
-- =====================================================
SELECT
warehouse_id,
COUNT(*) shipments,
ROUND(AVG(delay_days),2) avg_delay,
ROUND(AVG(transport_cost),2) avg_cost
FROM shipments
GROUP BY warehouse_id;

-- =====================================================
-- 29. Top 5 Warehouses by Revenue
-- =====================================================
SELECT
o.warehouse_id,
ROUND(SUM(od.total_amount),2) revenue
FROM orders o
JOIN order_details od
ON o.order_id=od.order_id
GROUP BY o.warehouse_id
ORDER BY revenue DESC
LIMIT 5;

-- =====================================================
-- 30. Warehouse Executive Summary
-- =====================================================
SELECT
COUNT(*) total_warehouses,
ROUND(AVG(current_utilization),2) avg_utilization,
SUM(capacity) total_capacity
FROM warehouses;
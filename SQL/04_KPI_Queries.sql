-- =====================================================
-- Supply Chain & Inventory Intelligence Platform
-- File: 04_KPI_Queries.sql
-- Description: Business KPI Queries
-- =====================================================

-- =====================================================
-- 1. Total Revenue
-- =====================================================
SELECT
    SUM(total_amount) AS total_revenue
FROM order_details;

-- =====================================================
-- 2. Total Orders
-- =====================================================
SELECT
    COUNT(*) AS total_orders
FROM orders;

-- =====================================================
-- 3. Total Customers
-- =====================================================
SELECT
    COUNT(*) AS total_customers
FROM customers;

-- =====================================================
-- 4. Total Products
-- =====================================================
SELECT
    COUNT(*) AS total_products
FROM products;

-- =====================================================
-- 5. Total Suppliers
-- =====================================================
SELECT
    COUNT(*) AS total_suppliers
FROM suppliers;

-- =====================================================
-- 6. Total Warehouses
-- =====================================================
SELECT
    COUNT(*) AS total_warehouses
FROM warehouses;

-- =====================================================
-- 7. Average Order Value
-- =====================================================
SELECT
    ROUND(AVG(total_amount),2) AS average_order_value
FROM order_details;

-- =====================================================
-- 8. Total Quantity Sold
-- =====================================================
SELECT
    SUM(quantity) AS total_quantity_sold
FROM order_details;

-- =====================================================
-- 9. Highest Order Value
-- =====================================================
SELECT
    MAX(total_amount) AS highest_order_value
FROM order_details;

-- =====================================================
-- 10. Lowest Order Value
-- =====================================================
SELECT
    MIN(total_amount) AS lowest_order_value
FROM order_details;

-- =====================================================
-- 11. Delivered Orders
-- =====================================================
SELECT
    COUNT(*) AS delivered_orders
FROM orders
WHERE order_status='Delivered';

-- =====================================================
-- 12. Shipped Orders
-- =====================================================
SELECT
    COUNT(*) AS shipped_orders
FROM orders
WHERE order_status='Shipped';

-- =====================================================
-- 13. Processing Orders
-- =====================================================
SELECT
    COUNT(*) AS processing_orders
FROM orders
WHERE order_status='Processing';

-- =====================================================
-- 14. Cancelled Orders
-- =====================================================
SELECT
    COUNT(*) AS cancelled_orders
FROM orders
WHERE order_status='Cancelled';

-- =====================================================
-- 15. Returned Orders
-- =====================================================
SELECT
    COUNT(*) AS returned_orders
FROM orders
WHERE order_status='Returned';

-- =====================================================
-- 16. Average Discount
-- =====================================================
SELECT
    ROUND(AVG(discount),2) AS average_discount
FROM order_details;

-- =====================================================
-- 17. Revenue by Month
-- =====================================================
SELECT
    DATE_TRUNC('month', o.order_date) AS month,
    ROUND(SUM(od.total_amount),2) AS revenue
FROM orders o
JOIN order_details od
ON o.order_id = od.order_id
GROUP BY month
ORDER BY month;

-- =====================================================
-- 18. Revenue by Year
-- =====================================================
SELECT
    EXTRACT(YEAR FROM o.order_date) AS year,
    ROUND(SUM(od.total_amount),2) AS revenue
FROM orders o
JOIN order_details od
ON o.order_id = od.order_id
GROUP BY year
ORDER BY year;

-- =====================================================
-- 19. Revenue by Payment Method
-- =====================================================
SELECT
    payment_method,
    ROUND(SUM(od.total_amount),2) AS revenue
FROM orders o
JOIN order_details od
ON o.order_id = od.order_id
GROUP BY payment_method
ORDER BY revenue DESC;

-- =====================================================
-- 20. Average Quantity Per Order
-- =====================================================
SELECT
    ROUND(AVG(quantity),2) AS average_quantity
FROM order_details;

-- =====================================================
-- 21. Active Products
-- =====================================================
SELECT
    COUNT(*) AS active_products
FROM products
WHERE status='Active';

-- =====================================================
-- 22. Total Inventory Value
-- =====================================================
SELECT
    ROUND(SUM(inventory_value),2) AS inventory_value
FROM inventory;

-- =====================================================
-- 23. Average Supplier Lead Time
-- =====================================================
SELECT
    ROUND(AVG(lead_time_days),2) AS average_lead_time
FROM suppliers;

-- =====================================================
-- 24. Average Supplier Rating
-- =====================================================
SELECT
    ROUND(AVG(supplier_rating),2) AS average_supplier_rating
FROM suppliers;

-- =====================================================
-- 25. Average Transportation Cost
-- =====================================================
SELECT
    ROUND(AVG(transport_cost),2) AS average_transport_cost
FROM shipments;

-- =====================================================
-- 26. Return Rate (%)
-- =====================================================
SELECT
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM order_details),
        2
    ) AS return_rate
FROM returns;

-- =====================================================
-- 27. Inventory Turnover Ratio
-- =====================================================
SELECT
    ROUND(
        SUM(od.quantity)::NUMERIC /
        NULLIF(SUM(i.current_stock),0),
        2
    ) AS inventory_turnover
FROM inventory i
JOIN order_details od
ON i.product_id = od.product_id;

-- =====================================================
-- 28. Total Inventory Stock
-- =====================================================
SELECT
    SUM(current_stock) AS total_inventory_stock
FROM inventory;

-- =====================================================
-- 29. Average Inventory Stock
-- =====================================================
SELECT
    ROUND(AVG(current_stock),2) AS average_inventory_stock
FROM inventory;

-- =====================================================
-- 30. Total Refund Amount
-- =====================================================
SELECT
    ROUND(SUM(refund_amount),2) AS total_refund_amount
FROM returns;
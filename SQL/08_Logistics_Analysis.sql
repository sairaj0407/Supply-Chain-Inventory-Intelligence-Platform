-- =====================================================
-- Supply Chain & Inventory Intelligence Platform
-- File: 08_Logistics_Analysis.sql
-- =====================================================

-- =====================================================
-- 1. Total Shipments
-- =====================================================
SELECT COUNT(*) AS total_shipments
FROM shipments;

-- =====================================================
-- 2. Delivered Shipments
-- =====================================================
SELECT COUNT(*) AS delivered_shipments
FROM shipments
WHERE delivery_status='Delivered';

-- =====================================================
-- 3. In Transit Shipments
-- =====================================================
SELECT COUNT(*) AS in_transit_shipments
FROM shipments
WHERE delivery_status='In Transit';

-- =====================================================
-- 4. Delayed Shipments
-- =====================================================
SELECT COUNT(*) AS delayed_shipments
FROM shipments
WHERE delay_days>0;

-- =====================================================
-- 5. On-Time Delivery %
-- =====================================================
SELECT
ROUND(
COUNT(CASE WHEN delay_days=0 THEN 1 END)*100.0/
COUNT(*),2
) AS on_time_delivery_percentage
FROM shipments;

-- =====================================================
-- 6. Average Delivery Delay
-- =====================================================
SELECT
ROUND(AVG(delay_days),2) AS avg_delay
FROM shipments;

-- =====================================================
-- 7. Maximum Delivery Delay
-- =====================================================
SELECT
MAX(delay_days) AS max_delay
FROM shipments;

-- =====================================================
-- 8. Minimum Delivery Delay
-- =====================================================
SELECT
MIN(delay_days) AS min_delay
FROM shipments;

-- =====================================================
-- 9. Average Transport Cost
-- =====================================================
SELECT
ROUND(AVG(transport_cost),2) AS avg_transport_cost
FROM shipments;

-- =====================================================
-- 10. Total Transport Cost
-- =====================================================
SELECT
ROUND(SUM(transport_cost),2) AS total_transport_cost
FROM shipments;

-- =====================================================
-- 11. Transport Cost by Mode
-- =====================================================
SELECT
transport_mode,
ROUND(SUM(transport_cost),2) total_cost
FROM shipments
GROUP BY transport_mode
ORDER BY total_cost DESC;

-- =====================================================
-- 12. Average Cost by Transport Mode
-- =====================================================
SELECT
transport_mode,
ROUND(AVG(transport_cost),2) avg_cost
FROM shipments
GROUP BY transport_mode
ORDER BY avg_cost DESC;

-- =====================================================
-- 13. Shipments by Transport Mode
-- =====================================================
SELECT
transport_mode,
COUNT(*) shipments
FROM shipments
GROUP BY transport_mode
ORDER BY shipments DESC;

-- =====================================================
-- 14. Shipments by Delivery Status
-- =====================================================
SELECT
delivery_status,
COUNT(*) shipments
FROM shipments
GROUP BY delivery_status;

-- =====================================================
-- 15. Shipment Count by Warehouse
-- =====================================================
SELECT
warehouse_id,
COUNT(*) shipment_count
FROM shipments
GROUP BY warehouse_id
ORDER BY shipment_count DESC;

-- =====================================================
-- 16. Average Delay by Warehouse
-- =====================================================
SELECT
warehouse_id,
ROUND(AVG(delay_days),2) avg_delay
FROM shipments
GROUP BY warehouse_id
ORDER BY avg_delay DESC;

-- =====================================================
-- 17. Transport Cost by Warehouse
-- =====================================================
SELECT
warehouse_id,
ROUND(SUM(transport_cost),2) total_cost
FROM shipments
GROUP BY warehouse_id
ORDER BY total_cost DESC;

-- =====================================================
-- 18. Top 10 Most Expensive Shipments
-- =====================================================
SELECT *
FROM shipments
ORDER BY transport_cost DESC
LIMIT 10;

-- =====================================================
-- 19. Top 10 Longest Delays
-- =====================================================
SELECT *
FROM shipments
ORDER BY delay_days DESC
LIMIT 10;

-- =====================================================
-- 20. Monthly Shipment Count
-- =====================================================
SELECT
DATE_TRUNC('month',shipment_date) month,
COUNT(*) shipments
FROM shipments
GROUP BY month
ORDER BY month;

-- =====================================================
-- 21. Monthly Transport Cost
-- =====================================================
SELECT
DATE_TRUNC('month',shipment_date) month,
ROUND(SUM(transport_cost),2) total_cost
FROM shipments
GROUP BY month
ORDER BY month;

-- =====================================================
-- 22. Warehouse Logistics Ranking
-- =====================================================
SELECT
warehouse_id,
ROUND(SUM(transport_cost),2) logistics_cost,
RANK() OVER(
ORDER BY SUM(transport_cost) DESC
) logistics_rank
FROM shipments
GROUP BY warehouse_id;

-- =====================================================
-- 23. Fastest Warehouse
-- =====================================================
SELECT
warehouse_id,
ROUND(AVG(delay_days),2) avg_delay
FROM shipments
GROUP BY warehouse_id
ORDER BY avg_delay
LIMIT 1;

-- =====================================================
-- 24. Slowest Warehouse
-- =====================================================
SELECT
warehouse_id,
ROUND(AVG(delay_days),2) avg_delay
FROM shipments
GROUP BY warehouse_id
ORDER BY avg_delay DESC
LIMIT 1;

-- =====================================================
-- 25. Transport Mode Ranking
-- =====================================================
SELECT
transport_mode,
COUNT(*) total_shipments,
RANK() OVER(
ORDER BY COUNT(*) DESC
) transport_rank
FROM shipments
GROUP BY transport_mode;

-- =====================================================
-- 26. Daily Shipment Trend
-- =====================================================
SELECT
shipment_date,
COUNT(*) shipments
FROM shipments
GROUP BY shipment_date
ORDER BY shipment_date;

-- =====================================================
-- 27. Shipment Cost Distribution
-- =====================================================
SELECT
CASE
WHEN transport_cost<100 THEN 'Low'
WHEN transport_cost BETWEEN 100 AND 300 THEN 'Medium'
ELSE 'High'
END cost_category,
COUNT(*) shipments
FROM shipments
GROUP BY cost_category;

-- =====================================================
-- 28. Delivery Performance Score
-- =====================================================
SELECT
warehouse_id,
ROUND(
100-AVG(delay_days)*5,
2
) performance_score
FROM shipments
GROUP BY warehouse_id
ORDER BY performance_score DESC;

-- =====================================================
-- 29. Logistics Executive Summary
-- =====================================================
SELECT
COUNT(*) total_shipments,
ROUND(AVG(transport_cost),2) avg_transport_cost,
ROUND(AVG(delay_days),2) avg_delay,
ROUND(
COUNT(CASE WHEN delay_days=0 THEN 1 END)*100.0/
COUNT(*),2
) on_time_percentage
FROM shipments;

-- =====================================================
-- 30. Warehouse Logistics Dashboard Dataset
-- =====================================================
SELECT
warehouse_id,
COUNT(*) shipments,
ROUND(SUM(transport_cost),2) total_transport_cost,
ROUND(AVG(delay_days),2) avg_delay,
COUNT(CASE WHEN delay_days=0 THEN 1 END) on_time_shipments
FROM shipments
GROUP BY warehouse_id
ORDER BY warehouse_id;
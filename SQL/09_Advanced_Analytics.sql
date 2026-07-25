-- =====================================================
-- Supply Chain & Inventory Intelligence Platform
-- File: 09_Advanced_Analytics.sql
-- Part 1 (Queries 1-25)
-- =====================================================

-- =====================================================
-- 1. Top 10 Revenue Products
-- =====================================================
SELECT
p.product_id,
p.product_name,
SUM(od.total_amount) revenue
FROM products p
JOIN order_details od
ON p.product_id=od.product_id
GROUP BY p.product_id,p.product_name
ORDER BY revenue DESC
LIMIT 10;

-- =====================================================
-- 2. Bottom 10 Revenue Products
-- =====================================================
SELECT
p.product_id,
p.product_name,
SUM(od.total_amount) revenue
FROM products p
JOIN order_details od
ON p.product_id=od.product_id
GROUP BY p.product_id,p.product_name
ORDER BY revenue
LIMIT 10;

-- =====================================================
-- 3. Top Customers by Revenue
-- =====================================================
SELECT
c.customer_id,
c.customer_name,
SUM(od.total_amount) revenue
FROM customers c
JOIN orders o
ON c.customer_id=o.customer_id
JOIN order_details od
ON o.order_id=od.order_id
GROUP BY c.customer_id,c.customer_name
ORDER BY revenue DESC
LIMIT 20;

-- =====================================================
-- 4. Monthly Revenue
-- =====================================================
SELECT
DATE_TRUNC('month',o.order_date) month,
SUM(od.total_amount) revenue
FROM orders o
JOIN order_details od
ON o.order_id=od.order_id
GROUP BY month
ORDER BY month;

-- =====================================================
-- 5. Yearly Revenue
-- =====================================================
SELECT
EXTRACT(YEAR FROM o.order_date) year,
SUM(od.total_amount) revenue
FROM orders o
JOIN order_details od
ON o.order_id=od.order_id
GROUP BY year
ORDER BY year;

-- =====================================================
-- 6. Revenue Running Total
-- =====================================================
SELECT
month,
revenue,
SUM(revenue) OVER(
ORDER BY month
) running_total
FROM
(
SELECT
DATE_TRUNC('month',o.order_date) month,
SUM(od.total_amount) revenue
FROM orders o
JOIN order_details od
ON o.order_id=od.order_id
GROUP BY month
)x;

-- =====================================================
-- 7. Monthly Moving Average
-- =====================================================
SELECT
month,
revenue,
AVG(revenue) OVER(
ORDER BY month
ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
) moving_average
FROM
(
SELECT
DATE_TRUNC('month',o.order_date) month,
SUM(od.total_amount) revenue
FROM orders o
JOIN order_details od
ON o.order_id=od.order_id
GROUP BY month
)x;

-- =====================================================
-- 8. Product Revenue Rank
-- =====================================================
SELECT
product_id,
SUM(total_amount) revenue,
RANK() OVER(
ORDER BY SUM(total_amount) DESC
) revenue_rank
FROM order_details
GROUP BY product_id;

-- =====================================================
-- 9. Dense Rank Product Revenue
-- =====================================================
SELECT
product_id,
SUM(total_amount) revenue,
DENSE_RANK() OVER(
ORDER BY SUM(total_amount) DESC
)
FROM order_details
GROUP BY product_id;

-- =====================================================
-- 10. Row Number Product Revenue
-- =====================================================
SELECT
product_id,
SUM(total_amount) revenue,
ROW_NUMBER() OVER(
ORDER BY SUM(total_amount) DESC
)
FROM order_details
GROUP BY product_id;

-- =====================================================
-- 11. Revenue Contribution %
-- =====================================================
SELECT
product_id,
SUM(total_amount) revenue,
ROUND(
SUM(total_amount)*100/
SUM(SUM(total_amount)) OVER(),
2
) contribution_percent
FROM order_details
GROUP BY product_id
ORDER BY revenue DESC;

-- =====================================================
-- 12. Top Category Revenue
-- =====================================================
SELECT
c.category_name,
SUM(od.total_amount) revenue
FROM categories c
JOIN products p
ON c.category_id=p.category_id
JOIN order_details od
ON p.product_id=od.product_id
GROUP BY c.category_name
ORDER BY revenue DESC;

-- =====================================================
-- 13. Revenue by State
-- =====================================================
SELECT
c.state,
SUM(od.total_amount) revenue
FROM customers c
JOIN orders o
ON c.customer_id=o.customer_id
JOIN order_details od
ON o.order_id=od.order_id
GROUP BY c.state
ORDER BY revenue DESC;

-- =====================================================
-- 14. Warehouse Revenue Rank
-- =====================================================
SELECT
warehouse_id,
SUM(total_amount) revenue,
RANK() OVER(
ORDER BY SUM(total_amount) DESC
)
FROM orders
JOIN order_details USING(order_id)
GROUP BY warehouse_id;

-- =====================================================
-- 15. Supplier Revenue Rank
-- =====================================================
SELECT
supplier_id,
SUM(total_amount) revenue,
RANK() OVER(
ORDER BY SUM(total_amount) DESC
)
FROM products
JOIN order_details USING(product_id)
GROUP BY supplier_id;

-- =====================================================
-- 16. Customer Order Count
-- =====================================================
SELECT
customer_id,
COUNT(*) total_orders
FROM orders
GROUP BY customer_id
ORDER BY total_orders DESC;

-- =====================================================
-- 17. Average Revenue per Customer
-- =====================================================
SELECT
customer_id,
ROUND(AVG(total_amount),2)
FROM orders
JOIN order_details USING(order_id)
GROUP BY customer_id;

-- =====================================================
-- 18. Product Sales Trend
-- =====================================================
SELECT
product_id,
DATE_TRUNC('month',order_date) month,
SUM(quantity) quantity
FROM orders
JOIN order_details USING(order_id)
GROUP BY product_id,month
ORDER BY product_id,month;

-- =====================================================
-- 19. Monthly Quantity Sold
-- =====================================================
SELECT
DATE_TRUNC('month',order_date),
SUM(quantity)
FROM orders
JOIN order_details USING(order_id)
GROUP BY DATE_TRUNC('month',order_date)
ORDER BY DATE_TRUNC('month',order_date);

-- =====================================================
-- 20. Best Selling Product
-- =====================================================
SELECT
product_id,
SUM(quantity) qty
FROM order_details
GROUP BY product_id
ORDER BY qty DESC
LIMIT 1;

-- =====================================================
-- 21. Worst Selling Product
-- =====================================================
SELECT
product_id,
SUM(quantity) qty
FROM order_details
GROUP BY product_id
ORDER BY qty
LIMIT 1;

-- =====================================================
-- 22. Revenue by Payment Method
-- =====================================================
SELECT
payment_method,
SUM(total_amount) revenue
FROM orders
JOIN order_details USING(order_id)
GROUP BY payment_method;

-- =====================================================
-- 23. Customer Lifetime Revenue
-- =====================================================
SELECT
customer_id,
SUM(total_amount) lifetime_revenue
FROM orders
JOIN order_details USING(order_id)
GROUP BY customer_id
ORDER BY lifetime_revenue DESC;

-- =====================================================
-- 24. Average Delivery Delay
-- =====================================================
SELECT
warehouse_id,
ROUND(AVG(delay_days),2)
FROM shipments
GROUP BY warehouse_id;

-- =====================================================
-- 25. Top Warehouses by Orders
-- =====================================================
SELECT
warehouse_id,
COUNT(*) total_orders
FROM orders
GROUP BY warehouse_id
ORDER BY total_orders DESC;

-- =====================================================
-- Supply Chain & Inventory Intelligence Platform
-- File: 09_Advanced_Analytics.sql
-- Part 2 (Queries 26-50)
-- =====================================================

-- =====================================================
-- 26. Monthly Revenue Growth %
-- =====================================================
WITH monthly_sales AS (
SELECT
DATE_TRUNC('month',o.order_date) month,
SUM(od.total_amount) revenue
FROM orders o
JOIN order_details od
ON o.order_id=od.order_id
GROUP BY month
)
SELECT
month,
revenue,
LAG(revenue) OVER(ORDER BY month) previous_month,
ROUND(
(revenue-LAG(revenue) OVER(ORDER BY month))
*100.0/
NULLIF(LAG(revenue) OVER(ORDER BY month),0),
2
) growth_percent
FROM monthly_sales;

-- =====================================================
-- 27. Revenue Difference
-- =====================================================
SELECT
month,
revenue,
revenue-
LAG(revenue) OVER(ORDER BY month) revenue_difference
FROM
(
SELECT
DATE_TRUNC('month',order_date) month,
SUM(total_amount) revenue
FROM orders
JOIN order_details USING(order_id)
GROUP BY month
)x;

-- =====================================================
-- 28. Next Month Revenue
-- =====================================================
SELECT
month,
revenue,
LEAD(revenue) OVER(ORDER BY month) next_month
FROM
(
SELECT
DATE_TRUNC('month',order_date) month,
SUM(total_amount) revenue
FROM orders
JOIN order_details USING(order_id)
GROUP BY month
)x;

-- =====================================================
-- 29. Running Revenue
-- =====================================================
SELECT
order_date,
SUM(total_amount) revenue,
SUM(SUM(total_amount))
OVER(ORDER BY order_date)
running_revenue
FROM orders
JOIN order_details USING(order_id)
GROUP BY order_date;

-- =====================================================
-- 30. Daily Sales Rank
-- =====================================================
SELECT
order_date,
SUM(total_amount) revenue,
RANK() OVER(
ORDER BY SUM(total_amount) DESC
)
FROM orders
JOIN order_details USING(order_id)
GROUP BY order_date;

-- =====================================================
-- 31. Top Revenue Month
-- =====================================================
SELECT
DATE_TRUNC('month',order_date) month,
SUM(total_amount) revenue
FROM orders
JOIN order_details USING(order_id)
GROUP BY month
ORDER BY revenue DESC
LIMIT 1;

-- =====================================================
-- 32. Lowest Revenue Month
-- =====================================================
SELECT
DATE_TRUNC('month',order_date) month,
SUM(total_amount) revenue
FROM orders
JOIN order_details USING(order_id)
GROUP BY month
ORDER BY revenue
LIMIT 1;

-- =====================================================
-- 33. Top Revenue Category
-- =====================================================
SELECT
c.category_name,
SUM(od.total_amount) revenue
FROM categories c
JOIN products p
ON c.category_id=p.category_id
JOIN order_details od
ON p.product_id=od.product_id
GROUP BY c.category_name
ORDER BY revenue DESC
LIMIT 5;

-- =====================================================
-- 34. Top Revenue Supplier
-- =====================================================
SELECT
supplier_id,
SUM(total_amount) revenue
FROM products
JOIN order_details USING(product_id)
GROUP BY supplier_id
ORDER BY revenue DESC
LIMIT 10;

-- =====================================================
-- 35. Top Revenue Warehouse
-- =====================================================
SELECT
warehouse_id,
SUM(total_amount) revenue
FROM orders
JOIN order_details USING(order_id)
GROUP BY warehouse_id
ORDER BY revenue DESC;

-- =====================================================
-- 36. Product Revenue Cumulative %
-- =====================================================
WITH sales AS
(
SELECT
product_id,
SUM(total_amount) revenue
FROM order_details
GROUP BY product_id
)
SELECT
product_id,
revenue,
SUM(revenue) OVER(
ORDER BY revenue DESC
) cumulative_revenue
FROM sales;

-- =====================================================
-- 37. Quartile Classification
-- =====================================================
SELECT
product_id,
SUM(total_amount) revenue,
NTILE(4)
OVER(
ORDER BY SUM(total_amount) DESC
)
quartile
FROM order_details
GROUP BY product_id;

-- =====================================================
-- 38. Decile Classification
-- =====================================================
SELECT
customer_id,
SUM(total_amount) revenue,
NTILE(10)
OVER(
ORDER BY SUM(total_amount) DESC
)
decile
FROM orders
JOIN order_details USING(order_id)
GROUP BY customer_id;

-- =====================================================
-- 39. Top 20% Customers
-- =====================================================
WITH customer_sales AS
(
SELECT
customer_id,
SUM(total_amount) revenue
FROM orders
JOIN order_details USING(order_id)
GROUP BY customer_id
)
SELECT *
FROM
(
SELECT *,
NTILE(5) OVER(
ORDER BY revenue DESC
) grp
FROM customer_sales
)x
WHERE grp=1;

-- =====================================================
-- 40. Repeat Customers
-- =====================================================
SELECT
customer_id,
COUNT(order_id) orders
FROM orders
GROUP BY customer_id
HAVING COUNT(order_id)>1
ORDER BY orders DESC;

-- =====================================================
-- 41. Average Days Between Orders
-- =====================================================
SELECT
customer_id,
AVG(diff) avg_days
FROM
(
SELECT
customer_id,
order_date-
LAG(order_date)
OVER(
PARTITION BY customer_id
ORDER BY order_date
) diff
FROM orders
)x
GROUP BY customer_id;

-- =====================================================
-- 42. Monthly Customer Count
-- =====================================================
SELECT
DATE_TRUNC('month',join_date),
COUNT(*)
FROM customers
GROUP BY DATE_TRUNC('month',join_date);

-- =====================================================
-- 43. Revenue by Customer Segment
-- =====================================================
SELECT
customer_segment,
SUM(total_amount) revenue
FROM customers
JOIN orders USING(customer_id)
JOIN order_details USING(order_id)
GROUP BY customer_segment;

-- =====================================================
-- 44. Revenue by Gender
-- =====================================================
SELECT
gender,
SUM(total_amount)
FROM customers
JOIN orders USING(customer_id)
JOIN order_details USING(order_id)
GROUP BY gender;

-- =====================================================
-- 45. Revenue by Age Group
-- =====================================================
SELECT
CASE
WHEN age<25 THEN '18-24'
WHEN age<35 THEN '25-34'
WHEN age<45 THEN '35-44'
WHEN age<55 THEN '45-54'
ELSE '55+'
END age_group,
SUM(total_amount)
FROM customers
JOIN orders USING(customer_id)
JOIN order_details USING(order_id)
GROUP BY age_group;

-- =====================================================
-- 46. Warehouse Order Share %
-- =====================================================
SELECT
warehouse_id,
COUNT(*) orders,
ROUND(
COUNT(*)*100.0/
SUM(COUNT(*)) OVER(),
2
) share_percent
FROM orders
GROUP BY warehouse_id;

-- =====================================================
-- 47. Supplier Product Share
-- =====================================================
SELECT
supplier_id,
COUNT(*) products,
ROUND(
COUNT(*)*100.0/
SUM(COUNT(*)) OVER(),
2
)
FROM products
GROUP BY supplier_id;

-- =====================================================
-- 48. Product Price Difference
-- =====================================================
SELECT
product_name,
selling_price,
cost_price,
selling_price-cost_price margin
FROM products
ORDER BY margin DESC;

-- =====================================================
-- 49. Gross Profit
-- =====================================================
SELECT
SUM(
(selling_price-cost_price)
*quantity
) gross_profit
FROM products
JOIN order_details USING(product_id);

-- =====================================================
-- 50. Gross Profit Margin %
-- =====================================================
SELECT
ROUND(
SUM(
(selling_price-cost_price)
*quantity
)*100/
SUM(total_amount),
2
) gross_profit_margin
FROM products
JOIN order_details USING(product_id);


-- =====================================================
-- Supply Chain & Inventory Intelligence Platform
-- File: 09_Advanced_Analytics.sql
-- Part 3 (Queries 51-75)
-- =====================================================

-- =====================================================
-- 51. ABC Inventory Classification
-- =====================================================
WITH product_sales AS
(
SELECT
product_id,
SUM(total_amount) revenue
FROM order_details
GROUP BY product_id
),
abc AS
(
SELECT
product_id,
revenue,
SUM(revenue) OVER(ORDER BY revenue DESC) cumulative_revenue,
SUM(revenue) OVER() total_revenue
FROM product_sales
)
SELECT
product_id,
revenue,
ROUND(cumulative_revenue*100.0/total_revenue,2) cumulative_percent,
CASE
WHEN cumulative_revenue<=total_revenue*0.80 THEN 'A'
WHEN cumulative_revenue<=total_revenue*0.95 THEN 'B'
ELSE 'C'
END inventory_class
FROM abc;

-- =====================================================
-- 52. Pareto Analysis (80/20)
-- =====================================================
WITH sales AS
(
SELECT
product_id,
SUM(total_amount) revenue
FROM order_details
GROUP BY product_id
)
SELECT
product_id,
revenue,
SUM(revenue) OVER(ORDER BY revenue DESC) cumulative_sales,
ROUND(
SUM(revenue) OVER(ORDER BY revenue DESC)
*100.0/
SUM(revenue) OVER(),
2
) cumulative_percentage
FROM sales;

-- =====================================================
-- 53. Dead Stock
-- =====================================================
SELECT
i.product_id,
SUM(i.current_stock) stock
FROM inventory i
LEFT JOIN order_details od
ON i.product_id=od.product_id
WHERE od.product_id IS NULL
GROUP BY i.product_id;

-- =====================================================
-- 54. Overstock Products
-- =====================================================
SELECT *
FROM inventory
WHERE current_stock>maximum_stock;

-- =====================================================
-- 55. Stock-out Risk
-- =====================================================
SELECT *
FROM inventory
WHERE current_stock<reorder_point;

-- =====================================================
-- 56. Inventory Aging Ranking
-- =====================================================
SELECT
product_id,
CURRENT_DATE-last_updated aging_days,
RANK() OVER(
ORDER BY CURRENT_DATE-last_updated DESC
)
FROM inventory;

-- =====================================================
-- 57. Warehouse Inventory Rank
-- =====================================================
SELECT
warehouse_id,
SUM(inventory_value) inventory_value,
DENSE_RANK() OVER(
ORDER BY SUM(inventory_value) DESC
)
FROM inventory
GROUP BY warehouse_id;

-- =====================================================
-- 58. Product Margin Ranking
-- =====================================================
SELECT
product_name,
selling_price-cost_price margin,
RANK() OVER(
ORDER BY selling_price-cost_price DESC
)
FROM products;

-- =====================================================
-- 59. Customer Lifetime Value
-- =====================================================
SELECT
customer_id,
SUM(total_amount) lifetime_value
FROM orders
JOIN order_details USING(order_id)
GROUP BY customer_id
ORDER BY lifetime_value DESC;

-- =====================================================
-- 60. Top 5% Customers
-- =====================================================
WITH customer_sales AS
(
SELECT
customer_id,
SUM(total_amount) revenue
FROM orders
JOIN order_details USING(order_id)
GROUP BY customer_id
)
SELECT *
FROM
(
SELECT *,
NTILE(20)
OVER(
ORDER BY revenue DESC
) grp
FROM customer_sales
)x
WHERE grp=1;

-- =====================================================
-- 61. Monthly Active Customers
-- =====================================================
SELECT
DATE_TRUNC('month',order_date) month,
COUNT(DISTINCT customer_id)
FROM orders
GROUP BY month
ORDER BY month;

-- =====================================================
-- 62. Monthly Repeat Customers
-- =====================================================
SELECT
customer_id,
COUNT(order_id)
FROM orders
GROUP BY customer_id
HAVING COUNT(order_id)>5;

-- =====================================================
-- 63. Top Selling Categories
-- =====================================================
SELECT
c.category_name,
SUM(od.quantity) quantity
FROM categories c
JOIN products p
ON c.category_id=p.category_id
JOIN order_details od
ON p.product_id=od.product_id
GROUP BY c.category_name
ORDER BY quantity DESC;

-- =====================================================
-- 64. Category Revenue Share
-- =====================================================
SELECT
c.category_name,
SUM(od.total_amount) revenue,
ROUND(
SUM(od.total_amount)*100.0/
SUM(SUM(od.total_amount))
OVER(),
2
) share_percent
FROM categories c
JOIN products p
ON c.category_id=p.category_id
JOIN order_details od
ON p.product_id=od.product_id
GROUP BY c.category_name;

-- =====================================================
-- 65. Top Profit Products
-- =====================================================
SELECT
product_name,
SUM((selling_price-cost_price)*quantity) profit
FROM products
JOIN order_details USING(product_id)
GROUP BY product_name
ORDER BY profit DESC
LIMIT 20;

-- =====================================================
-- 66. Warehouse Performance Index
-- =====================================================
SELECT
warehouse_id,
COUNT(order_id) orders_processed,
SUM(total_amount) revenue,
ROUND(AVG(delay_days),2) avg_delay
FROM orders
JOIN order_details USING(order_id)
JOIN shipments USING(order_id)
GROUP BY warehouse_id;

-- =====================================================
-- 67. Supplier Performance Index
-- =====================================================
SELECT
supplier_name,
supplier_rating,
lead_time_days,
defect_rate,
ROUND(
(supplier_rating*25)
-(lead_time_days)
-(defect_rate*5),
2
) performance_score
FROM suppliers
ORDER BY performance_score DESC;

-- =====================================================
-- 68. Monthly Transport Cost Trend
-- =====================================================
SELECT
DATE_TRUNC('month',shipment_date),
SUM(transport_cost)
FROM shipments
GROUP BY DATE_TRUNC('month',shipment_date)
ORDER BY DATE_TRUNC('month',shipment_date);

-- =====================================================
-- 69. Return Rate by Product
-- =====================================================
SELECT
product_id,
COUNT(return_id) returns
FROM returns
JOIN order_details USING(order_detail_id)
GROUP BY product_id
ORDER BY returns DESC;

-- =====================================================
-- 70. Return Rate by Category
-- =====================================================
SELECT
c.category_name,
COUNT(r.return_id) returns
FROM returns r
JOIN order_details od
ON r.order_detail_id=od.order_detail_id
JOIN products p
ON od.product_id=p.product_id
JOIN categories c
ON p.category_id=c.category_id
GROUP BY c.category_name
ORDER BY returns DESC;

-- =====================================================
-- 71. Average Revenue per Order
-- =====================================================
SELECT
ROUND(
SUM(total_amount)/COUNT(DISTINCT order_id),
2
)
FROM order_details;

-- =====================================================
-- 72. Top Revenue Day
-- =====================================================
SELECT
order_date,
SUM(total_amount) revenue
FROM orders
JOIN order_details USING(order_id)
GROUP BY order_date
ORDER BY revenue DESC
LIMIT 1;

-- =====================================================
-- 73. Average Products per Order
-- =====================================================
SELECT
ROUND(
AVG(product_count),
2
)
FROM
(
SELECT
order_id,
COUNT(product_id) product_count
FROM order_details
GROUP BY order_id
)x;

-- =====================================================
-- 74. Executive Business Summary
-- =====================================================
SELECT
COUNT(DISTINCT customer_id) total_customers,
COUNT(DISTINCT product_id) total_products,
SUM(total_amount) revenue,
SUM(quantity) quantity_sold,
AVG(discount) average_discount
FROM order_details
JOIN orders USING(order_id);

-- =====================================================
-- 75. Complete Business Dashboard Dataset
-- =====================================================
SELECT
DATE_TRUNC('month',o.order_date) month,
SUM(od.total_amount) revenue,
SUM(od.quantity) quantity,
COUNT(DISTINCT o.customer_id) customers,
COUNT(DISTINCT od.product_id) products
FROM orders o
JOIN order_details od
ON o.order_id=od.order_id
GROUP BY month
ORDER BY month;
-- Which countries have the most customers?
SELECT country, COUNT(DISTINCT CustomerID) AS total_customers
FROM ecommerce
GROUP BY country
ORDER BY total_customers DESC;

-- Which customers spent the most money?
SELECT CustomerID, SUM (quantity * unitprice) AS Total_spent
FROM ecommerce
GROUP BY CustomerID
ORDER BY total_spent DESC;

-- What is the total revenue by country? 
SELECT country,
SUM(Quantity * UnitPrice) AS total_revenue
FROM ecommerce
GROUP BY country
ORDER BY total_revenue DESC;

-- Which products generate the most revenue?
SELECT description,
SUM(Quantity * UnitPrice) AS total_revenue
FROM ecommerce
WHERE description IS NOT NULL
AND quantity > 0
GROUP BY description
ORDER BY total_revenue DESC;

-- Which products sell the highest quantity?
SELECT description,
SUM(Quantity) AS total_quantity_sold
FROM ecommerce
WHERE Quantity > 0
GROUP BY description
ORDER BY total_quantity_sold DESC
LIMIT 5;

-- Which countries have the highest average customer spending?
SELECT country,
SUM(Quantity * UnitPrice) AS total_revenue,
COUNT(DISTINCT CustomerID) AS total_customers,
SUM(Quantity * UnitPrice) / COUNT(DISTINCT CustomerID) AS avg_customer_spend
FROM ecommerce
WHERE Quantity > 0
AND CustomerID IS NOT NULL
GROUP BY country
ORDER BY avg_customer_spend DESC;

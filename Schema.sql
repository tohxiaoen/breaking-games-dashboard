#Logging sql queries I used in DB Browser for leanrning/reference

#Top 10 products by units sold this period.
SELECT 
product_title,
net_items_sold
FROM shopify_sales
GROUP BY product_title
ORDER BY net_items_sold DESC 
LIMIT 10;

#Top 10 products by total revenue.
SELECT 
 product_title,
 SUM (total_sales) AS revenue
FROM shopify_sales 
GROUP BY revenue DESC
LIMIT 10; 

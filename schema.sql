
#6 Data sources
-shopify_Sales
-shopify_orders
-shopify_checkouts
-referrals 
-meta campaigns 
-meta_ad_sets
#Logging sql queries I reference & run in DB Browser.

#Top 10 products by units sold this period.
SELECT product_title, net_items_sold
FROM shopify_sales
GROUP BY product_title
ORDER BY net_items_sold DESC 
LIMIT 10;

#Top 10 products by total revenue.
SELECT product_title, SUM (total_sales) AS revenue
FROM shopify_sales 
GROUP BY revenue DESC
LIMIT 10; 

#Number of Products in the catalog
SELECT COUNT (*) FROM Shopify Sales; 

#Total Meta Ad Spend
SELECT SUM (spend_usd) FROM meta_campaigns;

#Unit Checkout Sessions started
SELECT COUNT (DISTINCT name)
FROM shopify_checkouts;


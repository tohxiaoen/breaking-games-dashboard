-- Top 10 products by units sold
SELECT product_title, SUM(net_items_sold) AS units
FROM shopify_sales
GROUP BY product_title
ORDER BY units DESC, product_title
LIMIT 10;

-- Top 10 products by revenue
SELECT product_title, SUM(total_sales) AS revenue
FROM shopify_sales
GROUP BY product_title
ORDER BY revenue DESC, product_title
LIMIT 10;

-- Products in the sales export
SELECT COUNT(DISTINCT product_title) AS products FROM shopify_sales;

-- Total Meta ad spend
SELECT SUM(spend_usd) AS meta_spend_usd FROM meta_campaigns;

-- Checkout sessions started (one cart can span several rows)
SELECT COUNT(DISTINCT name) AS checkout_sessions FROM shopify_checkouts;

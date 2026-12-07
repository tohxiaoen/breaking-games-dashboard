-- 5.3 Where carts get abandoned. Module queries ("Find Where and When Carts Get Abandoned"), run by Claude on breaking_games.db, 2026-12-07.
-- Top abandoned products (top 10 used; Klask ties MIXTAPE at 32)
SELECT sc.lineitem_name, COUNT(DISTINCT sc.name) AS carts_with_product,
  (SELECT COUNT(DISTINCT order_name) FROM shopify_orders so WHERE so.product_title = sc.lineitem_name) AS orders_with_product
FROM shopify_checkouts sc WHERE sc.lineitem_name IS NOT NULL
GROUP BY sc.lineitem_name ORDER BY carts_with_product DESC LIMIT 20;
-- Time of day
SELECT substr(created_at, 12, 2) AS hour, COUNT(DISTINCT name) AS carts FROM shopify_checkouts GROUP BY hour ORDER BY hour;
-- Day of week (0 = Sun)
SELECT strftime('%w', substr(created_at, 1, 10)) AS dow, COUNT(DISTINCT name) AS carts FROM shopify_checkouts GROUP BY dow ORDER BY dow;
-- Geography
SELECT billing_country, COUNT(DISTINCT name) AS carts FROM shopify_checkouts WHERE billing_country IS NOT NULL GROUP BY billing_country ORDER BY carts DESC LIMIT 10;
-- Cart size
SELECT products_in_cart, COUNT(*) AS carts FROM (SELECT name, COUNT(*) AS products_in_cart FROM shopify_checkouts GROUP BY name) GROUP BY products_in_cart ORDER BY products_in_cart;
-- Discount usage
SELECT CASE WHEN has_code THEN 'code' ELSE 'no code' END AS discount, COUNT(*) AS carts
FROM (SELECT name, MAX(discount_code IS NOT NULL) AS has_code FROM shopify_checkouts GROUP BY name) GROUP BY has_code;
-- What looks off (Claude's check): 2025 bulk carts, qty >= 3, no billing country -> 194 carts, 194 emails
SELECT COUNT(DISTINCT name), COUNT(DISTINCT email) FROM shopify_checkouts
WHERE lineitem_quantity >= 3 AND billing_country IS NULL AND created_at LIKE '2025%';

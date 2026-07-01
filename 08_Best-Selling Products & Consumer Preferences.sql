SELECT * FROM shop;
# item_overview
SELECT
	COUNT(customer_id),
    ROUND(AVG(review_rating), 2) AS avg_raring,
    season,
	item_purchased,
    category,
    SUM(purchase_amount_usd) / SUM(SUM(purchase_amount_usd)) OVER() * 100 AS pct_revenue,
    SUM(purchase_amount_usd) AS total_sales,
    ROUND(AVG(purchase_amount_usd), 2) AS avg_sale
FROM shop
GROUP BY season, item_purchased, category

UNION ALL
# item_season
SELECT
	COUNT(customer_id),
    ROUND(AVG(review_rating), 2) AS avg_raring,
    season,
    item_purchased,
    category,
    SUM(purchase_amount_usd) / SUM(SUM(purchase_amount_usd)) OVER() * 100 AS pct_revenue,
    SUM(purchase_amount_usd) AS total_sales,
    ROUND(AVG(purchase_amount_usd), 2) AS avg_sale
FROM shop
GROUP BY season, item_purchased, category;

# item_gender
SELECT
	COUNT(customer_id),
    AVG(review_rating) AS avg_raring,
	gender,
	item_purchased,
    category,
    SUM(purchase_amount_usd) AS total_sales,
    ROUND(AVG(purchase_amount_usd), 2) AS avg_sale
FROM shop
GROUP BY gender, item_purchased
ORDER BY gender, total_sales DESC;

# item_age
WITH X AS (SELECT
			CASE
				WHEN age BETWEEN 18 AND 24 THEN '18-24'
				WHEN age BETWEEN 25 AND 34 THEN '25-34'
				WHEN age BETWEEN 35 AND 44 THEN '35-44'
				WHEN age BETWEEN 45 AND 54 THEN '45-54'
                WHEN age BETWEEN 55 AND 64 THEN '55-64'
				ELSE '65 +'
			END AS age_group,
            purchase_amount_usd,
            item_purchased,
            category,
            COUNT(customer_id),
            AVG(review_rating) AS avg_raring
		FROM shop)
SELECT
	COUNT(customer_id),
    AVG(review_rating) AS avg_raring,
	age_group,
	item_purchased,
    category,
    SUM(purchase_amount_usd) AS total_sales,
    ROUND(AVG(purchase_amount_usd), 2) AS avg_sale
FROM X
GROUP BY age_group, item_purchased
ORDER BY age_group, total_sales DESC;

# color_category
SELECT
	COUNT(customer_id),
    AVG(review_rating) AS avg_raring,
	category,
    color,
    COUNT(*) AS sum_purchases
FROM shop
GROUP BY category, color
ORDER BY category, sum_purchases DESC;

# size_category
SELECT
	COUNT(customer_id),
    AVG(review_rating) AS avg_raring,
	category,
    size,
    COUNT(*) AS sum_purchases
FROM shop
GROUP BY category, size
ORDER BY category, sum_purchases DESC;


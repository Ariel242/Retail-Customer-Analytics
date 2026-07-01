SELECT * FROM shop;

# Top sellimg Categories per Season

WITH X AS (
SELECT
	season,
    category,
	SUM(purchase_amount_usd) AS total_rev
FROM shop
GROUP BY season, category
ORDER BY season, category),

ranked_categories AS (
	SELECT
		season,
        category,
        total_rev,
        DENSE_RANK() OVER(PARTITION BY season ORDER BY total_rev) AS rev_rank
	FROM X
    ORDER BY season, total_rev DESC)

SELECT 
	season,
    category,
    total_rev
FROM ranked_categories
WHERE rev_rank = 1
ORDER BY season, total_rev DESC;

SELECT
    season,
    category,
    SUM(purchase_amount_usd) AS total_rev
FROM shop
GROUP BY season, category
ORDER BY season, total_rev DESC;

# Seasonal Discount Effctiveness

SELECT
	season,
	SUM(CASE WHEN discount_applied_f = 1 THEN purchase_amount_usd ELSE 0 END) AS total_rev_discount,
    SUM(purchase_amount_usd) AS total_rev,
    ROUND(SUM(CASE WHEN discount_applied_f = 1 THEN purchase_amount_usd ELSE 0 END) / SUM(purchase_amount_usd) * 100.0, 2) AS discount_rev_pct
FROM shop
GROUP BY season;

SELECT
    season,
    SUM(purchase_amount_usd) AS total_revenue,
    ROUND(AVG(purchase_amount_usd), 2) AS avg_purchase_value,
    ROUND(AVG(discount_applied_f) * 100, 2) AS discount_usage_rate
FROM shop
GROUP BY season
ORDER BY total_revenue DESC;

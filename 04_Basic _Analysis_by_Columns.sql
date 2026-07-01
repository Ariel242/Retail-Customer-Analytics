SELECT * FROM shop LIMIT 10;

-- Duplication check

SELECT customer_id, COUNT(*) AS cnt
FROM vw_shopping
GROUP BY customer_id
HAVING COUNT(*) > 1
ORDER BY cnt DESC
LIMIT 20;

-- age

SELECT
	MIN(age) AS min_age,
    MAX(age) AS max_age,
    ROUND(AVG(age), 1) AS avg_age,
    ROUND(STDDEV_SAMP(age), 1) AS sd_age
FROM shop;

WITH D AS (SELECT
			CASE
				WHEN age BETWEEN 18 AND 24 THEN '18-24'
				WHEN age BETWEEN 25 AND 34 THEN '25-34'
				WHEN age BETWEEN 35 AND 44 THEN '35-44'
				WHEN age BETWEEN 45 AND 54 THEN '45-54'
				ELSE '55 +'
			END AS age_group,
            purchase_amount_usd
		FROM shop)
SELECT 
	age_group,
    COUNT(*) AS customer_amount,
	SUM(purchase_amount_usd) AS total_purchase
FROM D
GROUP BY age_group
ORDER BY age_group;

-- gender

SELECT
	SUM(CASE WHEN LOWER(gender) = 'male' THEN 1 ELSE 0 END) AS male_cnt,
    SUM(CASE WHEN LOWER(gender) = 'female' THEN 1 ELSE 0 END) AS female_cnt,
    ROUND(AVG(CASE WHEN LOWER(gender) = 'male' THEN 1 ELSE 0 END), 2) AS male_share
FROM shop;

-- item_purchased

SELECT
	item_purchased AS item,
	COUNT(*) AS item_cnt
FROM shop
GROUP BY item_purchased;

-- category

SELECT
	category,
    COUNT(*) AS cnt
FROM shop
GROUP BY category
ORDER BY cnt DESC;

-- purchase_amount_usd

SELECT
	MIN(purchase_amount_usd) AS min,
    MAX(purchase_amount_usd) AS max,
    ROUND(AVG(purchase_amount_usd), 2) AS AVG_,
    ROUND(STDDEV_SAMP(purchase_amount_usd), 2) AS sd
FROM shop;

-- location

SELECT
	location,
    COUNT(*) AS cnt
FROM shop
GROUP BY location
ORDER BY cnt DESC;

-- size

SELECT
	size,
    COUNT(*) AS cnt
FROM shop
GROUP BY size
ORDER BY cnt DESC;

-- color

SELECT
	color,
    COUNT(*) AS cnt
FROM shop
GROUP BY color
ORDER BY cnt DESC;

-- season

SELECT
	season,
    COUNT(*) AS cnt
FROM shop
GROUP BY season
ORDER BY cnt DESC;

-- review_rating

SELECT
	MIN(review_rating) AS min,
    MAX(review_rating) AS max,
    ROUND(AVG(review_rating), 2) AS avg_review
FROM shop;

-- subscription_status

SELECT
	SUM(CASE WHEN subscription_status = 'Yes' THEN 1 ELSE 0 END) AS subs_cnt,
    SUM(CASE WHEN subscription_status = 'No' THEN 1 ELSE 0 END) not_subs_cnt,
    ROUND(AVG(CASE WHEN subscription_status = 'Yes' THEN 1 ELSE 0 END), 2) AS subs_share
FROM shop;

-- payment_method

SELECT
	payment_method,
	COUNT(*) AS cnt
FROM shop
GROUP BY payment_method
ORDER BY cnt DESC;

-- shipping_type

SELECT
	shipping_type,
	COUNT(*) AS cnt
FROM shop
GROUP BY shipping_type
ORDER BY cnt DESC;

-- discount_applied_f

SELECT
	SUM(discount_applied_f) AS applied_cnt,
    ROUND(AVG(discount_applied_f), 2) AS applied_share
FROM shop;

-- promo_code_used_f

SELECT
	SUM(promo_code_used_f) AS code_used_cnt,
    ROUND(AVG(promo_code_used_f), 2) AS code_used_share
FROM shop;

-- previous_purchases

SELECT
	MIN(previous_purchases) AS min,
    MAX(previous_purchases) AS max,
    ROUND(AVG(previous_purchases), 2) AS avg_previous_purchase,
    ROUND(STDDEV_SAMP(previous_purchases), 2) AS std
FROM shop;

-- preferred_payment_method

SELECT
	preferred_payment_method,
	COUNT(*) AS cnt
FROM shop
GROUP BY preferred_payment_method
ORDER BY cnt DESC;

-- frequency_of_purchases

SELECT
	frequency_of_purchases,
	COUNT(*) AS cnt
FROM shop
GROUP BY frequency_of_purchases
ORDER BY cnt;

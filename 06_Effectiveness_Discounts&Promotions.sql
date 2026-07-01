SELECT *
FROM shop;
SELECT *
FROM table1;
SELECT *
FROM table2;

# Promotion Effectiveness Rate - promo code

SELECT
	ROUND(
	(SUM(CASE WHEN promo_code_used_f = 1 THEN purchase_amount_usd END) -
    SUM(CASE WHEN promo_code_used_f = 0 THEN purchase_amount_usd END)) /
    NULLIF(SUM(CASE WHEN promo_code_used_f = 0 THEN purchase_amount_usd END), 0) * 100.0,
    2) AS Promotion_Effectivness_Rate
FROM shop;

# Average Discount Impact on Purchase Amount

SELECT
	ROUND(
		AVG(CASE WHEN discount_applied_f = 1 THEN purchase_amount_usd END) -
        AVG(CASE WHEN discount_applied_f = 0 THEN purchase_amount_usd END)
	, 2) AS Avg_discount_impact
FROM shop;

# Promo Code Rate

SELECT
	ROUND(
		SUM(CASE WHEN promo_code_used_f = 1 THEN 1 ELSE 0 END) /
		COUNT(*) * 100.0, 2) AS promo_code_usage_rate
FROM shop;

# Discounts & Promotions Effectiveness Analysis

SELECT 
	'overall' AS analysis_level,
    'All' AS group_value,
	# promo
	SUM(CASE WHEN promo_code_used_f = 1 THEN 1 ELSE 0 END) AS promo_customers,
    SUM(CASE WHEN promo_code_used_f = 0 THEN 1 ELSE 0 END) AS non_promo_customers,
    ROUND(SUM(CASE WHEN promo_code_used_f = 1 THEN 1 ELSE 0 END) / COUNT(*) * 100.0, 2) AS promo_usage_rate,
    ROUND(AVG(CASE WHEN promo_code_used_f = 1 THEN purchase_amount_usd ELSE NULL END), 2) AS avg_customer_spend_with_promo,
    ROUND(AVG(CASE WHEN promo_code_used_f = 0 THEN purchase_amount_usd ELSE NULL END), 2) AS avg_customer_spend_without_promo,
    # lift
    ROUND((AVG(CASE WHEN promo_code_used_f = 1 THEN purchase_amount_usd ELSE NULL END)) -
    AVG(CASE WHEN promo_code_used_f = 0 THEN purchase_amount_usd ELSE NULL END), 1) AS promo_lift,
    ROUND(((AVG(CASE WHEN promo_code_used_f = 1 THEN purchase_amount_usd ELSE NULL END) -
    AVG(CASE WHEN promo_code_used_f = 0 THEN purchase_amount_usd ELSE NULL END)) /
    NULLIF(AVG(CASE WHEN promo_code_used_f = 0 THEN purchase_amount_usd ELSE NULL END), 0) * 100.0), 2) AS promo_lift_pct,
    
    # discount
    SUM(CASE WHEN discount_applied_f = 1 THEN 1 ELSE 0 END) AS discount_customers,
    SUM(CASE WHEN discount_applied_f = 0 THEN 1 ELSE 0 END) AS non_discount_customers,
    ROUND(SUM(CASE WHEN discount_applied_f = 1 THEN 1 ELSE 0 END) / COUNT(*) * 100.0, 2) AS discount_usage_rate,
    ROUND(AVG(CASE WHEN discount_applied_f = 1 THEN purchase_amount_usd ELSE NULL END), 2) AS avg_customer_spend_with_discount,
    ROUND(AVG(CASE WHEN discount_applied_f = 0 THEN purchase_amount_usd ELSE NULL END), 2) AS avg_customer_spend_without_discount,
    # lift
    ROUND((AVG(CASE WHEN discount_applied_f = 1 THEN purchase_amount_usd ELSE NULL END)) -
    AVG(CASE WHEN discount_applied_f = 0 THEN purchase_amount_usd ELSE NULL END), 1) AS discount_lift,
    ROUND(((AVG(CASE WHEN discount_applied_f = 1 THEN purchase_amount_usd ELSE NULL END) -
    AVG(CASE WHEN discount_applied_f = 0 THEN purchase_amount_usd ELSE NULL END)) / 
    NULLIF(AVG(CASE WHEN discount_applied_f = 0 THEN purchase_amount_usd ELSE NULL END), 0) * 100.0), 2) AS discount_lift_pct
    
FROM shop

UNION ALL

SELECT 
	'category' AS analysis_level,
     category AS group_value,
	# promo
	SUM(CASE WHEN promo_code_used_f = 1 THEN 1 ELSE 0 END) AS promo_customers,
    SUM(CASE WHEN promo_code_used_f = 0 THEN 1 ELSE 0 END) AS non_promo_customers,
    ROUND(SUM(CASE WHEN promo_code_used_f = 1 THEN 1 ELSE 0 END) / COUNT(*) * 100.0, 2) AS promo_usage_rate,
    ROUND(AVG(CASE WHEN promo_code_used_f = 1 THEN purchase_amount_usd ELSE NULL END), 2) AS avg_customer_spend_with_promo,
    ROUND(AVG(CASE WHEN promo_code_used_f = 0 THEN purchase_amount_usd ELSE NULL END), 2) AS avg_customer_spend_without_promo,
    # lift
    ROUND((AVG(CASE WHEN promo_code_used_f = 1 THEN purchase_amount_usd ELSE NULL END)) -
    AVG(CASE WHEN promo_code_used_f = 0 THEN purchase_amount_usd ELSE NULL END), 1) AS promo_lift,
    ROUND(((AVG(CASE WHEN promo_code_used_f = 1 THEN purchase_amount_usd ELSE NULL END) -
    AVG(CASE WHEN promo_code_used_f = 0 THEN purchase_amount_usd ELSE NULL END)) /
    NULLIF(AVG(CASE WHEN promo_code_used_f = 0 THEN purchase_amount_usd ELSE NULL END), 0) * 100.0), 2) AS promo_lift_pct,
    
    # discount
    SUM(CASE WHEN discount_applied_f = 1 THEN 1 ELSE 0 END) AS discount_customers,
    SUM(CASE WHEN discount_applied_f = 0 THEN 1 ELSE 0 END) AS non_discount_customers,
    ROUND(SUM(CASE WHEN discount_applied_f = 1 THEN 1 ELSE 0 END) / COUNT(*) * 100.0, 2) AS discount_usage_rate,
    ROUND(AVG(CASE WHEN discount_applied_f = 1 THEN purchase_amount_usd ELSE NULL END), 2) AS avg_customer_spend_with_discount,
    ROUND(AVG(CASE WHEN discount_applied_f = 0 THEN purchase_amount_usd ELSE NULL END), 2) AS avg_customer_spend_without_discount,
    # lift
    ROUND((AVG(CASE WHEN discount_applied_f = 1 THEN purchase_amount_usd ELSE NULL END)) -
    AVG(CASE WHEN discount_applied_f = 0 THEN purchase_amount_usd ELSE NULL END), 1) AS discount_lift,
    ROUND(((AVG(CASE WHEN discount_applied_f = 1 THEN purchase_amount_usd ELSE NULL END) -
    AVG(CASE WHEN discount_applied_f = 0 THEN purchase_amount_usd ELSE NULL END)) / 
    NULLIF(AVG(CASE WHEN discount_applied_f = 0 THEN purchase_amount_usd ELSE NULL END), 0) * 100.0), 2) AS discount_lift_pct
    
FROM shop
GROUP BY category

UNION ALL

SELECT 
	'season' AS analysis_level,
     season AS group_value,
	# promo
	SUM(CASE WHEN promo_code_used_f = 1 THEN 1 ELSE 0 END) AS promo_customers,
    SUM(CASE WHEN promo_code_used_f = 0 THEN 1 ELSE 0 END) AS non_promo_customers,
    ROUND(SUM(CASE WHEN promo_code_used_f = 1 THEN 1 ELSE 0 END) / COUNT(*) * 100.0, 2) AS promo_usage_rate,
    ROUND(AVG(CASE WHEN promo_code_used_f = 1 THEN purchase_amount_usd ELSE NULL END), 2) AS avg_customer_spend_with_promo,
    ROUND(AVG(CASE WHEN promo_code_used_f = 0 THEN purchase_amount_usd ELSE NULL END), 2) AS avg_customer_spend_without_promo,
    # lift
    ROUND((AVG(CASE WHEN promo_code_used_f = 1 THEN purchase_amount_usd ELSE NULL END)) -
    AVG(CASE WHEN promo_code_used_f = 0 THEN purchase_amount_usd ELSE NULL END), 1) AS promo_lift,
    ROUND(((AVG(CASE WHEN promo_code_used_f = 1 THEN purchase_amount_usd ELSE NULL END) -
    AVG(CASE WHEN promo_code_used_f = 0 THEN purchase_amount_usd ELSE NULL END)) /
    NULLIF(AVG(CASE WHEN promo_code_used_f = 0 THEN purchase_amount_usd ELSE NULL END), 0) * 100.0), 2) AS promo_lift_pct,
    
    # discount
    SUM(CASE WHEN discount_applied_f = 1 THEN 1 ELSE 0 END) AS discount_customers,
    SUM(CASE WHEN discount_applied_f = 0 THEN 1 ELSE 0 END) AS non_discount_customers,
    ROUND(SUM(CASE WHEN discount_applied_f = 1 THEN 1 ELSE 0 END) / COUNT(*) * 100.0, 2) AS discount_usage_rate,
    ROUND(AVG(CASE WHEN discount_applied_f = 1 THEN purchase_amount_usd ELSE NULL END), 2) AS avg_customer_spend_with_discount,
    ROUND(AVG(CASE WHEN discount_applied_f = 0 THEN purchase_amount_usd ELSE NULL END), 2) AS avg_customer_spend_without_discount,
    # lift
    ROUND((AVG(CASE WHEN discount_applied_f = 1 THEN purchase_amount_usd ELSE NULL END)) -
    AVG(CASE WHEN discount_applied_f = 0 THEN purchase_amount_usd ELSE NULL END), 1) AS discount_lift,
    ROUND(((AVG(CASE WHEN discount_applied_f = 1 THEN purchase_amount_usd ELSE NULL END) -
    AVG(CASE WHEN discount_applied_f = 0 THEN purchase_amount_usd ELSE NULL END)) / 
    NULLIF(AVG(CASE WHEN discount_applied_f = 0 THEN purchase_amount_usd ELSE NULL END), 0) * 100.0), 2) AS discount_lift_pct
    
FROM shop
GROUP BY season

UNION ALL

SELECT 
	'subscription_status' AS analysis_level,
     subscription_status AS group_value,
	# promo
	SUM(CASE WHEN promo_code_used_f = 1 THEN 1 ELSE 0 END) AS promo_customers,
    SUM(CASE WHEN promo_code_used_f = 0 THEN 1 ELSE 0 END) AS non_promo_customers,
    ROUND(SUM(CASE WHEN promo_code_used_f = 1 THEN 1 ELSE 0 END) / COUNT(*) * 100.0, 2) AS promo_usage_rate,
    ROUND(AVG(CASE WHEN promo_code_used_f = 1 THEN purchase_amount_usd ELSE NULL END), 2) AS avg_customer_spend_with_promo,
    ROUND(AVG(CASE WHEN promo_code_used_f = 0 THEN purchase_amount_usd ELSE NULL END), 2) AS avg_customer_spend_without_promo,
    # lift
    ROUND((AVG(CASE WHEN promo_code_used_f = 1 THEN purchase_amount_usd ELSE NULL END)) -
    AVG(CASE WHEN promo_code_used_f = 0 THEN purchase_amount_usd ELSE NULL END), 1) AS promo_lift,
    ROUND(((AVG(CASE WHEN promo_code_used_f = 1 THEN purchase_amount_usd ELSE NULL END) -
    AVG(CASE WHEN promo_code_used_f = 0 THEN purchase_amount_usd ELSE NULL END)) /
    NULLIF(AVG(CASE WHEN promo_code_used_f = 0 THEN purchase_amount_usd ELSE NULL END), 0) * 100.0), 2) AS promo_lift_pct,
    
    # discount
    SUM(CASE WHEN discount_applied_f = 1 THEN 1 ELSE 0 END) AS discount_customers,
    SUM(CASE WHEN discount_applied_f = 0 THEN 1 ELSE 0 END) AS non_discount_customers,
    ROUND(SUM(CASE WHEN discount_applied_f = 1 THEN 1 ELSE 0 END) / COUNT(*) * 100.0, 2) AS discount_usage_rate,
    ROUND(AVG(CASE WHEN discount_applied_f = 1 THEN purchase_amount_usd ELSE NULL END), 2) AS avg_customer_spend_with_discount,
    ROUND(AVG(CASE WHEN discount_applied_f = 0 THEN purchase_amount_usd ELSE NULL END), 2) AS avg_customer_spend_without_discount,
    # lift
    ROUND((AVG(CASE WHEN discount_applied_f = 1 THEN purchase_amount_usd ELSE NULL END)) -
    AVG(CASE WHEN discount_applied_f = 0 THEN purchase_amount_usd ELSE NULL END), 1) AS discount_lift,
    ROUND(((AVG(CASE WHEN discount_applied_f = 1 THEN purchase_amount_usd ELSE NULL END) -
    AVG(CASE WHEN discount_applied_f = 0 THEN purchase_amount_usd ELSE NULL END)) / 
    NULLIF(AVG(CASE WHEN discount_applied_f = 0 THEN purchase_amount_usd ELSE NULL END), 0) * 100.0), 2) AS discount_lift_pct
    
FROM shop
GROUP BY subscription_status;






USE shoppingdb;
SELECT * FROM shop;

SELECT 
    customer_id,
    age,
    gender,
    item_purchased,
    category,
    purchase_amount_usd,
    review_rating,
    subscription_status,
    payment_method,
    shipping_type,
    discount_applied_f,
    promo_code_used_f,
    previous_purchases,
    frequency_of_purchases
FROM shop; 
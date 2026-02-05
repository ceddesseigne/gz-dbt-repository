SELECT 
    orders_id,
    date_date,
    revenue,
    quantity,
    purchase_cost,
    ROUND((margin),2) AS Marge
FROM {{ ref('int_sales_margin')}} 
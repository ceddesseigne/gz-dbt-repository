SELECT *,
quantity*purchase_price AS purchase_cost,
ROUND(revenue - (quantity*purchase_price),1) AS margin
FROM {{ ref('stg_RAW__product')}} AS P
LEFT JOIN {{ ref('stg_RAW__sales')}} AS S
ON P.products_id = S.product_id
SELECT *
FROM {{ ref('fct_sales') }}
WHERE NET_SALES < 0
   OR TOTAL_AMOUNT < 0
SELECT
    o.ORDER_ID,
    l.LINE_NUMBER,
    o.CUSTOMER_ID,
    l.PRODUCT_ID,
    o.ORDER_DATE,
    o.ORDER_STATUS,

    l.QUANTITY,
    l.EXTENDED_PRICE,
    l.DISCOUNT,
    l.TAX,

    -- Discount amount
    l.EXTENDED_PRICE * l.DISCOUNT
        AS DISCOUNT_AMOUNT,

    -- Sales excluding tax
    l.EXTENDED_PRICE * (1 - l.DISCOUNT)
        AS NET_SALES,

    -- Tax amount after discount
    l.EXTENDED_PRICE * (1 - l.DISCOUNT) * l.TAX
        AS TAX_AMOUNT,

    -- Total including tax
    l.EXTENDED_PRICE * (1 - l.DISCOUNT) * (1 + l.TAX)
        AS TOTAL_AMOUNT

FROM {{ ref('stg_orders') }} o

INNER JOIN {{ ref('stg_lineitem') }} l
    ON o.ORDER_ID = l.ORDER_ID
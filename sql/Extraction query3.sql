WITH customerOrder AS (
SELECT o.order_id, c.customer_unique_id, o.order_status,
o.order_delivered_carrier_date, o.order_delivered_customer_date,
o.order_estimated_delivery_date

FROM olist_orders_dataset AS o
INNER JOIN olist_customers_dataset AS c
ON o.customer_id = c.customer_id
)

SELECT CO.order_id, CO.customer_unique_id, CO.order_status,
P.payment_type, P.payment_value,
CO.order_delivered_carrier_date, CO.order_delivered_customer_date,
CO.order_estimated_delivery_date

FROM customerOrder AS CO
INNER JOIN olist_order_payments_dataset as P
on co.order_id = P.order_id
;
-- Cruza itens de pedido com produtos (INNER: só itens com produto válido)
-- e liga pagamentos com LEFT JOIN para manter o item mesmo sem registo em payments.
SELECT
    oo.order_id,
    oo.product_id,
    p.product_category_name,
    oo.price,
    oo.freight_value,
    op.payment_type,
    op.payment_value
FROM olist_order_items_dataset AS oo
INNER JOIN olist_products_dataset AS p
    ON oo.product_id = p.product_id
LEFT JOIN olist_order_payments_dataset AS op
    ON oo.order_id = op.order_id
LIMIT 20;
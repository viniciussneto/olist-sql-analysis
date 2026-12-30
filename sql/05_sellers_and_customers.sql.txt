-- 1. Top 10 vendedores por receita de itens (sem contar frete)
SELECT
    s.seller_id,
    s.seller_state,
    COUNT(*) AS total_itens_vendidos,
    COUNT(DISTINCT oo.order_id) AS pedidos_distintos,
    ROUND(SUM(oo.price)::numeric, 2) AS receita_itens,
    ROUND(AVG(oo.freight_value)::numeric, 2) AS frete_medio
FROM olist_order_items_dataset AS oo
INNER JOIN olist_sellers_dataset AS s
    ON oo.seller_id = s.seller_id
GROUP BY s.seller_id, s.seller_state
ORDER BY receita_itens DESC
LIMIT 10;

-- 2. Distribuição de clientes por estado
SELECT
    customer_state,
    COUNT(DISTINCT customer_unique_id) AS clientes_unicos,
    COUNT(*) AS total_registros
FROM olist_customers_dataset
GROUP BY customer_state
ORDER BY clientes_unicos DESC;
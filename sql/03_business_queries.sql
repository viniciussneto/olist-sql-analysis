-- Categorias com maior volume de itens vendidos (evitando somar payment_value direto após JOIN 1:N)
SELECT
    COALESCE(p.product_category_name, 'sem_categoria') AS categoria,
    COUNT(*) AS total_itens,
    COUNT(DISTINCT oo.order_id) AS pedidos_distintos,
    ROUND(SUM(oo.price)::numeric, 2) AS receita_itens
FROM olist_order_items_dataset AS oo
INNER JOIN olist_products_dataset AS p
    ON oo.product_id = p.product_id
GROUP BY 1
ORDER BY receita_itens DESC
LIMIT 15;
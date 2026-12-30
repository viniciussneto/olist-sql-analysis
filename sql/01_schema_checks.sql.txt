-- 1. Confere colunas de uma tabela específica
SELECT
    column_name,
    data_type
FROM information_schema.columns
WHERE table_schema = 'public'
  AND table_name = 'olist_order_items_dataset'
ORDER BY ordinal_position;

-- 2. Comparar total de linhas vs. chaves distintas 
SELECT
    COUNT(*) AS total_linhas,
    COUNT(DISTINCT order_id) AS pedidos_distintos,
    COUNT(DISTINCT product_id) AS produtos_distintos
FROM olist_order_items_dataset;
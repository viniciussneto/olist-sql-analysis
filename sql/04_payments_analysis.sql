-- 1. Distribuição por tipo de pagamento: volume, valor total e ticket médio
SELECT
    payment_type,
    COUNT(*) AS total_transacoes,
    COUNT(DISTINCT order_id) AS pedidos_distintos,
    ROUND(SUM(payment_value)::numeric, 2) AS valor_total,
    ROUND(AVG(payment_value)::numeric, 2) AS ticket_medio
FROM olist_order_payments_dataset
GROUP BY payment_type
ORDER BY valor_total DESC;

-- 2. Parcelamento médio e máximo no cartão de crédito
SELECT
    payment_installments,
    COUNT(*) AS total_transacoes,
    ROUND(AVG(payment_value)::numeric, 2) AS valor_medio
FROM olist_order_payments_dataset
WHERE payment_type = 'credit_card'
GROUP BY payment_installments
ORDER BY payment_installments;
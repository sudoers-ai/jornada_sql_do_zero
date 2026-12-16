-- ==========================================================================
-- Chamado p3: o fechamento de novembro (Financeiro)
--
-- Corrija AQUI e rode:   make rodar c=p3
-- Depois confira:        make conferir c=p3
-- O original fica em cenarios/p3/consulta.sql.
-- ==========================================================================
SELECT count(*) AS pedidos, sum(valor_produtos) AS faturamento
FROM pedidos
WHERE status <> 'cancelado'
  AND data_pedido BETWEEN '2026-11-01' AND '2026-11-30';

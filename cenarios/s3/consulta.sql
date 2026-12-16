-- ==========================================================================
-- Chamado s3: faturamento e itens por estado (Diretoria)
--
-- Corrija AQUI e rode:   make rodar c=s3
-- Depois confira:        make conferir c=s3
-- O original fica em cenarios/s3/consulta.sql.
-- ==========================================================================
SELECT c.uf,
       sum(p.valor_produtos) AS faturamento,
       sum(i.quantidade)     AS itens
FROM pedidos p
JOIN clientes c     ON c.id_cliente = p.id_cliente
JOIN itens_pedido i ON i.id_pedido  = p.id_pedido
WHERE p.status <> 'cancelado'
GROUP BY c.uf
ORDER BY c.uf;

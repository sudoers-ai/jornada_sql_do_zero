-- ==========================================================================
-- Chamado p2: frete médio por estado (Logística)
--
-- Corrija AQUI e rode:   make rodar c=p2
-- Depois confira:        make conferir c=p2
-- O original fica em cenarios/p2/consulta.sql.
-- ==========================================================================
SELECT c.uf, round(avg(p.frete), 2) AS frete_medio
FROM pedidos p
JOIN clientes c ON c.id_cliente = p.id_cliente
GROUP BY c.uf
ORDER BY c.uf;

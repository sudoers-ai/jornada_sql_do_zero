-- ==========================================================================
-- Chamado s1: pedidos por cliente (CRM)
--
-- Corrija AQUI e rode:   make rodar c=s1
-- Depois confira:        make conferir c=s1
-- O original fica em cenarios/s1/consulta.sql.
-- ==========================================================================
SELECT c.nome, count(*) AS pedidos
FROM clientes c
JOIN pedidos p ON p.id_cliente = c.id_cliente
GROUP BY c.id_cliente, c.nome
ORDER BY pedidos DESC;

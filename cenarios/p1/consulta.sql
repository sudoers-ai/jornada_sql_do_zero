-- ==========================================================================
-- Chamado p1: clientes por estado (Comercial)
--
-- Corrija AQUI e rode:   make rodar c=p1
-- Depois confira:        make conferir c=p1
-- O original fica em cenarios/p1/consulta.sql.
-- ==========================================================================
SELECT uf, count(email) AS clientes
FROM clientes
GROUP BY uf
ORDER BY uf;

-- ==========================================================================
-- Chamado j3: os 5 itens mais caros do fornecedor (Compras)
--
-- Corrija AQUI e rode:   make rodar c=j3
-- Depois confira:        make conferir c=j3
-- O original fica em cenarios/j3/consulta.sql.
-- ==========================================================================
SELECT produto, preco
FROM chamados.catalogo_fornecedor
ORDER BY preco DESC
LIMIT 5;

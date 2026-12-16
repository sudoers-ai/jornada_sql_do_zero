-- ==========================================================================
-- Chamado s2: o reajuste de 10% nos Acessórios (Financeiro)
--
-- Corrija AQUI e rode:   make rodar c=s2
-- Depois confira:        make conferir c=s2
-- O original fica em cenarios/s2/consulta.sql.
--
-- O script roda dentro de uma transação (BEGIN ... ROLLBACK). O ROLLBACK do fim
-- desfaz tudo: é o ENSAIO, nada fica gravado. Quando a conferência estiver certa,
-- troque o ROLLBACK por COMMIT e rode UMA vez.
-- ==========================================================================
BEGIN;

UPDATE chamados.precos
SET preco = preco * 1.10;

-- a conferência: quantos produtos mudaram de preço, em cada categoria
SELECT n.categoria, count(*) AS mudaram
FROM chamados.precos n
JOIN produtos o ON o.id_produto = n.id_produto
WHERE n.preco <> o.preco
GROUP BY n.categoria
ORDER BY n.categoria;

ROLLBACK;

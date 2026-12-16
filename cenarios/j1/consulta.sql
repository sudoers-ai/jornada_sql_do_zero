-- ==========================================================================
-- Chamado j1: os inscritos de Belo Horizonte (Marketing)
--
-- Corrija AQUI e rode:   make rodar c=j1
-- Depois confira:        make conferir c=j1
-- O original fica em cenarios/j1/consulta.sql.
-- ==========================================================================
SELECT nome, email
FROM chamados.inscritos
WHERE cidade = 'BELO HORIZONTE';

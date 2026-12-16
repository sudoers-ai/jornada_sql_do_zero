-- ==========================================================================
-- Chamado j2: quem não informou o telefone (Atendimento)
--
-- Corrija AQUI e rode:   make rodar c=j2
-- Depois confira:        make conferir c=j2
-- O original fica em cenarios/j2/consulta.sql.
-- ==========================================================================
SELECT nome, email
FROM clientes
WHERE telefone = NULL;

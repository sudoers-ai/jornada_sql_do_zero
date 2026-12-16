**Dica 1: onde olhar.** No `make psql`, veja os pedidos do fim do mês:
`SELECT id_pedido, data_pedido, status FROM pedidos WHERE data_pedido >= '2026-11-29' ORDER BY data_pedido LIMIT 8;`.
A coluna `data_pedido` guarda a data **e a hora**.

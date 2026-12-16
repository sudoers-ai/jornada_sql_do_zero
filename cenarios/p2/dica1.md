**Dica 1: onde olhar.** No `make psql`: `SELECT id_pedido, frete FROM pedidos LIMIT 20;`. Os fretes
em branco são `NULL`: no sistema da loja, o frete grátis fica gravado sem valor (veja com
`\d+ pedidos`, na descrição da coluna).

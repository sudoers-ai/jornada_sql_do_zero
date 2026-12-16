**Dica 1: onde olhar.** Rode só o faturamento, sem o `JOIN` com `itens_pedido`. No `make psql`:
`SELECT c.uf, sum(p.valor_produtos) FROM pedidos p JOIN clientes c ON c.id_cliente = p.id_cliente WHERE p.status <> 'cancelado' GROUP BY c.uf;`.
O valor é bem menor: o problema começa no `JOIN` com os itens.

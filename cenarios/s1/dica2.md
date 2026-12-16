**Dica 2: o que está errado.** O `JOIN` (ou `INNER JOIN`) só devolve as linhas que acham par nas
duas tabelas: cliente sem pedido não acha par e some. O `LEFT JOIN` guarda todas as linhas da tabela da
esquerda (`clientes`), com `NULL` nas colunas de `pedidos` quando não há par. Cuidado com a contagem:
com o `LEFT JOIN`, `count(*)` conta 1 para quem não comprou (a linha existe); `count(p.id_pedido)`
conta 0, porque não conta `NULL`.

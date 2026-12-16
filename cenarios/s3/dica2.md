**Dica 2: o que está errado.** Depois do `JOIN` com `itens_pedido`, um pedido com 3 produtos vira 3
linhas, e o `valor_produtos` dele entra 3 vezes na soma. Os itens estão certos; o faturamento, não.
Some os itens de cada pedido antes, numa consulta à parte (uma linha por pedido), e só depois junte com
`pedidos`. O `WITH` dá um nome a essa consulta, para usar como se fosse uma tabela.

**Dica 2: o que está errado.** `avg()` ignora os `NULL`: soma os fretes pagos e divide só pelos
pedidos que pagaram frete. Os pedidos com frete grátis somem da conta, e a média sobe. Troque o `NULL`
por zero antes da média: `coalesce(frete, 0)` devolve o frete, ou 0 quando ele é `NULL`.

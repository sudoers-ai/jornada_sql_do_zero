# O frete médio está alto demais

**De:** Carla, da Logística

> Vou negociar com a transportadora e preciso do frete médio por pedido em cada
> estado. A consulta em `chamados/p2.sql` dá entre R$ 16 e R$ 22, mas mais da metade
> dos pedidos saiu com frete grátis. Para mim, frete grátis entra na média como R$ 0,00.

**Está resolvido quando:** a consulta devolve, para cada `uf`, o `frete_medio` de todos os pedidos, com o frete grátis contando como zero, arredondado em 2 casas.

## Como resolver

**1.** No terminal da disciplina, rode a consulta do chamado e veja o resultado:

```bash
make rodar c=p2
```

**2.** Corrija a média em `chamados/p2.sql` (no seu editor; no terminal, `nano chamados/p2.sql`) e rode de novo.

**3.** Confira: `make conferir c=p2` (na Jornada, o botão **Conferir**).

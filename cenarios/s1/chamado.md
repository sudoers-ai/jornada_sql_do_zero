# Os clientes que nunca compraram sumiram

**De:** Clara, do CRM

> Quero mandar um cupom de primeira compra para quem se cadastrou e nunca comprou. A
> consulta de pedidos por cliente, em `chamados/s1.sql`, não mostra ninguém com zero
> pedidos. Preciso da lista completa: todos os clientes, com quantos pedidos cada um
> fez, inclusive quem fez zero.

**Está resolvido quando:** a consulta devolve os 40 clientes, com o `nome` e o número de `pedidos` de cada um (0 para quem nunca comprou).

## Como resolver

**1.** No terminal da disciplina, rode a consulta do chamado e veja o resultado:

```bash
make rodar c=s1
```

**2.** Corrija a junção e a contagem em `chamados/s1.sql` (no seu editor; no terminal, `nano chamados/s1.sql`) e rode de novo.

**3.** Confira: `make conferir c=s1` (na Jornada, o botão **Conferir**).

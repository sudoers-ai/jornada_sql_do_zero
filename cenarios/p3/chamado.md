# As vendas de novembro perderam um dia

**De:** Rafaela, da Controladoria

> O fechamento de novembro diz 38 pedidos, mas o sistema da loja mostra mais. A
> consulta do fechamento está em `chamados/p3.sql`. Desconfio do último dia do mês:
> teve pedido no dia 30 e ele não aparece em lugar nenhum.

**Está resolvido quando:** a consulta devolve o número de `pedidos` e o `faturamento` (a soma de `valor_produtos`) de novembro inteiro, do dia 1º ao dia 30, sem os cancelados.

## Como resolver

**1.** No terminal da disciplina, rode a consulta do chamado e veja o resultado:

```bash
make rodar c=p3
```

**2.** Corrija o filtro de data em `chamados/p3.sql` (no seu editor; no terminal, `nano chamados/p3.sql`) e rode de novo.

**3.** Confira: `make conferir c=p3` (na Jornada, o botão **Conferir**).

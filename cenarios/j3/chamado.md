# Os produtos mais caros estão errados

**De:** Paulo, da Logística

> O fornecedor novo mandou o catálogo, e eu carreguei na tabela
> `chamados.catalogo_fornecedor`. Quero os 5 produtos mais caros, para Compras negociar
> desconto primeiro. A consulta em `chamados/j3.sql` diz que o mais caro custa R$ 99,90, mas tem
> cadeira de mais de mil reais nessa lista. Não mude a tabela: o catálogo vem assim do
> fornecedor todo mês.

**Está resolvido quando:** a consulta devolve o `produto` e o `preco` dos 5 itens mais caros do catálogo, do mais caro para o mais barato.

## Como resolver

**1.** No terminal da disciplina, rode a consulta do chamado e veja o resultado:

```bash
make rodar c=j3
```

**2.** Corrija a ordenação em `chamados/j3.sql` (no seu editor; no terminal, `nano chamados/j3.sql`) e rode de novo.

**3.** Confira: `make conferir c=j3` (na Jornada, o botão **Conferir**).

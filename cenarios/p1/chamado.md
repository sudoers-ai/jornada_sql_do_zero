# O painel diz que temos menos clientes

**De:** Eduardo, da Diretoria Comercial

> O painel de clientes por estado soma 36 clientes, mas o cadastro tem 40. A consulta
> do painel está em `chamados/p1.sql`: ela veio pronta do relatório da newsletter, e
> alguém só trocou o nome da coluna.

**Está resolvido quando:** a consulta devolve, para cada `uf`, o número de `clientes` cadastrados, e a soma dá 40.

## Como resolver

**1.** No terminal da disciplina, rode a consulta do chamado e veja o resultado:

```bash
make rodar c=p1
```

**2.** Corrija a contagem em `chamados/p1.sql` (no seu editor; no terminal, `nano chamados/p1.sql`) e rode de novo.

**3.** Confira: `make conferir c=p1` (na Jornada, o botão **Conferir**).

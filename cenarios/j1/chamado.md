# A busca por cidade não acha ninguém

**De:** Marina, do Marketing

> Vamos fazer um encontro da Liga em Belo Horizonte, e quero convidar quem assina a
> nossa newsletter por lá. A lista está na tabela `chamados.inscritos`. A consulta que
> copiei do CRM antigo, em `chamados/j1.sql`, não acha ninguém, e eu sei que tem gente
> de BH: no formulário, cada um digita a cidade do seu jeito. Não mude a tabela: o
> formulário continua aceitando qualquer jeito.

**Está resolvido quando:** a consulta devolve o `nome` e o `email` de todos os inscritos de Belo Horizonte, seja qual for o jeito em que a cidade foi digitada.

## Como resolver

**1.** No terminal da disciplina, rode a consulta do chamado e veja o resultado:

```bash
make rodar c=j1
```

**2.** Corrija o filtro em `chamados/j1.sql` (no seu editor; no terminal, `nano chamados/j1.sql`) e rode de novo.

**3.** Confira: `make conferir c=j1` (na Jornada, o botão **Conferir**).

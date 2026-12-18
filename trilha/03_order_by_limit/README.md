# 3 · ORDER BY e LIMIT: ordenar e pegar os primeiros

> ⬅️ [Etapa 2](../02_select_where/README.md) · [README principal](../../README.md) · Etapa 3 de 5

## Por que esta etapa

O banco não promete ordem nenhuma: se você não pede, as linhas vêm na ordem que for mais fácil para
ele. Para ver do mais caro para o mais barato, ou os pedidos mais recentes primeiro, você pede com
`ORDER BY`. E para ficar só com os primeiros da lista, `LIMIT`.

> 📺 **Para assistir antes** (opcional). Na playlist **[Curso de SQL Básico](https://www.youtube.com/watch?v=aQd5_vcn18U&list=PLD3-a_5KsN3nuXukrq8kCYtxnZR4FD2nJ)** (PostgreSQL), as aulas que ensinam o SQL desta etapa:
>
> - [SQL Básico 09 - ORDER BY](https://www.youtube.com/watch?v=Fc2p-uj7W4c&list=PLD3-a_5KsN3nuXukrq8kCYtxnZR4FD2nJ) (3 min)

## Passo a passo

Os exemplos rodam no psql: abra com `make psql` e, no fim, saia com `\q`.

**1. Ordene.** Os produtos, do mais barato ao mais caro:

```sql
SELECT nome, preco FROM produtos ORDER BY preco;
```

Sem dizer nada, a ordem é crescente: do menor para o maior.

**2. Inverta com DESC.** Os pedidos, do mais recente ao mais antigo:

```sql
SELECT id_pedido, data_pedido FROM pedidos ORDER BY data_pedido DESC;
```

`DESC` quer dizer decrescente: do maior para o menor. Nas datas, do mais novo para o mais velho.

**3. Pegue só os primeiros com LIMIT.** Os 3 pedidos mais recentes:

```sql
SELECT id_pedido, data_pedido FROM pedidos ORDER BY data_pedido DESC LIMIT 3;
```

Saída esperada: 3 linhas. Sem o `ORDER BY`, o `LIMIT 3` pegaria 3 pedidos quaisquer.

**4. Tudo junto.** As partes de uma consulta têm ordem certa: `SELECT` ... `FROM` ... `WHERE` ...
`ORDER BY` ... `LIMIT`. Os 2 livros mais baratos:

```sql
SELECT nome, preco FROM produtos WHERE categoria = 'Livros' ORDER BY preco LIMIT 2;
```

Saída esperada: Git e GitHub na prática (54.90) e SQL para iniciantes (64.90).

> **Se deu errado:** "syntax error at or near" quer dizer que alguma parte está fora do lugar: o
> `WHERE` vem antes do `ORDER BY`, e o `LIMIT` vem por último.

**5. Agora é com você.** Em `meu/e3.sql`, escreva a consulta que mostra **o nome e o preço dos 5
produtos mais caros, do mais caro para o mais barato**. As colunas, nessa ordem: `nome` e `preco`.

```bash
nano meu/e3.sql
make rodar e=3
```

> **Se deu errado:** se a conferência disser que as linhas estão certas, mas fora de ordem, falta o
> `DESC` (ou ele está na coluna errada).

## Antes de seguir

```bash
make conferir e=3
```

---

# ➡️ Continue em [trilha/04_count_sum_group_by/README.md](../04_count_sum_group_by/README.md)

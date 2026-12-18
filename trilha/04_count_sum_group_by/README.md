# 4 · COUNT, SUM e GROUP BY: contar e somar por grupo

> ⬅️ [Etapa 3](../03_order_by_limit/README.md) · [README principal](../../README.md) · Etapa 4 de 5

## Por que esta etapa

Muita pergunta do dia a dia não é "quais", é "quantos" e "quanto": quantos clientes temos, quanto
vendemos. As funções de agregação resumem muitas linhas numa só: `count` conta, `sum` soma, `avg` tira
a média. E com `GROUP BY` sai uma linha por grupo: quanto em cada estado, em cada status.

> 📺 **Para assistir antes** (opcional). Na playlist **[Curso de SQL Básico](https://www.youtube.com/watch?v=aQd5_vcn18U&list=PLD3-a_5KsN3nuXukrq8kCYtxnZR4FD2nJ)** (PostgreSQL), as aulas que ensinam o SQL desta etapa:
>
> - [SQL Básico 21 - Usando GROUP BY e HAVING](https://www.youtube.com/watch?v=OqJ2-qvVWQk&list=PLD3-a_5KsN3nuXukrq8kCYtxnZR4FD2nJ) (6 min)

## Passo a passo

Os exemplos rodam no psql: abra com `make psql` e, no fim, saia com `\q`.

**1. Conte as linhas:**

```sql
SELECT count(*) FROM clientes;
```

Saída esperada: 40. O `count(*)` conta as linhas da tabela.

**2. Dê nome à coluna com AS.** Sem nome, a coluna sai como `count`. Com `AS`, você escolhe:

```sql
SELECT count(*) AS clientes FROM clientes;
```

A conferência das etapas olha o nome das colunas: quando o pedido dá um nome, use `AS`.

**3. Some, tire a média, ache o maior.** Sobre o valor dos produtos de cada pedido:

```sql
SELECT sum(valor_produtos) AS total, round(avg(valor_produtos), 2) AS media, max(valor_produtos) AS maior FROM pedidos;
```

O `round(..., 2)` arredonda a média em 2 casas. Também existe `min`, o menor.

**4. Conte depois de filtrar.** O `WHERE` escolhe as linhas antes da conta. Quantos pedidos foram cancelados:

```sql
SELECT count(*) AS cancelados FROM pedidos WHERE status = 'cancelado';
```

Saída esperada: 16.

**5. Uma linha por grupo com GROUP BY.** Quantos clientes em cada estado:

```sql
SELECT uf, count(*) AS clientes FROM clientes GROUP BY uf;
```

Saída esperada: 3 linhas, uma para cada estado. A regra: toda coluna do `SELECT` que não está dentro
de `count`, `sum`, `avg`... precisa estar no `GROUP BY`. É ela que diz como separar os grupos.

> **Se deu errado:** "must appear in the GROUP BY clause" quer dizer que uma coluna do `SELECT` não está
> no `GROUP BY` nem dentro de uma função como `count`.

**6. Agora é com você.** Em `meu/e4.sql`, escreva a consulta que mostra, **para cada status de pedido,
quantos pedidos tem e a soma do `valor_produtos` deles**. As colunas, nessa ordem: `status`, `pedidos`
(a contagem) e `faturamento` (a soma).

```bash
nano meu/e4.sql
make rodar e=4
```

## Antes de seguir

```bash
make conferir e=4
```

---

# ➡️ Continue em [trilha/05_join/README.md](../05_join/README.md)

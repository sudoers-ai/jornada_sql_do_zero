# 5 · JOIN: juntar tabelas

> ⬅️ [Etapa 4](../04_count_sum_group_by/README.md) · [README principal](../../README.md) · Etapa 5 de 5

## Por que esta etapa

O banco guarda cada coisa numa tabela só. O pedido sabe o `id_cliente`, mas não o nome do cliente; o
item sabe o `id_produto`, mas não a categoria. Repetir o nome do cliente em cada pedido daria trabalho
e erro: se ele muda, é preciso mudar em todo lugar. Para ver tudo junto, você junta as tabelas na
hora da consulta, com `JOIN`.

> 📺 **Para assistir antes** (opcional). Na playlist **[Curso de SQL Básico](https://www.youtube.com/watch?v=aQd5_vcn18U&list=PLD3-a_5KsN3nuXukrq8kCYtxnZR4FD2nJ)** (PostgreSQL), as aulas que ensinam o SQL desta etapa:
>
> - [SQL Básico 19 - Fazendo Join's](https://www.youtube.com/watch?v=HuS5hTzjzTI&list=PLD3-a_5KsN3nuXukrq8kCYtxnZR4FD2nJ) (10 min)

## Passo a passo

Os exemplos rodam no psql: abra com `make psql` e, no fim, saia com `\q`. As consultas de várias linhas
podem ser coladas de uma vez: o psql só roda quando chega no `;`.

**1. Veja o problema.** O pedido mostra o código do cliente, e não o nome:

```sql
SELECT id_pedido, id_cliente, data_pedido FROM pedidos LIMIT 5;
```

**2. Junte pedidos e clientes:**

```sql
SELECT p.id_pedido, c.nome, p.data_pedido
FROM pedidos p
JOIN clientes c ON c.id_cliente = p.id_cliente
LIMIT 5;
```

O `pedidos p` dá um apelido à tabela (`p`), e `clientes c` também (`c`). O `ON` diz como as linhas se
casam: o `id_cliente` do pedido é o `id_cliente` do cliente. Com os apelidos, `p.id_pedido` e `c.nome`
deixam claro de que tabela vem cada coluna.

**3. Junte e filtre.** Os pedidos cancelados, com o nome e a cidade de quem comprou:

```sql
SELECT p.id_pedido, c.nome, c.cidade
FROM pedidos p
JOIN clientes c ON c.id_cliente = p.id_cliente
WHERE p.status = 'cancelado';
```

Saída esperada: 16 linhas.

**4. Junte e agrupe.** Quantos pedidos vieram de cada estado (o estado está no cliente):

```sql
SELECT c.uf, count(*) AS pedidos
FROM pedidos p
JOIN clientes c ON c.id_cliente = p.id_cliente
GROUP BY c.uf;
```

**5. Os itens com o nome do produto.** O que foi comprado no pedido 1:

```sql
SELECT i.id_pedido, pr.nome, i.quantidade, i.preco_unitario
FROM itens_pedido i
JOIN produtos pr ON pr.id_produto = i.id_produto
WHERE i.id_pedido = 1;
```

> **Se deu errado:** "column reference ... is ambiguous" quer dizer que a coluna existe nas duas
> tabelas, e o banco não sabe de qual você fala: escreva com o apelido, como `i.id_produto`.

**6. Agora é com você.** Em `meu/e5.sql`, escreva a consulta que mostra **quantas unidades de cada
categoria de produto foram vendidas**: junte `itens_pedido` com `produtos` e some a `quantidade` dos
itens por categoria. As colunas, nessa ordem: `categoria` e `unidades` (a soma).

```bash
nano meu/e5.sql
make rodar e=5
```

> **Se deu errado:** contar (`count`) não é o mesmo que somar (`sum`): um item com quantidade 3 é uma
> linha, mas são 3 unidades.

## Antes de seguir

```bash
make conferir e=5
make status
```

O `make status` deve terminar com **🏁 Trilha concluída**.

---

# ➡️ Agora, os chamados: volte ao [README principal](../../README.md#-chamados-do-dia-a-dia) e abra o `j1`

Depois dos chamados, a próxima disciplina é a [SQL](https://github.com/sudoers-ai/jornada_dados_sql.git).

# 2 · SELECT e WHERE: escolher colunas e filtrar linhas

> ⬅️ [Etapa 1](../01_primeira_consulta/README.md) · [README principal](../../README.md) · Etapa 2 de 5

## Por que esta etapa

Uma tabela de verdade tem milhares de linhas e dezenas de colunas, e quase nunca você quer tudo. Você
quer **algumas colunas** (as que vão depois do `SELECT`) de **algumas linhas** (as que passam no `WHERE`).

> 📺 **Para assistir antes** (opcional). Na playlist **[Curso de SQL Básico](https://www.youtube.com/watch?v=aQd5_vcn18U&list=PLD3-a_5KsN3nuXukrq8kCYtxnZR4FD2nJ)** (PostgreSQL), as aulas que ensinam o SQL desta etapa:
>
> - [SQL Básico 07 - Usando os Operadores](https://www.youtube.com/watch?v=L2yPSbdaODw&list=PLD3-a_5KsN3nuXukrq8kCYtxnZR4FD2nJ) (8 min)
> - [SQL Básico 08 - Usando WHERE e o ORDER BY](https://www.youtube.com/watch?v=ZNzAN_MbaNw&list=PLD3-a_5KsN3nuXukrq8kCYtxnZR4FD2nJ) (15 min)

## Passo a passo

Os exemplos rodam no psql: abra com `make psql` e, no fim, saia com `\q`.

**1. Escolha as colunas.** No lugar do `*`, os nomes das colunas, separados por vírgula, na ordem em
que você quer ver:

```sql
SELECT nome, cidade, uf FROM clientes;
```

Saída esperada: os 40 clientes, só com essas 3 colunas.

**2. Filtre as linhas com WHERE.** Só os clientes de Minas Gerais:

```sql
SELECT nome, cidade FROM clientes WHERE uf = 'MG';
```

Saída esperada: 12 linhas. Texto vai entre **aspas simples** (`'MG'`) e escrito igual ao que está na
tabela: maiúsculas e acentos contam.

> **Se deu errado:** "column "mg" does not exist" quer dizer que faltaram as aspas, ou que foram aspas
> duplas. Para o PostgreSQL, aspas duplas são nome de coluna; texto é com aspas simples.

**3. Compare números.** Os produtos que custam menos de 60 reais:

```sql
SELECT nome, preco FROM produtos WHERE preco < 60;
```

Saída esperada: 5 produtos. Número vai sem aspas e com ponto no lugar da vírgula (`59.90`). As
comparações: `=` igual, `<>` diferente, `<` menor, `<=` menor ou igual, `>` maior, `>=` maior ou igual.

**4. Junte condições com AND e OR.** Com `AND`, as duas condições têm que valer; com `OR`, basta uma.
Os clientes de São Paulo que não moram na capital:

```sql
SELECT nome, cidade FROM clientes WHERE uf = 'SP' AND cidade <> 'São Paulo';
```

**5. Veja como os valores estão escritos.** Antes de filtrar por um texto, olhe como ele aparece na tabela:

```sql
SELECT nome, categoria FROM produtos;
```

As categorias são Periféricos, Acessórios, Livros e Vestuário, com acento.

**6. Agora é com você.** Em `meu/e2.sql`, escreva a consulta que mostra **o nome e o preço dos produtos
da categoria Periféricos que custam menos de 500 reais**. As colunas, nessa ordem: `nome` e `preco`.

```bash
nano meu/e2.sql
make rodar e=2
```

> **Se deu errado:** se a conferência disser que há linhas a mais, o filtro está deixando passar o que
> não devia: confira as duas condições, e se elas estão ligadas por `AND`.

## Antes de seguir

```bash
make conferir e=2
```

---

# ➡️ Continue em [trilha/03_order_by_limit/README.md](../03_order_by_limit/README.md)

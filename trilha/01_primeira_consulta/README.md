# 1 · O banco no ar e a primeira consulta

> ⬅️ [README principal](../../README.md) · Etapa 1 de 5

## Por que esta etapa

Um banco de dados guarda informação em **tabelas**, parecidas com planilhas: cada **linha** é um
registro (um cliente, um pedido) e cada **coluna** é uma informação dele (o nome, a cidade). **SQL**
é a língua para fazer perguntas ao banco: você escreve o que quer ver, e ele devolve uma tabela com
a resposta.

Nesta etapa você sobe o banco da loja da Liga, entra nele e faz a primeira pergunta.

> 📺 **Para assistir antes** (opcional). Na playlist **[Curso de SQL Básico](https://www.youtube.com/watch?v=aQd5_vcn18U&list=PLD3-a_5KsN3nuXukrq8kCYtxnZR4FD2nJ)** (PostgreSQL), as aulas que ensinam o SQL desta etapa:
>
> - [SQL Básico 04 - Leitura Otimizada com SELECT](https://www.youtube.com/watch?v=Y6LnIujlbhc&list=PLD3-a_5KsN3nuXukrq8kCYtxnZR4FD2nJ) (26 min)
> - [SQL Básico 05 - Acessando tabelas com FROM](https://www.youtube.com/watch?v=Kf0NUbhKmjI&list=PLD3-a_5KsN3nuXukrq8kCYtxnZR4FD2nJ) (3 min)

## Passo a passo

**1. Suba o banco:**

```bash
make subir
```

Saída esperada: no fim, **✅ Banco no ar**. Na primeira vez, o Docker baixa a imagem do PostgreSQL 16
(uns 150 MB) e o banco carrega as tabelas da loja: pode levar alguns minutos. Das outras vezes, segundos.

> **Se deu errado:** "O Docker não está respondendo" quer dizer que o Docker está fechado. No Windows
> e no Mac, abra o Docker Desktop; no Linux, `sudo service docker start`. Depois, `make subir` de novo.

**2. Entre no banco.** O **psql** é o programa que conversa com o PostgreSQL: você digita, ele responde.

```bash
make psql
```

O começo da linha muda para `liga=#`: você está dentro do banco `liga`. Liste as tabelas:

```sql
\dt
```

Saída esperada: 4 tabelas, `clientes`, `itens_pedido`, `pedidos` e `produtos`. O que começa com `\` é
comando do psql, e não do SQL: não leva `;` no fim.

**3. A primeira consulta.** Ainda no psql, peça todos os clientes:

```sql
SELECT * FROM clientes;
```

Leia assim: **mostre** (`SELECT`) **todas as colunas** (`*`) **da tabela clientes** (`FROM clientes`). O
`;` no fim avisa que a consulta acabou. Saída esperada: 40 linhas, com as colunas `id_cliente`, `nome`,
`email`, `telefone`, `cidade`, `uf` e `criado_em`, e no fim `(40 rows)` (40 linhas).

> **Se deu errado:** se o começo da linha virou `liga-#` e nada aconteceu, faltou o `;`: digite `;` e
> aperte Enter. Para desistir de uma consulta pela metade: Ctrl+C.

**4. Saia do psql** com `\q`. Você volta para o terminal de sempre.

**5. Guarde a consulta num arquivo.** No dia a dia, a consulta que importa vai para um arquivo: dá para
rodar de novo, corrigir e mostrar para alguém. Nesta disciplina, as suas ficam na pasta `meu/`, que é
sua: o git do curso não olha para ela. Crie a pasta e o arquivo da etapa 1, com a consulta dos clientes,
e rode:

```bash
mkdir -p meu
echo "SELECT * FROM clientes;" > meu/e1.sql
make rodar e=1
```

O `make rodar e=1` roda o que está em `meu/e1.sql` e mostra o resultado: os mesmos 40 clientes.

**6. Confira:**

```bash
make conferir e=1
```

Saída esperada: ❌, e a última linha diz o que está diferente: a consulta devolve as colunas dos
clientes, e o pedido desta etapa é outro. A conferência sempre termina assim, dizendo o que falta.

**7. Agora é com você.** O pedido da etapa 1: **todas as colunas de todos os produtos**. Troque a
consulta de `meu/e1.sql`, no editor que preferir. No terminal:

```bash
nano meu/e1.sql
```

No nano, apague a linha, escreva a sua consulta, salve com **Ctrl+O** e Enter, e saia com **Ctrl+X**.
Depois, `make rodar e=1`: são 20 produtos.

> **Se deu errado:** "relation ... does not exist" quer dizer que o nome da tabela está errado. As
> tabelas são as do passo 2, escritas do mesmo jeito.

## Antes de seguir

```bash
make conferir e=1
```

Saída esperada: **✅ Etapa 1 conferida**. Na Jornada, o **Conferir** da tela **Meu trabalho** roda este
mesmo comando, e só o clique nesse botão conta para a entrega.

---

# ➡️ Continue em [trilha/02_select_where/README.md](../02_select_where/README.md)

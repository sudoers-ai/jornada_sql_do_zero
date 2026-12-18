# 🧮 Liga Sudoers — SQL do zero

> A primeira disciplina de SQL da Liga Sudoers, para quem nunca escreveu uma consulta. Você
> sobe um banco PostgreSQL de verdade, num container, e faz perguntas aos dados da loja da
> Liga, que entrega em SP, MG e RJ: clientes, produtos e pedidos. Depois dela vem a
> disciplina [SQL](https://github.com/sudoers-ai/jornada_dados_sql.git), que vai mais fundo.

> 🏅 Quem faz o passo a passo inteiro desta disciplina e da **Python do zero** ganha, na
> Jornada, a insígnia **Humildade: começou do zero**.

## 🎯 O que você vai aprender

* O que são **banco de dados**, **tabela**, **linha** e **coluna**, e como o **psql** conversa com o banco.
* `SELECT` e `WHERE`: escolher colunas e filtrar linhas.
* `ORDER BY` e `LIMIT`: ordenar e pegar os primeiros.
* `COUNT`, `SUM` e `GROUP BY`: contar e somar, no total e por grupo.
* `JOIN`: juntar tabelas.
* Nos chamados, as armadilhas do dia a dia: `NULL`, maiúsculas e espaços, data com hora, `LEFT JOIN`, `UPDATE` dentro de uma transação e a soma que duplica.

## ✅ Pré-requisitos

Ainda não fez o **Primeiros passos na Jornada**? Comece por ele: lá você aprende o terminal, o
`make` e o git que esta disciplina usa.

| O quê | Para quê | Como conferir |
|---|---|---|
| Docker, com o `docker compose` | roda o banco, sem instalar o PostgreSQL | `docker compose version` |
| `git` | baixar e atualizar o repositório | `git --version` |
| `make` | rodar os comandos | `make --version` |
| `bash` | o terminal | já vem no Linux, no Mac e no WSL |

O banco usa pouco: uns 100 MB de memória e uns 500 MB de disco (quase tudo é a imagem do
PostgreSQL). E não abre nenhuma porta na sua máquina: não briga com outro banco que você já tenha.

### 🪟 Estou no Windows

Use o **Ubuntu do WSL2** com o **Docker Desktop**, e não o PowerShell. Se ainda não tem o Ubuntu:
abra o PowerShell como administrador, rode `wsl --install`, reinicie e abra o **Ubuntu** pelo menu
Iniciar. Instale o [Docker Desktop](https://www.docker.com/products/docker-desktop/) e, nas
configurações dele, ligue **Resources → WSL integration** para o Ubuntu. Dentro do Ubuntu:
`sudo apt update && sudo apt install -y git make`. Clone o repositório na sua pasta do Ubuntu (`~`),
e não em `/mnt/c`: lá tudo fica lento.

### 🐧 Estou no Linux ou no Mac

Linux: instale o [Docker Engine](https://docs.docker.com/engine/install/) e
`sudo apt install -y git make`. Para usar o Docker sem `sudo`: `sudo usermod -aG docker $USER` e abra o
terminal de novo. Mac: instale o [Docker Desktop](https://www.docker.com/products/docker-desktop/);
`xcode-select --install` instala o git e o make.

## ▶️ Começando em 5 minutos

**1. Baixe o repositório.** Pela Jornada, clique em **Instalar** na disciplina. No terminal:

```bash
git clone https://github.com/sudoers-ai/jornada_sql_do_zero.git
cd jornada_sql_do_zero
```

**2. Veja os comandos:** `make ajuda`. Saída esperada: a lista, começando por `make ajuda`.

> **Se deu errado:** "make: command not found" quer dizer que falta o `make` (veja os pré-requisitos).

**3. Suba o banco:** `make subir`. Saída esperada, no fim: **✅ Banco no ar**.

> **Se deu errado:** "O Docker não está respondendo" quer dizer que o Docker está fechado: abra o
> Docker Desktop (no Linux, `sudo service docker start`) e rode de novo.

**4. Siga a trilha**, uma etapa por vez.

## 🗃️ O banco da loja

O banco se chama `liga` e já vem com 4 tabelas. Os dados são fictícios e fixos: o resultado de
cada consulta é o mesmo na máquina de todo mundo. Eles estão em `banco/liga.sql`.

| Tabela | O que guarda | Colunas |
|---|---|---|
| `clientes` | 40 clientes (5 nunca compraram) | `id_cliente`, `nome`, `email`, `telefone`, `cidade`, `uf`, `criado_em` |
| `produtos` | 20 produtos, em 4 categorias | `id_produto`, `nome`, `categoria`, `preco` |
| `pedidos` | 150 pedidos, de setembro a dezembro de 2026 | `id_pedido`, `id_cliente`, `data_pedido`, `status`, `cupom`, `frete`, `valor_produtos` |
| `itens_pedido` | os produtos de cada pedido | `id_pedido`, `id_produto`, `quantidade`, `preco_unitario` |

## 🗺️ A trilha

| Etapa | O que você faz | Conferir |
|---|---|---|
| [1 · O banco no ar e a primeira consulta](./trilha/01_primeira_consulta/README.md) | sobe o banco, entra no psql e roda o primeiro `SELECT` | `make conferir e=1` |
| [2 · SELECT e WHERE](./trilha/02_select_where/README.md) | escolhe colunas e filtra linhas | `make conferir e=2` |
| [3 · ORDER BY e LIMIT](./trilha/03_order_by_limit/README.md) | ordena e pega os primeiros | `make conferir e=3` |
| [4 · COUNT, SUM e GROUP BY](./trilha/04_count_sum_group_by/README.md) | conta e soma, no total e por grupo | `make conferir e=4` |
| [5 · JOIN](./trilha/05_join/README.md) | junta pedidos, clientes, itens e produtos | `make conferir e=5` |

Em cada etapa, você escreve a sua consulta num arquivo da pasta `meu/` (`meu/e1.sql`, `meu/e2.sql`...),
vê o resultado com `make rodar e=N` e confere com `make conferir e=N`. A conferência roda a consulta e
compara o **resultado** com o esperado: vale qualquer jeito de escrever que chegue nele.

## 🧭 Onde eu parei? Fiz certo?

* `make status`: o banco, as etapas feitas, os chamados e o próximo passo.
* `make conferir e=N`: confere a etapa N. A última linha diz o que falta: linhas a mais, linhas a menos, uma coluna errada.

## 🚨 Chamados do dia a dia

Depois da trilha, os chamados: alguém da Liga pede algo, e a consulta com defeito aparece **na sua
pasta**, em `chamados/`. São 9, em três níveis, do mais fácil ao mais difícil:

| | Chamado | O que você treina |
|---|---|---|
| 🟢 `j1` | A busca por cidade não acha ninguém | maiúsculas e espaços no filtro: `lower` e `trim` |
| 🟢 `j2` | Quem está sem telefone? | `NULL` no filtro: `IS NULL`, e não `= NULL` |
| 🟢 `j3` | Os produtos mais caros estão errados | número guardado como texto ordena errado: `::numeric` |
| 🟡 `p1` | O painel diz que temos menos clientes | `count(*)` e `count(coluna)` com `NULL` |
| 🟡 `p2` | O frete médio está alto demais | `avg` ignora `NULL`: `coalesce` |
| 🟡 `p3` | As vendas de novembro perderam um dia | data com hora: o `BETWEEN` que perde o último dia |
| 🔴 `s1` | Os clientes que nunca compraram sumiram | `LEFT JOIN` e a contagem de quem não tem par |
| 🔴 `s2` | O reajuste ia subir o preço de tudo | `UPDATE` sem `WHERE`, desfeito com `ROLLBACK`, e o `COMMIT` |
| 🔴 `s3` | O faturamento por estado quase triplicou | `JOIN` que repete linhas na soma: `WITH` |

| Comando | O que faz |
|---|---|
| `make cenarios` | lista os chamados: abertos, resolvidos e as dicas vistas |
| `make cenario c=j1` | abre o chamado `j1`: cria o problema e mostra o pedido |
| `make rodar c=j1` | roda a consulta do chamado, `chamados/j1.sql` |
| `make dica c=j1` | a próxima dica (são 3: onde olhar, o que está errado, como resolver) |
| `make conferir c=j1` | resolveu? |
| `make cenario c=0` | desfaz os chamados abertos (os seus arquivos ficam) |

Cada chamado trabalha num arquivo seu, `chamados/<c>.sql`, e, quando precisa, numa tabela do
esquema `chamados`, criada para ele. As tabelas do curso não mudam.

> Quem é da Liga Sudoers (Os escolhidos) abre os chamados pela **Jornada**, na tela
> **Meu trabalho**. Lá o chamado tem relógio, cada dica mostra o preço antes de abrir e
> cada chamado resolvido vale 🪙 moedas da Liga.

> 👥 **Ainda não é da Liga?** Entre no grupo da Liga no WhatsApp e fale com o Cogno:
> [chat do Cogno](https://chat.whatsapp.com/H4YLXAEe17L5ZasNJ1jmXf). As aulas são de graça, no
> canal da Sudoers, e é pelo Cogno que você pega os chamados e recebe a sua nota.

Para quem mantém o repositório: [como os chamados são feitos](./cenarios/README.md).

## 🧰 Comandos do dia a dia

| Comando | O que faz |
|---|---|
| `make ajuda` | lista todos os comandos |
| `make subir` | sobe o banco e espera ele ficar pronto |
| `make psql` | abre o psql, para explorar (saia com `\q`) |
| `make rodar e=N` | roda a sua consulta da etapa N, em `meu/eN.sql` |
| `make status` | onde eu parei? |
| `make conferir e=N` | fiz certo? |
| `make parar` | para o banco; os dados ficam guardados |
| `make limpar` | **apaga** o seu trabalho e o banco, para recomeçar do zero |

---

# ➡️ Comece em [trilha/01_primeira_consulta/README.md](./trilha/01_primeira_consulta/README.md)

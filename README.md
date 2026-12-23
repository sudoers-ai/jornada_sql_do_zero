# 🧮 Liga Sudoers — SQL do zero

> 🗺️ **Na Jornada, este curso é «A contagem que levava a manhã inteira».** A primeira de SQL, para quem nunca escreveu uma consulta: SELECT, WHERE, ORDER BY, GROUP BY e JOIN no PostgreSQL, em 5 etapas e 9 chamados do dia a dia da Liga.
> Veja onde ele fica no [Mapa da Jornada](https://sudoers-ai.github.io/#/mapa/jornada_sql_do_zero) e [como a Jornada funciona](https://sudoers-ai.github.io/#/como).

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
`sudo apt update && sudo apt install -y git make`. Clone o repositório na pasta `~/jornada` do Ubuntu,
e não em `/mnt/c`: lá tudo fica lento.

### 🐧 Estou no Linux ou no Mac

Linux: instale o [Docker Engine](https://docs.docker.com/engine/install/) e
`sudo apt install -y git make`. Para usar o Docker sem `sudo`: `sudo usermod -aG docker $USER` e abra o
terminal de novo. Mac: instale o [Docker Desktop](https://www.docker.com/products/docker-desktop/);
`xcode-select --install` instala o git e o make.

## ▶️ Começando em 5 minutos

**1. Baixe o repositório.** Na sua Jornada, clique em **Instalar** em **SQL do zero** e depois em
**Abrir**. Prefere o terminal, em vez do clique? Abra outra janela (no Windows, o **Ubuntu**, pelo
menu Iniciar, e não o PowerShell) e digite, uma linha de cada vez:

```bash
mkdir -p ~/jornada
cd ~/jornada
git clone https://github.com/sudoers-ai/jornada_sql_do_zero.git
cd jornada_sql_do_zero
```

É a mesma pasta do botão **Instalar**, então a Jornada reconhece a cópia. Se ela já estiver aberta, recarregue a página.

Já baixou em outra pasta e ainda não clicou em **Instalar**? No terminal, crie a pasta com `mkdir -p ~/jornada`, mova o curso com `mv ~/jornada_sql_do_zero ~/jornada/` (se você baixou em outro lugar, troque `~/jornada_sql_do_zero` por ele) e recarregue a página. Se já clicou, peça ajuda na Recepção da Liga antes de mover.

**2. Veja os comandos:** digite `make ajuda` no terminal da disciplina, dentro da Jornada, ou na
janela do passo 1 (no Windows, o **Ubuntu**). Saída esperada: a lista, começando por `make ajuda`.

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

Para a entrega contar, clique em **Conferir** no app da Jornada. O `make conferir` no terminal serve para você ver o que falta. No fim, em **Meu trabalho**, clique em **Entregar**, depois em **Copiar a chave**, e cole a chave no grupo da Liga, e não no privado do Oráculo. O Cogno pode fazer uma pergunta: segure a mensagem dele, toque em **Responder** e mande só a letra. Depois ele devolve o crédito (começa com `CREDITO-`): copie a mensagem inteira e cole no campo **Código do Cogno**, em **Meu trabalho**.

## 📺 Aulas em vídeo

As aulas desta disciplina são a playlist **[Curso de SQL Básico](https://www.youtube.com/watch?v=aQd5_vcn18U&list=PLD3-a_5KsN3nuXukrq8kCYtxnZR4FD2nJ)** do canal TalkSudoers, no PostgreSQL, o mesmo banco da trilha. Veja na ordem da playlist: comece pela abertura e pela de preparar o ambiente, e depois acompanhe a trilha. Cada aula abaixo diz a que etapa ela ajuda; as que vão além da trilha ficam em **Para ir além**.

- [Do SQL ao Machine Learning: sua Jornada em Dados começa aqui](https://www.youtube.com/watch?v=aQd5_vcn18U&list=PLD3-a_5KsN3nuXukrq8kCYtxnZR4FD2nJ) (2 min) — a abertura da Jornada em Dados: por onde você vai passar (antes da etapa 1)
- [SQL Básico - Preparando o Ambiente do curso](https://www.youtube.com/watch?v=CUXjOlbPkvY&list=PLD3-a_5KsN3nuXukrq8kCYtxnZR4FD2nJ) (2 min) — prepara o ambiente para começar, como o `make subir` (antes da etapa 1)
- [SQL Básico 04 - Leitura Otimizada com SELECT](https://www.youtube.com/watch?v=Y6LnIujlbhc&list=PLD3-a_5KsN3nuXukrq8kCYtxnZR4FD2nJ) (26 min) — o `SELECT`, que escolhe colunas e linhas: a primeira consulta da etapa 1
- [SQL Básico 05 - Acessando tabelas com FROM](https://www.youtube.com/watch?v=Kf0NUbhKmjI&list=PLD3-a_5KsN3nuXukrq8kCYtxnZR4FD2nJ) (3 min) — o `FROM`, de onde os dados vêm: a primeira consulta da etapa 1
- [SQL Básico 07 - Usando os Operadores](https://www.youtube.com/watch?v=L2yPSbdaODw&list=PLD3-a_5KsN3nuXukrq8kCYtxnZR4FD2nJ) (8 min) — `=`, `>`, `<`, `AND`, `OR`, `LIKE`: os operadores do filtro da etapa 2
- [SQL Básico 08 - Usando WHERE e o ORDER BY](https://www.youtube.com/watch?v=ZNzAN_MbaNw&list=PLD3-a_5KsN3nuXukrq8kCYtxnZR4FD2nJ) (15 min) — o `WHERE` que filtra linhas na etapa 2, e já adianta o `ORDER BY` da etapa 3
- [SQL Básico 09 - ORDER BY](https://www.youtube.com/watch?v=Fc2p-uj7W4c&list=PLD3-a_5KsN3nuXukrq8kCYtxnZR4FD2nJ) (3 min) — ordenar o resultado, como na etapa 3
- [SQL Básico 19 - Fazendo Join's](https://www.youtube.com/watch?v=HuS5hTzjzTI&list=PLD3-a_5KsN3nuXukrq8kCYtxnZR4FD2nJ) (10 min) — juntar tabelas, o assunto da etapa 5
- [SQL Básico 21 - Usando GROUP BY e HAVING](https://www.youtube.com/watch?v=OqJ2-qvVWQk&list=PLD3-a_5KsN3nuXukrq8kCYtxnZR4FD2nJ) (6 min) — contar e somar por grupo, o coração da etapa 4

### Para ir além

Estas aulas continuam a playlist além da trilha; valem quando você quiser seguir no SQL:

- [SQL Básico 06 - Teoria de Conjuntos](https://www.youtube.com/watch?v=YEskDoibdBQ&list=PLD3-a_5KsN3nuXukrq8kCYtxnZR4FD2nJ) (4 min) — por que uma consulta devolve um conjunto de linhas
- [SQL Básico 10 - Inserção de Dados](https://www.youtube.com/watch?v=Hj2rkoiW8WY&list=PLD3-a_5KsN3nuXukrq8kCYtxnZR4FD2nJ) (6 min) — `INSERT`: colocar linhas novas
- [SQL Básico 11 - Atualização de Dados](https://www.youtube.com/watch?v=u8C4WDZ1y5s&list=PLD3-a_5KsN3nuXukrq8kCYtxnZR4FD2nJ) (7 min) — `UPDATE`: mudar linhas que já existem
- [SQL Básico 12 - Remoção de Dados](https://www.youtube.com/watch?v=qQ4PyIbYOnk&list=PLD3-a_5KsN3nuXukrq8kCYtxnZR4FD2nJ) (3 min) — `DELETE`: apagar linhas
- [SQL Básico 13 - Movimentação Avançada de Dados](https://www.youtube.com/watch?v=29w-Y5MdEdM&list=PLD3-a_5KsN3nuXukrq8kCYtxnZR4FD2nJ) (5 min) — mover dados entre tabelas
- [SQL Básico 14 - Usando COPY](https://www.youtube.com/watch?v=IjQGM_DVEyE&list=PLD3-a_5KsN3nuXukrq8kCYtxnZR4FD2nJ) (9 min) — carregar muitos dados de um arquivo de uma vez
- [SQL Básico 15 - Fazendo DDL's](https://www.youtube.com/watch?v=BRz-hU7FLr0&list=PLD3-a_5KsN3nuXukrq8kCYtxnZR4FD2nJ) (14 min) — `CREATE`, `ALTER` e `DROP`: criar e mudar tabelas
- [SQL Básico 16 - Criando Visões e Esquemas](https://www.youtube.com/watch?v=bCsTWI1luyc&list=PLD3-a_5KsN3nuXukrq8kCYtxnZR4FD2nJ) (8 min) — `VIEW` e `SCHEMA` para organizar o banco
- [SQL Básico 17 - Usando SEQUENCES](https://www.youtube.com/watch?v=5Eu1-3-GqdM&list=PLD3-a_5KsN3nuXukrq8kCYtxnZR4FD2nJ) (6 min) — o contador por trás das chaves que crescem sozinhas
- [SQL Básico 18 - Usando sub consultas](https://www.youtube.com/watch?v=Y7SjN4LljfI&list=PLD3-a_5KsN3nuXukrq8kCYtxnZR4FD2nJ) (6 min) — uma consulta dentro de outra
- [SQL Básico 20 - Usando funções](https://www.youtube.com/watch?v=QPctU8Cu-M8&list=PLD3-a_5KsN3nuXukrq8kCYtxnZR4FD2nJ) (10 min) — funções para transformar e calcular valores
- [SQL Básico 22 - Window Function](https://www.youtube.com/watch?v=Crspo97jZno&list=PLD3-a_5KsN3nuXukrq8kCYtxnZR4FD2nJ) (10 min) — cálculos que olham as linhas vizinhas, sem agrupar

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
> **Meu trabalho**. Lá o chamado tem relógio, cada dica mostra o custo antes de abrir e
> cada chamado resolvido vale tokens de conhecimento da Liga.

> 👥 **Ainda não é da Liga?** Entre no grupo da Liga no WhatsApp e fale com o Cogno:
> [chat do Cogno](https://chat.whatsapp.com/H4YLXAEe17L5ZasNJ1jmXf). É pelo Cogno que você entra na
> Liga e acompanha a sua jornada.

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

<!-- videos:inicio apoio -->
## 🎬 Cortes de apoio

Cortes rápidos sobre a história do SQL, o modelo relacional e os tipos de dados.

**A história do SQL**

- [Evolução da Linguagem SQL  História, Adeptos e Novos Comandos](https://www.youtube.com/shorts/QeGKUF3UvHM)
- [A Evolução da Linguagem SQL  Do ANSI à ISO em 1986 e 1987](https://www.youtube.com/shorts/nYT1oPAyUbY)

**O modelo relacional**

- [Revolucionando o mundo dos bancos de dados A evolução do modelo relacional](https://www.youtube.com/shorts/fdaLBW1Mcv8)
- [A Revolução dos Dados  O Modelo Relacional de Edgar Francod](https://www.youtube.com/shorts/5RAxQiVBPfY)
- [A evolução dos bancos de dados relacionais do Ingress ao SQL Server](https://www.youtube.com/shorts/pVMM3L5VVHU)

**Tipos de dados na prática**

- [Engenheiro de Dados  Tudo sobre Tipagem de Dados](https://www.youtube.com/shorts/pyyE-6BX-rw)
- [Desvendando os Tipos de Dados  Guia Completo para Iniciantes](https://www.youtube.com/shorts/fAVSGd-krfk)
- [Transformação de Dados  Como Converter Small Int em Int e Vice Versa](https://www.youtube.com/shorts/VahaSybxQcs)
- [Os melhores tipos de dados para armazenar textos e documentos no seu projeto](https://www.youtube.com/shorts/W7It7PTzA2o)
<!-- videos:fim apoio -->

# 🚨 Os chamados do dia a dia: como são feitos

> ⬅️ [README principal](../README.md)

Para quem mantém o repositório. O motor é `scripts/cenario.sh` (bash puro, o mesmo do Primeiros passos).
Cada chamado é uma pasta com `chamado.md`, `dica1.md` a `dica3.md`, `abrir.sh`, `desfazer.sh`,
`conferir.sh` e `consulta.sql` (a consulta com defeito, que o motor copia para `chamados/<c>.sql` ao
abrir). Quem confere pelo resultado tem também o `esperado.txt`. As funções que os scripts usam estão
em `scripts/comum.sh`: `passou`, `falhou`, `recusa`, `precisa_banco`, `sql`, `sql_arquivo` (os dados de
um chamado, como `j1/inscritos.sql`), `conferir_consulta` e `confere_base`.

Regras:

* As tabelas do curso (`clientes`, `produtos`, `pedidos`, `itens_pedido`) nunca mudam. O chamado que
  precisa de dados próprios cria uma tabela no esquema `chamados`, e o `desfazer.sh` apaga. O
  `confere_base` avisa se alguém mexeu nas do curso.
* O repositório do curso nunca ganha commit do aluno: `meu/`, `chamados/` e `.cenarios/` estão no
  `.gitignore`, e o **Atualizar** da Jornada (um `git pull`) continua funcionando.
* A conferência roda a consulta do aluno **só para ler** (o banco recusa `UPDATE`, `DELETE`, `DROP`) e
  compara o **resultado**, e não o texto: vale qualquer jeito de escrever que chegue nele. O `s2` é a
  exceção: confere o estado da tabela `chamados.precos` e o script.
* A última linha da conferência é a que o aluno vê na Jornada: ela diz exatamente o que falta.

## O esperado

O `esperado.txt` guarda as colunas e um hash de cada linha certa; a consulta-resposta não fica no
repositório, que é público. As respostas ficam fora dele (no MBA, em
`jornada_mba/solucoes/jornada_sql_do_zero/`). Para gerar de novo, com o banco no ar (e, num chamado,
com o chamado aberto, para as tabelas dele existirem):

```bash
bash scripts/esperado.sh PASTA/e3.sql sim > trilha/03_order_by_limit/esperado.txt
bash scripts/esperado.sh PASTA/j1.sql nao > cenarios/j1/esperado.txt
```

`sim`: a ordem das linhas conta (o pedido tem `ORDER BY`); `nao`: só o conjunto. Antes do hash, cada
valor perde os espaços das pontas e os zeros que sobram no fim dos números (`12.50` vira `12.5`).

## Testar

Com o banco no ar (`make subir`):

* `make testar-trilha`: cada etapa reprova sem arquivo, com o arquivo vazio e com consultas erradas;
  `make testar-trilha s=PASTA` confere também que cada `PASTA/eN.sql` (a resposta) passa.
* `make testar-cenarios`: abre, reprova, pede as dicas e desfaz cada chamado;
  `make testar-cenarios s=PASTA` roda também `PASTA/<c>.sh` (a solução) e confere que passa.
* `make testar-dicas`: a dica 3 é a receita, em blocos `bash` que, colados no terminal da disciplina,
  resolvem o chamado (com o `cd` até a pasta do chamado e a volta). O teste segue cada uma ao pé da
  letra, numa cópia do repositório, e confere.

Os testes guardam o trabalho do aluno (`meu/`, `chamados/`, `.cenarios/`) e devolvem no fim. Os chamados
que estavam abertos voltam ao banco do começo.

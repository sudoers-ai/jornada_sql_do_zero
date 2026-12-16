#!/usr/bin/env bash
# Cores e funcoes usadas pelos scripts. Nada aqui muda o seu trabalho nem as tabelas do curso.
V="\033[92m"; A="\033[93m"; R="\033[91m"; C="\033[90m"; N="\033[1m"; F="\033[0m"
CONTAINER=postgres_sql_do_zero
TAB=$(printf '\t')

# ---- o que as conferencias usam: cada ✅ e cada ❌; a primeira falha vira a ultima linha
FALHAS=""
passou() { echo -e "  ${V}✅${F} $*"; }
falhou() { echo -e "  ${R}❌${F} $*"; [ -n "$FALHAS" ] || FALHAS="$*"; }
recusa() { echo; echo -e "${R}❌ $*${F}"; exit 1; }          # falta um pre-requisito
maiuscula() { printf '%s' "$1" | awk '{ print toupper(substr($0, 1, 1)) substr($0, 2) }'; }

# ------------------------------------------------------------------ o banco
# pronto, subindo, parado, ausente ou sem-docker
estado_banco() {
  command -v docker >/dev/null 2>&1 || { echo sem-docker; return; }
  local e
  e=$(docker inspect -f '{{.State.Status}}/{{if .State.Health}}{{.State.Health.Status}}{{end}}' "$CONTAINER" 2>/dev/null)
  if [ -z "$e" ]; then
    if docker info >/dev/null 2>&1; then echo ausente; else echo sem-docker; fi
    return
  fi
  case "$e" in
    running/healthy) echo pronto ;;
    running/*)       echo subindo ;;
    *)               echo parado ;;
  esac
}
banco_no_ar() { [ "$(estado_banco)" = pronto ]; }
# o que fazer quando o banco nao esta pronto (uma frase, sem ponto final)
por_que_fora() {
  case "$(estado_banco)" in
    sem-docker) echo "o Docker não está respondendo: abra o Docker Desktop (no Linux, sudo service docker start) e rode make subir" ;;
    subindo)    echo "o banco ainda está subindo: espere uns segundos e tente de novo" ;;
    *)          echo "o banco não está no ar: rode make subir" ;;
  esac
}
precisa_banco() { banco_no_ar || recusa "$(maiuscula "$(por_que_fora)")."; }

# uma consulta nossa (nao do aluno): so o valor, sem cabecalho
sql() { docker exec -e PGOPTIONS='-c client_min_messages=warning' "$CONTAINER" psql -X -q -At -v ON_ERROR_STOP=1 -U sudoers -d liga -c "$1"; }
# um arquivo .sql nosso (os dados de um chamado, por exemplo)
sql_arquivo() { docker exec -i -e PGOPTIONS='-c client_min_messages=warning' "$CONTAINER" psql -X -q -v ON_ERROR_STOP=1 -U sudoers -d liga < "$1"; }
# um arquivo .sql do aluno. leitura: o banco recusa UPDATE, DELETE, DROP...
psql_arquivo() {   # psql_arquivo <arquivo> <leitura|escrita> [opcoes do psql...]
  local arq="$1" modo="$2" opcoes='-c client_min_messages=warning'
  shift 2
  [ "$modo" = leitura ] && opcoes="$opcoes -c default_transaction_read_only=on"
  docker exec -i -e PGOPTIONS="$opcoes" "$CONTAINER" psql -X -v ON_ERROR_STOP=1 -U sudoers -d liga "$@" < "$arq"
}
# o arquivo sem os comentarios (--) e sem espacos: vazio quer dizer que nao tem consulta
sem_comentarios() { sed -e 's/--.*$//' "$1" | tr -d '[:space:]'; }

# o erro do psql em portugues, com o que costuma ser
traduz_erro() {   # traduz_erro <arquivo com a saida de erro do psql>
  local l x
  l=$(grep -m1 -E 'ERROR:|FATAL:|Error' "$1" | sed -E 's/^psql:[^ ]*:[0-9]+: //; s/^(ERROR|FATAL): +//')
  [ -n "$l" ] || l=$(grep -v '^[[:space:]]*$' "$1" | head -1)
  x=$(printf '%s' "$l" | sed -nE 's/[^"]*"([^"]*)".*/\1/p')
  [ -n "$x" ] || x=$(printf '%s' "$l" | sed -nE 's/^column ([^ ]+) does not exist.*/\1/p')
  case "$l" in
    *"syntax error at end of input"*)
      echo "a consulta acaba no meio: falta um pedaço no fim (uma condição depois do WHERE? um valor depois do = ?)" ;;
    *"syntax error at or near"*)
      echo "erro de escrita perto de $x: confira vírgulas, aspas e a ordem SELECT ... FROM ... WHERE ... GROUP BY ... ORDER BY ... LIMIT" ;;
    *"column"*"does not exist"*)
      echo "a coluna $x não existe. Confira o nome (no make psql, \\d nome_da_tabela mostra as colunas). Texto vai entre aspas simples, como 'MG'" ;;
    *"relation"*"does not exist"*)
      echo "a tabela $x não existe. As do curso: clientes, produtos, pedidos e itens_pedido (no make psql: \\dt)" ;;
    *"must appear in the GROUP BY clause"*)
      echo "a coluna $x precisa estar no GROUP BY (ou dentro de count, sum, avg...)" ;;
    *"is ambiguous"*)
      echo "a coluna $x existe nas duas tabelas: diga de qual, com o apelido (como p.id_cliente)" ;;
    *"missing FROM-clause entry"*)
      echo "o apelido $x não foi definido: ele precisa aparecer no FROM ou no JOIN" ;;
    *"read-only transaction"*)
      echo "aqui é só consulta (SELECT): este comando não deixa mudar o banco" ;;
    *"aggregate functions are not allowed in WHERE"*)
      echo "count, sum e avg não vão no WHERE: o WHERE filtra as linhas antes da conta" ;;
    *"invalid input syntax"*)
      echo "um valor não combina com o tipo da coluna (texto onde vai número? data mal escrita?): $l" ;;
    *"No such container"*|*"is not running"*)
      echo "o banco não está no ar: rode make subir" ;;
    *) echo "$l" ;;
  esac
}

# ------------------------------------------------- comparar o resultado com o esperado
# O esperado (esperado.txt) guarda as colunas e um hash de cada linha certa: a
# consulta-resposta nao fica no repositorio. Feito por scripts/esperado.sh.

# deixa o resultado comparavel: tira os espacos das pontas e os zeros que sobram nos
# numeros (12.50 e 12.5 sao o mesmo valor), e junta as colunas com |
normalizar() {
  awk -F'\t' '{
    s = ""
    for (i = 1; i <= NF; i++) {
      v = $i; sub(/^ +/, "", v); sub(/ +$/, "", v)
      if (v ~ /^-?[0-9]+\.[0-9]+$/) { sub(/0+$/, "", v); sub(/\.$/, "", v) }
      s = s (i > 1 ? "|" : "") v
    }
    print s
  }'
}
# um hash por linha (o md5 roda dentro do container: nao depende do que a sua maquina tem)
hashes() { docker exec -i "$CONTAINER" sh -c 'while IFS= read -r l; do printf "%s" "liga:$l" | md5sum | cut -c1-16; done'; }
plural() { if [ "$1" = 1 ]; then echo "1 $2"; else echo "$1 $3"; fi; }   # plural 3 linha linhas

# por que as colunas nao batem, numa frase
explica_colunas() {   # explica_colunas <do aluno: a|b|c> <pedidas: x|y>
  local tem="$1" quer="$2" nt nq i a b tem_v quer_v
  nt=$(printf '%s' "$tem" | awk -F'|' '{ print NF }'); nq=$(printf '%s' "$quer" | awk -F'|' '{ print NF }')
  tem_v=$(printf '%s' "$tem" | sed 's/|/, /g'); quer_v=$(printf '%s' "$quer" | sed 's/|/, /g')
  if [ "$nt" != "$nq" ]; then
    echo "a consulta devolve $(plural "$nt" coluna colunas) ($tem_v); o pedido é de $(plural "$nq" coluna colunas): $quer_v"; return
  fi
  if [ "$(printf '%s' "$tem" | tr '|' '\n' | sort | tr '\n' ' ')" = "$(printf '%s' "$quer" | tr '|' '\n' | sort | tr '\n' ' ')" ]; then
    echo "as colunas estão certas, mas fora de ordem: o pedido é $quer_v, nessa ordem"; return
  fi
  for i in $(seq 1 "$nq"); do
    a=$(printf '%s' "$tem" | cut -d'|' -f"$i"); b=$(printf '%s' "$quer" | cut -d'|' -f"$i")
    [ "$a" = "$b" ] && continue
    case "$a" in
      count|sum|avg|min|max|round|coalesce|numeric|"?column?")
        echo "a ${i}ª coluna saiu com o nome $a; o pedido é $b: dê o nome com AS $b" ;;
      *) echo "a ${i}ª coluna é $a; o pedido é $b (é outra coluna? ou falta dar o nome com AS $b?)" ;;
    esac
    return
  done
}

# roda a consulta do aluno (so leitura) e compara o RESULTADO com o esperado
conferir_consulta() {   # conferir_consulta <arquivo.sql> <esperado.txt>
  local arq="$1" esp="$2" t cab colunas ordem n_aluno n_certo n_sobra n_cmd exemplo
  if [ ! -f "$arq" ]; then falhou "falta o arquivo $arq"; return 1; fi
  if [ -z "$(sem_comentarios "$arq")" ]; then falhou "$arq está sem consulta: escreva o SELECT e salve o arquivo"; return 1; fi
  # quantos comandos (separados por ;), sem contar comentarios e textos entre aspas
  n_cmd=$(sed -e 's/--.*$//' "$arq" | tr '\n' ' ' | sed -e "s/'[^']*'//g" | tr ';' '\n' | grep -c '[^[:space:]]')
  if [ "$n_cmd" -gt 1 ]; then falhou "$arq tem $n_cmd comandos: deixe só a consulta do pedido (a conferência olha uma consulta só)"; return 1; fi
  t=$(mktemp -d)
  if ! psql_arquivo "$arq" leitura -q -A -F "$TAB" -P footer=off > "$t/saida" 2> "$t/erro"; then
    falhou "a consulta deu erro: $(traduz_erro "$t/erro")"; rm -rf "$t"; return 1
  fi
  if [ ! -s "$t/saida" ]; then falhou "a consulta não devolveu nenhuma tabela: o arquivo tem um SELECT?"; rm -rf "$t"; return 1; fi
  passou "a consulta roda sem erro"
  colunas=$(sed -n 's/^colunas: //p' "$esp"); ordem=$(sed -n 's/^ordem: //p' "$esp")
  cab=$(head -1 "$t/saida" | tr "$TAB" '|' | tr 'A-Z' 'a-z')
  if [ "$cab" != "$colunas" ]; then falhou "$(explica_colunas "$cab" "$colunas")"; rm -rf "$t"; return 1; fi
  passou "as colunas: $(printf '%s' "$colunas" | sed 's/|/, /g')"
  tail -n +2 "$t/saida" | normalizar > "$t/linhas"
  tail -n +2 "$t/saida" | sed "s/$TAB/ | /g" > "$t/como_veio"           # para mostrar a linha como o aluno ve
  hashes < "$t/linhas" > "$t/aluno"
  grep -E '^[0-9a-f]{16}$' "$esp" > "$t/certo"
  n_aluno=$(wc -l < "$t/aluno" | tr -d ' '); n_certo=$(wc -l < "$t/certo" | tr -d ' ')
  sort "$t/aluno" > "$t/aluno.s"; sort "$t/certo" > "$t/certo.s"
  comm -23 "$t/aluno.s" "$t/certo.s" > "$t/sobra"          # linhas do aluno que nao estao no certo
  n_sobra=$(wc -l < "$t/sobra" | tr -d ' '); exemplo=""
  if [ "$n_sobra" -gt 0 ]; then
    exemplo=$(paste -d "$TAB" "$t/aluno" "$t/como_veio" | awk -F'\t' 'NR == FNR { s[$1] = 1; next } ($1 in s) { print $2; exit }' "$t/sobra" - \
      | cut -c1-90)
  fi
  if [ "$n_aluno" -gt "$n_certo" ]; then
    falhou "a consulta devolve $n_aluno linhas; o certo são $n_certo ($((n_aluno - n_certo)) a mais). Esta, por exemplo, não devia estar: $exemplo"
  elif [ "$n_aluno" = 0 ]; then
    falhou "a consulta não devolve nenhuma linha; o certo são $(plural "$n_certo" linha linhas)"
  elif [ "$n_aluno" -lt "$n_certo" ] && [ "$n_sobra" -gt 0 ]; then
    falhou "a consulta devolve $(plural "$n_aluno" linha linhas); o certo são $n_certo (faltam $((n_certo - n_aluno))), e há linha com valor diferente do esperado, como: $exemplo"
  elif [ "$n_aluno" -lt "$n_certo" ]; then
    falhou "a consulta devolve $(plural "$n_aluno" linha linhas); o certo são $n_certo (faltam $((n_certo - n_aluno)))"
  elif [ "$n_sobra" -gt 0 ]; then
    falhou "o número de linhas está certo ($n_certo), mas $(plural "$n_sobra" "tem valor diferente" "têm valor diferente") do esperado, como: $exemplo"
  elif [ "$ordem" = sim ] && ! cmp -s "$t/aluno" "$t/certo"; then
    falhou "as linhas estão certas, mas fora de ordem: confira o ORDER BY (DESC é do maior para o menor)"
  else
    passou "o resultado bate: $(plural "$n_certo" linha linhas)$([ "$ordem" = sim ] && echo ", na ordem certa")"
  fi
  rm -rf "$t"
}

# ------------------------------------------------------ as tabelas do curso
# linhas e md5 do conteudo de cada tabela, como vieram do banco/liga.sql
TABELAS_CURSO="clientes=40:baf7f740404d958338f765052c4a9ddf produtos=20:edae12a696c0b520e1f1de3e46a5124c pedidos=150:45aac71043ab964623dc862cf579dbc9 itens_pedido=335:47ae03871b3dca1e6d2cf17817498600"
tabelas_mudadas() {   # as tabelas do curso diferentes do original (vazio: nenhuma)
  local q="" x real
  for x in $TABELAS_CURSO; do
    q="$q${q:+ UNION ALL }SELECT '${x%%=*}=' || count(*) || ':' || md5(coalesce(string_agg(x::text, chr(10) ORDER BY x::text COLLATE \"C\"), '')) FROM public.${x%%=*} x"
  done
  real=$(sql "$q" 2>/dev/null) || { echo "do curso"; return; }
  for x in $TABELAS_CURSO; do printf '%s\n' "$real" | grep -qx "$x" || printf '%s ' "${x%%=*}"; done
}
confere_base() {   # um ❌ se alguma tabela do curso mudou
  local m
  m=$(tabelas_mudadas); m=${m% }
  [ -z "$m" ] || falhou "a tabela $m está diferente do original (rodou UPDATE, DELETE ou DROP nela?), e os resultados não vão bater. Para o banco voltar ao original: make limpar e make subir (o make limpar apaga também meu/: guarde antes o que quiser)"
}

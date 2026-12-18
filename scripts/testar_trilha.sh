#!/usr/bin/env bash
# ==========================================================================
# (manutencao) a conferencia de cada etapa reprova o que esta errado e aprova a resposta:
#
#   make testar-trilha              sem arquivo, vazio e com consultas erradas, cada etapa reprova
#   make testar-trilha s=PASTA      e com PASTA/eN.sql (a resposta), cada etapa aprova
#
# As respostas NAO ficam neste repositorio, que e publico. A sua pasta meu/ e
# guardada antes e devolvida no fim. Precisa do banco no ar (make subir).
# ==========================================================================
set -uo pipefail
cd "$(dirname "$0")/.." && . scripts/comum.sh
S="${1:-}"
if [ -n "$S" ]; then
  S0="$S"
  S=$(cd "$S" 2>/dev/null && pwd) || { echo "A pasta de soluções não existe: $S0" >&2; exit 1; }
fi
banco_no_ar || { echo "❌ $(por_que_fora)"; exit 1; }
guarda=$(mktemp -d)
[ -d meu ] && cp -a meu "$guarda/"
falhas=0
fal() { echo "  ❌ $*"; falhas=$((falhas + 1)); }
ultima() { sed 's/\x1b\[[0-9;]*m//g' | grep -v '^\s*$' | tail -1; }

# consultas erradas de proposito, uma por linha: cada uma tem que reprovar. Nenhuma pode
# ficar perto da resposta (o repositorio e publico): erram por outro caminho.
erradas() {
  case "$1" in
    1) printf '%s\n' "SELECT nome FROM produtos;" "SELECT * FROM clientes;" "SELEC * FROM clientes;" "SELECT * FROM clientes; SELECT nome FROM clientes;" ;;
    2) printf '%s\n' "SELECT nome, preco FROM produtos;" "SELECT nome, preco FROM produtos WHERE categoria = 'Livros';" "SELECT nome, cidade FROM clientes WHERE uf = \"MG\";" "SELECT preco, nome FROM produtos;" "DELETE FROM clientes WHERE id_cliente = 1;" ;;
    3) printf '%s\n' "SELECT nome, preco FROM produtos;" "SELECT nome, preco FROM produtos ORDER BY nome LIMIT 5;" "SELECT nome, preco FROM produtos ORDER BY nome DESC LIMIT 5;" ;;
    4) printf '%s\n' "SELECT status, count(*) FROM pedidos GROUP BY status;" "SELECT status, count(*) AS pedidos, 0 AS faturamento FROM pedidos;" "SELECT uf AS status, count(*) AS pedidos, count(*) AS faturamento FROM clientes GROUP BY uf;" ;;
    5) printf '%s\n' "SELECT categoria, count(*) AS unidades FROM produtos GROUP BY categoria;" "SELECT c.uf AS categoria, count(*) AS unidades FROM pedidos p JOIN clientes c ON c.id_cliente = p.id_cliente GROUP BY c.uf;" ;;
  esac
}

for e in 1 2 3 4 5; do
  rm -rf meu
  if saida=$(bash scripts/conferir.sh "$e" 2>&1); then fal "etapa $e: passou sem meu/e$e.sql"
  else echo "  ✅ etapa $e, sem o arquivo: $(echo "$saida" | ultima)"; fi
  mkdir -p meu; printf -- '-- só um comentário\n' > "meu/e$e.sql"
  bash scripts/conferir.sh "$e" >/dev/null 2>&1 && fal "etapa $e: passou com o arquivo vazio"
  while IFS= read -r q; do
    printf '%s\n' "$q" > "meu/e$e.sql"
    if saida=$(bash scripts/conferir.sh "$e" 2>&1); then fal "etapa $e: passou com uma consulta errada: $q"
    else echo "  ✅ etapa $e reprova $q -> $(echo "$saida" | ultima | sed "s/^❌ Etapa $e ainda não: //")"; fi
  done < <(erradas "$e")
  if [ -n "$S" ]; then
    if [ ! -f "$S/e$e.sql" ]; then fal "etapa $e: sem resposta em $S/e$e.sql"; continue; fi
    pasta=$(dirname "$(ls trilha/0"$e"_*/esperado.txt)")
    if grep -qx 'ordem: sim' "$pasta/esperado.txt"; then
      # a resposta certa, com as linhas em outra ordem (pela 1a coluna): tem que reprovar
      { printf 'SELECT * FROM (
'; sed -e 's/--.*$//' "$S/e$e.sql" | sed -e 's/;[[:space:]]*$//'; printf '
) AS t ORDER BY 1;
'; } > "meu/e$e.sql"
      if saida=$(bash scripts/conferir.sh "$e" 2>&1); then fal "etapa $e: passou com as linhas fora de ordem"
      else echo "  ✅ etapa $e reprova a resposta com as linhas fora de ordem -> $(echo "$saida" | ultima | sed "s/^❌ Etapa $e ainda não: //")"; fi
    fi
    cp "$S/e$e.sql" "meu/e$e.sql"
    if saida=$(bash scripts/conferir.sh "$e" 2>&1) && echo "$saida" | ultima | grep -q "^✅ Etapa $e conferida ("; then
      echo "  ✅ etapa $e aprova a resposta: $(echo "$saida" | ultima)"
    else fal "etapa $e: a resposta não passou: $(echo "$saida" | ultima)"; fi
  fi
done

rm -rf meu
[ -d "$guarda/meu" ] && cp -a "$guarda/meu" .
[ -z "$(tabelas_mudadas)" ] || fal "as tabelas do curso mudaram durante o teste: $(tabelas_mudadas)"
rm -rf "$guarda"
echo
if [ "$falhas" -gt 0 ]; then echo "❌ $falhas problema(s) na trilha."; exit 1; fi
echo "✅ trilha testada${S:+ com as respostas}."

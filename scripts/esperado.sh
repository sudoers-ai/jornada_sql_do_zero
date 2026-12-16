#!/usr/bin/env bash
# ==========================================================================
# (manutencao) o "esperado" de uma consulta: as colunas e um hash de cada linha
# do resultado certo. Assim a conferencia compara o resultado sem guardar a
# consulta-resposta no repositorio, que e publico.
#
#   bash scripts/esperado.sh PASTA/e3.sql sim > trilha/03_order_by_limit/esperado.txt
#   bash scripts/esperado.sh PASTA/j1.sql nao > cenarios/j1/esperado.txt
#
# sim: a ordem das linhas conta (o pedido tem ORDER BY); nao: so o conjunto.
# Precisa do banco no ar e, num chamado, do chamado aberto (as tabelas dele).
# ==========================================================================
set -uo pipefail
cd "$(dirname "$0")/.." && . scripts/comum.sh
arq="${1:?uso: bash scripts/esperado.sh <consulta.sql> [sim|nao]}"; ordem="${2:-nao}"
banco_no_ar || { echo "❌ $(por_que_fora)" >&2; exit 1; }
t=$(mktemp -d)
psql_arquivo "$arq" leitura -q -A -F "$TAB" -P footer=off > "$t/saida" 2> "$t/erro" || { cat "$t/erro" >&2; rm -rf "$t"; exit 1; }
tail -n +2 "$t/saida" | normalizar | hashes > "$t/h"
echo "# O resultado certo, em hash: a consulta-resposta não fica no repositório (feito por scripts/esperado.sh)."
echo "colunas: $(head -1 "$t/saida" | tr "$TAB" '|' | tr 'A-Z' 'a-z')"
echo "ordem: $ordem"
echo "linhas: $(wc -l < "$t/h" | tr -d ' ')"
if [ "$ordem" = sim ]; then cat "$t/h"; else sort "$t/h"; fi
rm -rf "$t"

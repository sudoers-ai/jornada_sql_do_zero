#!/usr/bin/env bash
# make conferir e=N - "fiz certo?" Roda a sua consulta (meu/eN.sql) no banco, so para ler,
# e compara o RESULTADO com o esperado. Nao muda nada.
cd "$(dirname "$0")/.." && . scripts/comum.sh
e="${1:-}"
case "$e" in
  1) titulo="O banco no ar e a primeira consulta"; pasta=trilha/01_primeira_consulta; seguinte="trilha/02_select_where/README.md" ;;
  2) titulo="SELECT e WHERE: escolher colunas e filtrar linhas"; pasta=trilha/02_select_where; seguinte="trilha/03_order_by_limit/README.md" ;;
  3) titulo="ORDER BY e LIMIT: ordenar e pegar os primeiros"; pasta=trilha/03_order_by_limit; seguinte="trilha/04_count_sum_group_by/README.md" ;;
  4) titulo="COUNT, SUM e GROUP BY: contar e somar por grupo"; pasta=trilha/04_count_sum_group_by; seguinte="trilha/05_join/README.md" ;;
  5) titulo="JOIN: juntar tabelas"; pasta=trilha/05_join; seguinte="o README principal: os chamados do dia a dia" ;;
  *) echo "uso: make conferir e=N   (N é a etapa, de 1 a 5)   ou   make conferir c=j1   (um chamado)"; exit 2 ;;
esac
arq=meu/e$e.sql
if ! banco_no_ar; then
  falhou "$(por_que_fora)"
else
  passou "o banco está no ar"
  confere_base
  if [ ! -f "$arq" ]; then falhou "falta o arquivo $arq, com a sua consulta (veja o passo a passo da etapa $e)"
  else conferir_consulta "$arq" "$pasta/esperado.txt"; fi
fi
echo
if [ -n "$FALHAS" ]; then echo -e "${R}❌ Etapa $e ainda não: $FALHAS${F}"; exit 1; fi
echo -e "${V}✅ Etapa $e conferida ($titulo).${F} Siga para: $seguinte"

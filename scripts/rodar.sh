#!/usr/bin/env bash
# make rodar e=N - roda a sua consulta (meu/eN.sql) e mostra o resultado. Nas etapas, so consulta:
#                  o banco nao deixa a consulta mudar nada.
# make rodar c=j1 - roda a consulta de um chamado (chamados/j1.sql).
cd "$(dirname "$0")/.." && . scripts/comum.sh
e="${1:-}"; c=$(printf '%s' "${2:-}" | tr 'A-Z' 'a-z')
if [ -n "$c" ]; then
  arq=chamados/$c.sql; modo=escrita; proximo="make conferir c=$c"
  [ -f "$arq" ] || { echo -e "${R}❌ Não achei $arq.${F} Abra o chamado primeiro: make cenario c=$c"; exit 1; }
elif [ -n "$e" ]; then
  case "$e" in [1-5]) ;; *) echo "uso: make rodar e=N   (N é a etapa, de 1 a 5)   ou   make rodar c=j1   (um chamado)"; exit 2 ;; esac
  arq=meu/e$e.sql; modo=leitura; proximo="make conferir e=$e"
  [ -f "$arq" ] || { echo -e "${R}❌ Falta o arquivo $arq.${F} Crie com o seu editor (no terminal: nano $arq) e escreva a consulta: veja o passo a passo da etapa $e."; exit 1; }
else
  echo "uso: make rodar e=N   (a sua consulta da etapa N, em meu/eN.sql)   ou   make rodar c=j1   (a consulta de um chamado)"; exit 2
fi
banco_no_ar || { echo -e "${R}❌ $(maiuscula "$(por_que_fora)").${F}"; exit 1; }
if [ -z "$(sem_comentarios "$arq")" ]; then echo -e "${R}❌ $arq está sem consulta.${F} Escreva o SELECT e salve o arquivo."; exit 1; fi
echo -e "  ${C}▶ rodando $arq${F}"; echo
t=$(mktemp)
psql_arquivo "$arq" "$modo" -P pager=off 2> "$t"; rc=$?
if [ "$rc" != 0 ]; then
  grep -v '^[[:space:]]*$' "$t" | sed -E 's/^psql:[^ ]*:[0-9]+: //' | head -6
  echo; echo -e "${R}❌ A consulta deu erro: $(traduz_erro "$t")${F}"; rm -f "$t"; exit 1
fi
rm -f "$t"
echo -e "${V}✅ Rodou.${F} Fiz certo? $proximo"

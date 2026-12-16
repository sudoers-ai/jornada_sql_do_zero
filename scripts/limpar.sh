#!/usr/bin/env bash
# make limpar - APAGA o seu trabalho (meu/, chamados/) e o banco deste curso, para recomecar
# do zero. So mexe no que e deste repositorio: o container postgres_sql_do_zero e o volume dele.
cd "$(dirname "$0")/.." && . scripts/comum.sh
bash scripts/cenario.sh abrir 0 >/dev/null 2>&1
rm -rf saida meu chamados .cenarios
if ! docker info >/dev/null 2>&1; then
  echo -e "${A}⚠️  Os seus arquivos foram apagados, mas o banco não: o Docker não está respondendo.${F} Abra o Docker e rode make limpar de novo."; exit 1
fi
if ! saida=$(docker compose down -v --remove-orphans 2>&1); then
  echo "$saida"; echo
  echo -e "${R}❌ Os seus arquivos foram apagados, mas o Docker não conseguiu apagar o banco.${F} Leia a mensagem acima e rode make limpar de novo."; exit 1
fi
echo -e "${V}✅ Pronto:${F} a pasta voltou a ser só a do curso, e o banco foi apagado. Recomece pela etapa 1 (make subir)."

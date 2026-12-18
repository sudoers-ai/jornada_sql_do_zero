#!/usr/bin/env bash
# make subir - sobe o banco e espera ele ficar pronto. Na primeira vez, o Docker baixa a
# imagem do PostgreSQL 16 e o banco carrega as tabelas do curso (banco/liga.sql).
cd "$(dirname "$0")/.." && . scripts/comum.sh
if ! command -v docker >/dev/null 2>&1; then
  echo -e "${R}❌ Docker não encontrado.${F} Instale (veja os pré-requisitos no README) e rode make subir de novo."; exit 1
fi
if ! docker info >/dev/null 2>&1; then
  echo -e "${R}❌ O Docker não está respondendo.${F} Abra o Docker Desktop (no Linux: sudo service docker start) e rode make subir de novo."; exit 1
fi
if ! docker compose version >/dev/null 2>&1; then
  echo -e "${R}❌ Falta o docker compose.${F} Ele vem com o Docker Desktop; no Linux, instale o pacote docker-compose-plugin."; exit 1
fi
docker image inspect pgvector/pgvector:pg16 >/dev/null 2>&1 || echo -e "  ${C}Primeira vez: baixando a imagem do PostgreSQL 16 (uns 150 MB). Pode levar alguns minutos.${F}"
docker compose up -d || { echo; echo -e "${R}❌ O Docker não conseguiu subir o banco.${F} Leia a mensagem acima."; exit 1; }
bash scripts/esperar.sh || exit 1
echo
echo -e "${V}✅ Banco no ar.${F} Explore com make psql. A trilha começa em trilha/01_primeira_consulta/README.md"

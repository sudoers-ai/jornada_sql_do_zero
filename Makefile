# ==========================================================================
# SQL do zero - atalhos
#
#   make ajuda      lista tudo
#
# Cada alvo e um botao na aba Comandos da Jornada. Os scripts estao em scripts/.
# O banco roda num container (postgres_sql_do_zero), sem porta aberta na sua
# maquina: o psql e os scripts entram nele por docker exec.
# ==========================================================================
.DEFAULT_GOAL := ajuda
SHELL := /bin/bash
CONTAINER := postgres_sql_do_zero

.PHONY: guarda-apagar ajuda subir parar psql rodar conferir status limpar cenario dica cenarios testar-cenarios testar-dicas testar-trilha \
        testar-docs testar-sem-solucao testar-com-solucao

ajuda:       ## mostra esta ajuda
	@echo ""
	@echo "  SQL do zero"
	@echo "  ---------------------------------------------------------------"
	@grep -E '^[a-zA-Z0-9_-]+:.*?## .*$$' $(MAKEFILE_LIST) | awk 'BEGIN {FS = ":.*?## "}; {printf "  \033[36mmake %-16s\033[0m %s\n", $$1, $$2}'
	@echo ""

# ------------------------------------------------------------------ o banco
subir:       ## sobe o banco PostgreSQL e espera ele ficar pronto (na primeira vez, baixa a imagem)
	@bash scripts/subir.sh

parar:       ## para o banco; os dados ficam guardados para o proximo make subir
	@docker compose down
	@echo -e "\033[92m✅ Banco parado.\033[0m Os dados ficam guardados: make subir volta de onde parou."

psql:        ## abre o psql no banco liga, para explorar (saia com \q)
	@bash scripts/esperar.sh
	@docker exec -it $(CONTAINER) psql -P pager=off -U sudoers -d liga

# ------------------------------------------------------------------ trilha
rodar:       ## roda a sua consulta e mostra o resultado (make rodar e=2; num chamado, make rodar c=j1)
	@bash scripts/rodar.sh "$(e)" "$(c)"

conferir:    ## fiz certo? uma etapa (make conferir e=1) ou um chamado (make conferir c=j1)
	@if [ -n "$(c)" ]; then bash scripts/cenario.sh conferir "$(c)"; else bash scripts/conferir.sh $(e); fi

status:      ## onde eu parei? o banco, as etapas e os chamados
	@bash scripts/status.sh

limpar:      ## APAGA o seu trabalho (meu/ e chamados/) e o banco, para recomecar do zero
	@bash scripts/limpar.sh

# ---------------------------------------------------------- chamados do dia a dia
cenario:     ## abre um chamado do dia a dia (make cenario c=j1); c=0 desfaz os abertos
	@test -n "$(c)" || (echo "uso: make cenario c=j1   (c=0 desfaz os abertos; a lista: make cenarios)" && exit 1)
	@bash scripts/cenario.sh abrir "$(c)"

dica:        ## a proxima dica de um chamado (make dica c=j1)
	@test -n "$(c)" || (echo "uso: make dica c=j1" && exit 1)
	@bash scripts/cenario.sh dica "$(c)"

cenarios:    ## os chamados do dia a dia: abertos, resolvidos e as dicas vistas
	@bash scripts/cenario.sh listar

testar-cenarios: ## (manutencao) abre, reprova e desfaz cada chamado; s=PASTA testa tambem as solucoes
	@bash scripts/testar_cenarios.sh $(s)

testar-dicas: ## (manutencao) segue a dica 3 de cada chamado ao pe da letra, numa copia, e confere (c=s1 so um)
	@bash scripts/testar_dicas.sh $(c)

testar-trilha: ## (manutencao) cada etapa reprova sem a resposta; s=PASTA confere que aprova com PASTA/eN.sql
	@bash scripts/testar_trilha.sh $(s)

# -------------------------------------------------------- provas (publico/privado)
testar-docs: ## (manutencao) sentinela dos textos: familia fixada, sem latest, elenco fixo, sem "moeda"/"pontos"
	@bash scripts/testar_docs.sh

# Guarda: a prova publica apaga e refaz o seu trabalho (meu/, chamados/ e .cenarios/) para testar do zero.
# So roda no CI (CI=true) ou com SIM=1; sem isso explica e sai sem apagar nada.
guarda-apagar:
	@if [ "$${CI:-}" = "true" ] || [ "$(SIM)" = "1" ]; then exit 0; fi; \
	  echo "Esta prova apaga e refaz meu/, chamados/ e .cenarios/."; \
	  echo "Nada foi apagado. Rode só numa cópia de teste, com SIM=1 (make testar-sem-solucao SIM=1)."; \
	  exit 1

testar-sem-solucao: guarda-apagar subir ## (prova publica) a trilha e os chamados reprovam sem solucao + conferencia dos textos
	@falhou=0; for prova in testar-trilha testar-cenarios testar-docs; do \
	   $(MAKE) --no-print-directory $$prova || falhou=1; \
	 done; exit $$falhou

testar-com-solucao: subir ## (prova privada) aplica as solucoes/respostas: aprovam (SOLUCOES=<pasta>)
	@test -n "$(SOLUCOES)" || { echo "uso: make testar-com-solucao SOLUCOES=<pasta das solucoes>"; exit 1; }
	@test -d "$(SOLUCOES)" || { echo "A pasta de soluções não existe: $(SOLUCOES)"; exit 1; }
	@$(MAKE) --no-print-directory testar-trilha s="$(SOLUCOES)"
	@$(MAKE) --no-print-directory testar-cenarios s="$(SOLUCOES)"

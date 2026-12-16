# s2: apaga a tabela do chamado
banco_no_ar && sql "DROP TABLE IF EXISTS chamados.precos" >/dev/null 2>&1
true

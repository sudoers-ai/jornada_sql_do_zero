# j1: apaga a tabela do chamado
banco_no_ar && sql "DROP TABLE IF EXISTS chamados.inscritos" >/dev/null 2>&1
true

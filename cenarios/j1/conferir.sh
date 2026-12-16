# j1: os inscritos de BH, de qualquer jeito que a cidade foi digitada; a tabela igual
precisa_banco
r=$(sql "SELECT count(*) || ':' || md5(string_agg(x::text, chr(10) ORDER BY x::text COLLATE \"C\")) FROM chamados.inscritos x" 2>/dev/null) \
  || recusa "A tabela chamados.inscritos sumiu: abra o chamado de novo (make cenario c=j1)."
[ "$r" = "30:0d488ae5429814d9ee2e9b3e749e303e" ] || falhou "a tabela chamados.inscritos mudou: o chamado se resolve na consulta, sem mexer na lista. Para a tabela voltar: make cenario c=j1"
conferir_consulta chamados/j1.sql cenarios/j1/esperado.txt

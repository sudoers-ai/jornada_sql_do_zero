# j3: os 5 itens mais caros, na ordem do valor; a tabela igual
precisa_banco
r=$(sql "SELECT count(*) || ':' || md5(string_agg(x::text, chr(10) ORDER BY x::text COLLATE \"C\")) FROM chamados.catalogo_fornecedor x" 2>/dev/null) \
  || recusa "A tabela chamados.catalogo_fornecedor sumiu: abra o chamado de novo (make cenario c=j3)."
[ "$r" = "12:49033a109aba3d51a14e0a24f5609f12" ] || falhou "a tabela chamados.catalogo_fornecedor mudou: o catálogo vem assim do fornecedor, e o chamado se resolve na consulta. Para a tabela voltar: make cenario c=j3"
conferir_consulta chamados/j3.sql cenarios/j3/esperado.txt

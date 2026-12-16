# j3: o catalogo do fornecedor, com o preco guardado como texto
precisa_banco
sql_arquivo cenarios/j3/catalogo.sql >/dev/null || recusa "Não consegui criar a tabela chamados.catalogo_fornecedor."

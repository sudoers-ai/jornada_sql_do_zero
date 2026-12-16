# s2: a tabela de precos do site, uma copia dos produtos (as tabelas do curso nao mudam)
precisa_banco
sql "CREATE SCHEMA IF NOT EXISTS chamados;
     DROP TABLE IF EXISTS chamados.precos;
     CREATE TABLE chamados.precos (id_produto integer PRIMARY KEY, nome text NOT NULL,
                                   categoria text NOT NULL, preco numeric(10,2) NOT NULL);
     INSERT INTO chamados.precos SELECT id_produto, nome, categoria, preco FROM produtos;" >/dev/null \
  || recusa "Não consegui criar a tabela chamados.precos."

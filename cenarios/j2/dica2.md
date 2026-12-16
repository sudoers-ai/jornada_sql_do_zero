**Dica 2: o que está errado.** `NULL` não é igual a nada, nem a outro `NULL`: o banco não sabe o
valor, então não sabe dizer se é igual. Por isso `telefone = NULL` nunca é verdadeiro, e o filtro não
deixa passar ninguém. Para perguntar se falta o valor, o SQL tem um operador próprio: `IS NULL` (e o
contrário, `IS NOT NULL`).

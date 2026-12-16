**Dica 2: o que está errado.** `count(*)` conta linhas. `count(coluna)` conta só as linhas em que
a coluna tem valor: quem tem `NULL` ali fica de fora. Tem cliente que se cadastrou só com o telefone,
sem e-mail. Para a newsletter, contar e-mails fazia sentido; para contar clientes, não.

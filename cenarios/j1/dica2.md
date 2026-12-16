**Dica 2: o que está errado.** Para o banco, `'Belo Horizonte'`, `'belo horizonte'` e
`'Belo Horizonte '` (com um espaço no fim) são textos diferentes: o `=` só acha o igualzinho. O espaço
nem aparece na tela. Duas funções ajudam: `lower(cidade)` passa o texto para minúsculas, e `trim(cidade)`
tira os espaços das pontas. Compare a cidade "limpa" com o nome em minúsculas.

**Dica 2: o que está errado.** Texto se ordena como no dicionário, um caractere por vez: `'99.90'`
vem antes de `'1299.00'` no `DESC` porque o 9 vem depois do 1. Para ordenar pelo valor, converta o texto
em número na hora da consulta: `preco::numeric` (o `::` troca o tipo). A tabela continua como está.

**Dica 3: como resolver.** No terminal da disciplina, regrave o script com o `WHERE` no `UPDATE`
(ainda com `ROLLBACK`, o ensaio) e rode:

```bash
cd chamados
cat > s2.sql <<'EOF'
-- Chamado s2: reajuste de 10% só nos Acessórios, dentro de uma transação
BEGIN;

UPDATE chamados.precos
SET preco = preco * 1.10
WHERE categoria = 'Acessórios';

-- a conferência: quantos produtos mudaram de preço, em cada categoria
SELECT n.categoria, count(*) AS mudaram
FROM chamados.precos n
JOIN produtos o ON o.id_produto = n.id_produto
WHERE n.preco <> o.preco
GROUP BY n.categoria
ORDER BY n.categoria;

ROLLBACK;
EOF
cd ..
make rodar c=s2
```

Confira: `UPDATE 5` e, na conferência, só Acessórios, com 5. O `ROLLBACK` desfez o ensaio. Agora troque
o `ROLLBACK` por `COMMIT` e rode **uma vez só** (rodar de novo daria mais 10% em cima):

```bash
cd chamados
sed -i.bak 's/^ROLLBACK;/COMMIT;/' s2.sql && rm s2.sql.bak
cd ..
make rodar c=s2
```

O fim da saída agora diz `COMMIT`: o reajuste ficou gravado. Depois, `make conferir c=s2` (na Jornada, o botão **Conferir**).

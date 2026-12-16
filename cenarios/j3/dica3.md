**Dica 3: como resolver.** No terminal da disciplina, regrave a consulta do chamado ordenando pelo
preço convertido em número, e rode:

```bash
cd chamados
cat > j3.sql <<'EOF'
-- Chamado j3: os 5 itens mais caros do catálogo do fornecedor
SELECT produto, preco
FROM chamados.catalogo_fornecedor
ORDER BY preco::numeric DESC
LIMIT 5;
EOF
cd ..
make rodar c=j3
```

Tudo até a linha `EOF` vai para o arquivo. O primeiro da lista agora custa 1299.00. Depois, `make conferir c=j3` (na Jornada, o botão **Conferir**).

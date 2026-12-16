**Dica 3: como resolver.** No terminal da disciplina, regrave a consulta do chamado com `IS NULL`
e rode:

```bash
cd chamados
cat > j2.sql <<'EOF'
-- Chamado j2: os clientes sem telefone
SELECT nome, email
FROM clientes
WHERE telefone IS NULL;
EOF
cd ..
make rodar c=j2
```

Tudo até a linha `EOF` vai para o arquivo. O resultado tem 9 clientes. Depois, `make conferir c=j2` (na Jornada, o botão **Conferir**).

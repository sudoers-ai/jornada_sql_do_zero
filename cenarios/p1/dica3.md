**Dica 3: como resolver.** No terminal da disciplina, regrave a consulta do chamado contando linhas,
e rode:

```bash
cd chamados
cat > p1.sql <<'EOF'
-- Chamado p1: clientes por estado (todos, com ou sem e-mail)
SELECT uf, count(*) AS clientes
FROM clientes
GROUP BY uf
ORDER BY uf;
EOF
cd ..
make rodar c=p1
```

Tudo até a linha `EOF` vai para o arquivo. A soma agora dá 40. Depois, `make conferir c=p1` (na Jornada, o botão **Conferir**).

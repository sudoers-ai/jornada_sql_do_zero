**Dica 3: como resolver.** No terminal da disciplina, regrave a consulta do chamado com `LEFT JOIN`
e contando os pedidos, e rode:

```bash
cd chamados
cat > s1.sql <<'EOF'
-- Chamado s1: todos os clientes, com quantos pedidos cada um fez (inclusive zero)
SELECT c.nome, count(p.id_pedido) AS pedidos
FROM clientes c
LEFT JOIN pedidos p ON p.id_cliente = c.id_cliente
GROUP BY c.id_cliente, c.nome
ORDER BY pedidos DESC;
EOF
cd ..
make rodar c=s1
```

Tudo até a linha `EOF` vai para o arquivo. São 40 linhas, e as últimas têm 0 pedidos. Depois, `make conferir c=s1` (na Jornada, o botão **Conferir**).

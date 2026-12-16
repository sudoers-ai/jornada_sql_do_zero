**Dica 3: como resolver.** No terminal da disciplina, regrave a consulta do chamado com o
`coalesce` dentro da média, e rode:

```bash
cd chamados
cat > p2.sql <<'EOF'
-- Chamado p2: frete médio por estado, com o frete grátis valendo zero
SELECT c.uf, round(avg(coalesce(p.frete, 0)), 2) AS frete_medio
FROM pedidos p
JOIN clientes c ON c.id_cliente = p.id_cliente
GROUP BY c.uf
ORDER BY c.uf;
EOF
cd ..
make rodar c=p2
```

Tudo até a linha `EOF` vai para o arquivo. As médias caem para algo entre R$ 5 e R$ 10. Depois, `make conferir c=p2` (na Jornada, o botão **Conferir**).

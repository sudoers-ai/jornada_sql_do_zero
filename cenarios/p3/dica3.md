**Dica 3: como resolver.** No terminal da disciplina, regrave a consulta do chamado com o mês
fechado pelo dia 1º de dezembro, e rode:

```bash
cd chamados
cat > p3.sql <<'EOF'
-- Chamado p3: o fechamento de novembro, do dia 1º ao dia 30 inteiro
SELECT count(*) AS pedidos, sum(valor_produtos) AS faturamento
FROM pedidos
WHERE status <> 'cancelado'
  AND data_pedido >= '2026-11-01'
  AND data_pedido <  '2026-12-01';
EOF
cd ..
make rodar c=p3
```

Tudo até a linha `EOF` vai para o arquivo. Agora são 41 pedidos. Depois, `make conferir c=p3` (na Jornada, o botão **Conferir**).

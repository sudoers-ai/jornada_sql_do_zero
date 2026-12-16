**Dica 3: como resolver.** No terminal da disciplina, regrave a consulta do chamado somando os itens
de cada pedido antes do `JOIN`, e rode:

```bash
cd chamados
cat > s3.sql <<'EOF'
-- Chamado s3: faturamento e itens por estado, cada pedido contado uma vez só
WITH itens_por_pedido AS (
    SELECT id_pedido, sum(quantidade) AS itens
    FROM itens_pedido
    GROUP BY id_pedido
)
SELECT c.uf,
       sum(p.valor_produtos) AS faturamento,
       sum(ip.itens)         AS itens
FROM pedidos p
JOIN clientes c          ON c.id_cliente = p.id_cliente
JOIN itens_por_pedido ip ON ip.id_pedido = p.id_pedido
WHERE p.status <> 'cancelado'
GROUP BY c.uf
ORDER BY c.uf;
EOF
cd ..
make rodar c=s3
```

Tudo até a linha `EOF` vai para o arquivo. Os itens continuam os mesmos, e o faturamento volta ao tamanho
de verdade. Depois, `make conferir c=s3` (na Jornada, o botão **Conferir**).

**Dica 3: como resolver.** No terminal da disciplina, regrave a consulta do chamado com o filtro
que limpa a cidade antes de comparar, e rode:

```bash
cd chamados
cat > j1.sql <<'EOF'
-- Chamado j1: os inscritos de Belo Horizonte, de qualquer jeito que a cidade foi digitada
SELECT nome, email
FROM chamados.inscritos
WHERE lower(trim(cidade)) = 'belo horizonte';
EOF
cd ..
make rodar c=j1
```

Tudo até a linha `EOF` vai para o arquivo. O resultado tem 8 inscritos. Depois, `make conferir c=j1` (na Jornada, o botão **Conferir**).

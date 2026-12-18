# O faturamento por estado quase triplicou

**De:** Teresa, diretora de Operações

> O relatório de faturamento por estado quase triplicou de uma semana para outra,
> logo depois que o Caio acrescentou a coluna de itens vendidos. Eu queria que fosse
> verdade. A consulta está em `chamados/s3.sql`. Quero as duas colunas certas: o
> faturamento e os itens.

**Está resolvido quando:** a consulta devolve, para cada `uf`, o `faturamento` (a soma de `valor_produtos` dos pedidos que não foram cancelados) e os `itens` vendidos nesses pedidos (a soma das quantidades), os dois certos.

## Como resolver

**1.** No terminal da disciplina, rode a consulta do chamado e veja o resultado:

```bash
make rodar c=s3
```

**2.** Corrija a consulta em `chamados/s3.sql` (no seu editor; no terminal, `nano chamados/s3.sql`) e rode de novo.

**3.** Confira: `make conferir c=s3` (na Jornada, o botão **Conferir**).

# O reajuste ia subir o preço de tudo

**De:** Rafaela, da Controladoria

> O reajuste de 10% é só para os produtos da categoria Acessórios. O Caio escreveu o
> script em `chamados/s2.sql`, para rodar na tabela de preços do site,
> `chamados.precos`. Ele roda dentro de uma transação e termina com `ROLLBACK`: é o
> ensaio, nada fica gravado. Rode o ensaio, confira quantos produtos mudam e, quando
> estiver certo, troque o `ROLLBACK` por `COMMIT` e rode uma vez. Eu guardo o script
> para o próximo reajuste.

**Está resolvido quando:** na `chamados.precos`, só os 5 Acessórios subiram 10%, uma vez; os outros 15 produtos estão com o preço de antes; e o `chamados/s2.sql` continua em transação, com o `WHERE` e o `COMMIT`.

## Como resolver

**1.** No terminal da disciplina, rode o ensaio e olhe o `UPDATE` (quantas linhas ele mudou) e a conferência:

```bash
make rodar c=s2
```

**2.** Corrija o `UPDATE` em `chamados/s2.sql` (no seu editor; no terminal, `nano chamados/s2.sql`) e rode o ensaio de novo. Com a conferência certa, troque o `ROLLBACK` do fim por `COMMIT` e rode uma vez só.

**3.** Confira: `make conferir c=s2` (na Jornada, o botão **Conferir**).

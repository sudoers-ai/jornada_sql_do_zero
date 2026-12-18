# Quem está sem telefone?

**De:** Carla, do Atendimento

> Vou mandar um e-mail para quem não informou o telefone no cadastro, pedindo para
> completar. A consulta em `chamados/j2.sql` devolve zero clientes, mas eu vejo gente
> sem telefone na tela do sistema.

**Está resolvido quando:** a consulta devolve o `nome` e o `email` de todos os clientes que não informaram o telefone.

## Como resolver

**1.** No terminal da disciplina, rode a consulta do chamado e veja o resultado:

```bash
make rodar c=j2
```

**2.** Corrija o filtro em `chamados/j2.sql` (no seu editor; no terminal, `nano chamados/j2.sql`) e rode de novo.

**3.** Confira: `make conferir c=j2` (na Jornada, o botão **Conferir**).

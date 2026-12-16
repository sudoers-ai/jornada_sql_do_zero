**Dica 2: o que está errado.** Comparada com data e hora, `'2026-11-30'` vira o dia 30 à meia-noite
(00:00). O `BETWEEN '2026-11-01' AND '2026-11-30'` para aí e perde o resto do dia 30. Para pegar o mês
inteiro, sem se preocupar com a hora: a partir do dia 1º de novembro (`>=`) e antes do dia 1º de dezembro (`<`).

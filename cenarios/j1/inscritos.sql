-- Chamado j1: a lista da newsletter (o formulário aceita a cidade de qualquer jeito)
CREATE SCHEMA IF NOT EXISTS chamados;
DROP TABLE IF EXISTS chamados.inscritos;
CREATE TABLE chamados.inscritos (
    id_inscrito  integer PRIMARY KEY,
    nome         text NOT NULL,
    email        text NOT NULL,
    cidade       text NOT NULL,
    inscrito_em  date NOT NULL
);
INSERT INTO chamados.inscritos (id_inscrito, nome, email, cidade, inscrito_em) VALUES
  (1, 'Alice Moreira', 'alice.moreira@exemplo.com.br', 'Belo Horizonte', DATE '2026-10-01' + 0),
  (2, 'Bernardo Cunha', 'bernardo.cunha@exemplo.com.br', 'São Paulo', DATE '2026-10-01' + 3),
  (3, 'Cecília Prado', 'cecilia.prado@exemplo.com.br', 'belo horizonte', DATE '2026-10-01' + 6),
  (4, 'Daniel Farias', 'daniel.farias@exemplo.com.br', 'Rio de Janeiro', DATE '2026-10-01' + 9),
  (5, 'Eloá Martins', 'eloa.martins@exemplo.com.br', 'Campinas', DATE '2026-10-01' + 12),
  (6, 'Felipe Arruda', 'felipe.arruda@exemplo.com.br', 'Belo Horizonte ', DATE '2026-10-01' + 15),
  (7, 'Giovana Leite', 'giovana.leite@exemplo.com.br', 'Niterói', DATE '2026-10-01' + 18),
  (8, 'Henrique Sales', 'henrique.sales@exemplo.com.br', 'São Paulo', DATE '2026-10-01' + 21),
  (9, 'Íris Bezerra', 'iris.bezerra@exemplo.com.br', 'Belo Vale', DATE '2026-10-01' + 24),
  (10, 'Joaquim Torres', 'joaquim.torres@exemplo.com.br', 'Rio de Janeiro', DATE '2026-10-01' + 27),
  (11, 'Larissa Melo', 'larissa.melo@exemplo.com.br', 'Belo Horizonte', DATE '2026-10-01' + 30),
  (12, 'Matheus Viana', 'matheus.viana@exemplo.com.br', 'Uberlândia', DATE '2026-10-01' + 33),
  (13, 'Nina Castro', 'nina.castro@exemplo.com.br', 'são paulo', DATE '2026-10-01' + 36),
  (14, 'Otto Ribeiro', 'otto.ribeiro@exemplo.com.br', ' Belo horizonte', DATE '2026-10-01' + 39),
  (15, 'Pietra Lopes', 'pietra.lopes@exemplo.com.br', 'Juiz de Fora', DATE '2026-10-01' + 42),
  (16, 'Rafael Monteiro', 'rafael.monteiro@exemplo.com.br', 'Rio de Janeiro', DATE '2026-10-01' + 45),
  (17, 'Sara Medeiros', 'sara.medeiros@exemplo.com.br', 'Campinas', DATE '2026-10-01' + 48),
  (18, 'Tomás Aguiar', 'tomas.aguiar@exemplo.com.br', 'belo horizonte', DATE '2026-10-01' + 51),
  (19, 'Úrsula Paiva', 'ursula.paiva@exemplo.com.br', 'Nova Lima', DATE '2026-10-01' + 54),
  (20, 'Valentina Rios', 'valentina.rios@exemplo.com.br', 'São Paulo', DATE '2026-10-01' + 57),
  (21, 'Wagner Correia', 'wagner.correia@exemplo.com.br', 'Rio de Janeiro', DATE '2026-10-01' + 0),
  (22, 'Ximena Borges', 'ximena.borges@exemplo.com.br', 'Uberlândia', DATE '2026-10-01' + 3),
  (23, 'Yuri Batista', 'yuri.batista@exemplo.com.br', 'Belo Horizonte ', DATE '2026-10-01' + 6),
  (24, 'Zoe Antunes', 'zoe.antunes@exemplo.com.br', 'Campinas', DATE '2026-10-01' + 9),
  (25, 'Arthur Mendes', 'arthur.mendes@exemplo.com.br', 'Niterói', DATE '2026-10-01' + 12),
  (26, 'Bianca Seixas', 'bianca.seixas@exemplo.com.br', 'São Paulo', DATE '2026-10-01' + 15),
  (27, 'Caetano Frade', 'caetano.frade@exemplo.com.br', 'Juiz de Fora', DATE '2026-10-01' + 18),
  (28, 'Diana Quintela', 'diana.quintela@exemplo.com.br', 'Belo Horizonte', DATE '2026-10-01' + 21),
  (29, 'Enzo Calado', 'enzo.calado@exemplo.com.br', 'Rio de Janeiro', DATE '2026-10-01' + 24),
  (30, 'Flávia Morais', 'flavia.morais@exemplo.com.br', 'São Paulo', DATE '2026-10-01' + 27);

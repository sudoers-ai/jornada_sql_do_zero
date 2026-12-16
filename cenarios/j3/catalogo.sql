-- Chamado j3: o catálogo do fornecedor, carregado da planilha (o preço veio como texto)
CREATE SCHEMA IF NOT EXISTS chamados;
DROP TABLE IF EXISTS chamados.catalogo_fornecedor;
CREATE TABLE chamados.catalogo_fornecedor (
    codigo   text PRIMARY KEY,
    produto  text NOT NULL,
    preco    text NOT NULL
);
INSERT INTO chamados.catalogo_fornecedor (codigo, produto, preco) VALUES
  ('F-101', 'Cadeira gamer', '1299.00'),
  ('F-102', 'Mesa digitalizadora', '489.90'),
  ('F-103', 'Roteador Wi-Fi 6', '649.00'),
  ('F-104', 'SSD 1 TB', '529.90'),
  ('F-105', 'Pen drive 64 GB', '49.90'),
  ('F-106', 'Mouse vertical', '189.90'),
  ('F-107', 'Filtro de linha', '89.90'),
  ('F-108', 'Teclado compacto', '159.00'),
  ('F-109', 'Caixa de som', '99.90'),
  ('F-110', 'Luminária de mesa', '129.90'),
  ('F-111', 'Adaptador Bluetooth', '39.90'),
  ('F-112', 'Carregador USB-C', '119.00');

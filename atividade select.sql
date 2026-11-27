-- apaga o banco se já existir e cria de novo
DROP DATABASE IF EXISTS pizzaria_select;
CREATE DATABASE pizzaria_select;
-- escolhe o banco para usar
USE pizzaria_select;

CREATE TABLE cliente (
  id INT PRIMARY KEY AUTO_INCREMENT,
  nome VARCHAR(100) NOT NULL,
  telefone VARCHAR(20)
);

CREATE TABLE pizza (
  id INT PRIMARY KEY AUTO_INCREMENT,
  sabor VARCHAR(50) NOT NULL,
  tamanho VARCHAR(10),
  preco DECIMAL(6,2)
);

CREATE TABLE pedido (
  id INT PRIMARY KEY AUTO_INCREMENT,
  data_hora DATETIME,
  valor_total DECIMAL(8,2)
);

-- o id não vai: o MySQL cria sozinho
INSERT INTO cliente (nome, telefone) VALUES
  ('Ana Souza', '71911112222'),
  ('Bruno Lima', '71922223333'),
  ('Carla Dias', '71933334444'),
  ('Marta Reis', '71955556666'),
  ('Marcos Paz', '71966667777'),
  ('Paula Rocha', '71977778888');

INSERT INTO pizza (sabor, tamanho, preco) VALUES
  ('Calabresa', 'Grande', 52.00),
  ('Calabresa', 'Pequena', 32.00),
  ('Frango com catupiry', 'Grande', 58.00),
  ('Mussarela', 'Grande', 48.00),
  ('Mussarela', 'Pequena', 29.00),
  ('Portuguesa', 'Grande', 62.00),
  ('Quatro queijos', 'Grande', 66.00),
  ('Chocolate', 'Pequena', 34.00);

INSERT INTO pedido (data_hora, valor_total) VALUES
  ('2026-11-14 19:10:00', 58.00),
  ('2026-11-14 20:05:00', 112.50),
  ('2026-11-15 12:30:00', 48.00),
  ('2026-11-16 21:00:00', 134.90),
  ('2026-11-17 19:00:00', 74.00),
  ('2026-11-18 20:30:00', 52.00),
  ('2026-11-19 19:40:00', 120.00),
  ('2026-11-21 21:15:00', 104.00);

SELECT * FROM cliente;
SELECT * FROM pizza;
SELECT * FROM pedido;

-- 2
SELECT nome, telefone FROM cliente;

-- 3
SELECT * FROM pizza WHERE tamanho = 'Grande';

-- 4
SELECT * FROM pizza WHERE preco > 50;

-- 5
SELECT * FROM pizza WHERE tamanho = 'Grande' AND preco < 60;

-- 6
SELECT * FROM pizza WHERE sabor = 'Calabresa' OR sabor = 'Frango com catupiry';

-- 7
SELECT * FROM cliente WHERE nome LIKE 'M%';

-- 8
SELECT * FROM pizza ORDER BY preco ASC;

-- 9
SELECT * FROM pedido ORDER BY valor_total DESC;

-- 10
SELECT * FROM pedido ORDER BY valor_total DESC LIMIT 3;

-- apaga o banco se já existir e cria de novo
DROP DATABASE IF EXISTS suporte_select;
CREATE DATABASE suporte_select;
-- escolhe o banco para usar
USE suporte_select;

CREATE TABLE funcionario (
  id INT PRIMARY KEY AUTO_INCREMENT,
  nome VARCHAR(100) NOT NULL,
  email VARCHAR(100),
  cargo VARCHAR(50)
);

CREATE TABLE chamado (
  id INT PRIMARY KEY AUTO_INCREMENT,
  descricao TEXT,
  data_abertura DATETIME,
  status VARCHAR(20),
  prioridade VARCHAR(10)
);

-- o id não vai: o MySQL cria sozinho
INSERT INTO funcionario (nome, email, cargo) VALUES
  ('Helena Matos', 'helena@empresa.com', 'Analista'),
  ('Igor Pires', 'igor@empresa.com', 'Gerente'),
  ('Julia Nunes', 'julia@empresa.com', 'Analista'),
  ('Kleber Souza', 'kleber@empresa.com', 'Assistente'),
  ('Larissa Melo', 'larissa@empresa.com', 'Analista'),
  ('Mauro Dias', 'mauro@empresa.com', 'Diretor');

INSERT INTO chamado (descricao, data_abertura, status, prioridade) VALUES
  ('Internet sem conexao', '2026-11-10 09:15:00', 'aberto', 'alta'),
  ('Erro no sistema de vendas', '2026-11-10 10:40:00', 'em andamento', 'alta'),
  ('Impressora nao imprime', '2026-11-11 08:50:00', 'fechado', 'baixa'),
  ('Senha bloqueada', '2026-11-11 14:20:00', 'fechado', 'media'),
  ('Computador lento', '2026-11-12 09:00:00', 'aberto', 'media'),
  ('Internet instavel no setor financeiro', '2026-11-12 15:30:00', 'em andamento', 'alta'),
  ('Monitor sem imagem', '2026-11-16 08:30:00', 'aberto', 'baixa'),
  ('Backup nao concluido', '2026-11-17 17:45:00', 'em andamento', 'alta'),
  ('Email nao envia', '2026-11-18 09:25:00', 'aberto', 'alta'),
  ('Atualizar sistema operacional', '2026-11-19 13:00:00', 'fechado', 'baixa');

SELECT * FROM funcionario;
-- 1
SELECT * FROM chamado;

-- 2
SELECT descricao, status FROM chamado;

-- 3
SELECT * FROM chamado where status = 'aberto';

--





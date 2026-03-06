CREATE TABLE alunos(
	id SERIAL PRIMARY KEY, 
	nome_completo VARCHAR(150) NOT NULL,
	dt_nascimento DATE NOT NULL,
	cpf CHAR(11) UNIQUE ,
	altura NUMERIC(3,2) CHECK (altura>0),
	email VARCHAR(120) NOT NULL,
	peso NUMERIC (5,2) CHECK (peso> 0),
	ativo BOOLEAN		
);

ALTER TABLE alunos RENAME COLUMN dt_nascim_ento TO dt_nascimento; 

INSERT INTO alunos (nome_completo, dt_nascimento, cpf, altura, email, peso, ativo) 
VALUES 
('Arthur Savio',         '2001-04-05', '12345678901', 1.78, 'arthur@email.com', 72.50, TRUE),
('Maria Oliveira',       '1998-09-12', '98765432100', 1.62, 'maria@gmail.com', 58.20, TRUE),
('João Batista',         '1995-02-23', '34567890123', 1.85, 'joao@gmail.com', 80.10, FALSE),
('Fernanda Santos',      '2003-11-02', '56789012345', 1.69, 'fernanda@hotmail.com', 65.30, TRUE),
('Ricardo Almeida',      '1999-01-30', '65432109876', 1.75, 'ricardo@hotmail.com', 90.50, TRUE);

SELECT * FROM alunos;

DROP TABLE alunos;

CREATE TABLE carros(
	id SERIAL PRIMARY KEY,
	placa_carro CHAR(7) UNIQUE,
	ano_fabricacao DATE CHECK (ano_fabricacao > '2020/01/01') ,
	marca VARCHAR(50) NOT NULL,
	preco_venda DECIMAL (15,2) NOT NULL,
	cor VARCHAR(25),
	disponivel_venda BOOLEAN
);

CREATE TABLE cliente(
	id SERIAL PRIMARY KEY,
	cpf CHAR(11) UNIQUE NOT NULL, 
	nome VARCHAR (150) NOT NULL,
	telefone CHAR (11) NOT NULL,
	endereco VARCHAR (150) NOT NULL
	
);

 CREATE TABLE funcionario(
	id SERIAL PRIMARY KEY,
	nome VARCHAR(150),
	matricula CHAR(8) UNIQUE
);

CREATE TABLE venda( 
	id SERIAL PRIMARY KEY,
	data_venda DATE NOT NULL,
	valor_final NUMERIC(15,2),
	id_carro INT REFERENCES carros(id),
	id_cliente INT REFERENCES cliente(id),
	id_funcionario INT REFERENCES funcionario(id)

);

INSERT INTO carros (placa_carro, ano_fabricacao, marca, preco_venda, cor, disponivel_venda )
VALUES 
('PJL-234','2025-01-01','Ferrari', 4000000.99, 'Azul', TRUE ),
('PZX-876','2023-04-01', 'Lamborghini', 201000.09, 'Vermelho', TRUE),
('HNM-721','2025-06-01', 'Lamborghini', 312509.00,'Preto', FALSE),
('LOC-890','2020-09-01', 'Ferrari', 5000000.01,'Amarelo',TRUE),
('AFJ-076','2024-01-01', 'Fusca', 25000.25, 'Azul', TRUE),
('GBV-354','2025-03-01', 'Camaro', 98000.00,'Amarelo',FALSE),
('ZAD-385','2024-01-01', 'Ferrari', 512988.89,'Preto',FALSE),
('ART-999','2021-05-01', 'Lamborghini', 4400912.95,'Verde',TRUE),
('GTY-324','2023-02-01', 'Ferrari', 720000.00,'Roxo',FALSE),
('GRA-666','2025-11-01', 'Camaro', 150800.99,'Azul',TRUE);

SELECT * FROM carros;

INSERT INTO cliente (cpf,nome, telefone,endereco) 
VALUES 
('11111111111', 'Arthur Savio',    '11987654321', 'Rua Alfa, 100'),
('22222222222', 'Raimundo',        '11998765432', 'Rua Kappa, 200'),
('33333333333', 'Eduardo',         '11976543210', 'Rua Beta, 300'),
('44444444444', 'Warlen',          '11965432109', 'Rua Sigma, 400'),
('55555555555', 'Pedro',           '11954321098', 'Rua Omega, 500'),
('66666666666', 'Mariana Costa',   '21912345678', 'Av Central, 101'),
('77777777777', 'João Mendes',     '31923456789', 'Rua das Laranjeiras, 202'),
('88888888888', 'Fernanda Lima',   '41934567890', 'Av Paulista, 303'),
('99999999999', 'Ricardo Teixeira','51945678901', 'Alameda Azul, 404'),
('10101010101', 'Camila Rocha',    '61956789012', 'Rua das Palmeiras, 505');

INSERT INTO funcionario (nome, matricula) VALUES
('Luiz Felipe', 'FUNC0001'),
('Carolina Dias', 'FUNC0002'),
('Marcelo Sousa', 'FUNC0003'),
('Sabrina Costa', 'FUNC0004'),
('Roberto Almeida', 'FUNC0005');

INSERT INTO venda (data_venda, valor_final, id_carro, id_cliente, id_funcionario) VALUES
('2025-01-10', 4000000.99,  1, 1, 1),
('2025-02-15', 201000.09,   2, 2, 2),
('2025-03-05', 312509.00,   3, 3, 3),
('2025-04-22', 5000000.01,  4, 4, 4),
('2025-05-30', 25000.25,    5, 5, 5);




	

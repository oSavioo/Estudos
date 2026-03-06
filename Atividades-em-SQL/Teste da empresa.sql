CREATE TABLE Empresa(
	nome VARCHAR(50),
	localizacao VARCHAR (70),
	cep CHAR(9),
	cnpj CHAR(14) PRIMARY KEY,
	data_fundacao DATE 
);

CREATE TABLE funcionario_cargo(
	id_fc SERIAL PRIMARY KEY,
	id_funcionario INT REFERENCES funcionario(id_funcionario),
	id_cargo INT REFERENCES cargo(id_cargo)
);

CREATE TABLE auditoria(
	id_auditoria SERIAL PRIMARY KEY,
	tabela_afetada VARCHAR(50),
	operacao VARCHAR(10),
	data_hora TIMESTAMP DEFAULT NOW(),
	usuario VARCHAR (100),
	registro_antigo JSONB,
	registro_novo JSONB
);

CREATE TABLE funcionario(
	nome VARCHAR(150) NOT NULL,
	id_funcionario SERIAL PRIMARY KEY,
	cpf_funcionario CHAR(11) UNIQUE,
	dt_nascimento DATE NOT NULL,	
	departamento_id INT REFERENCES departamento(id_departamento),
	email VARCHAR(150),
	telefone CHAR(11) UNIQUE,
	salario NUMERIC(10,2) NOT NULL
);

CREATE TABLE departamento(
	id_departamento SERIAL PRIMARY KEY,
	nome_departamento VARCHAR (80)
	);

CREATE TABLE cargo(
	id_cargo SERIAL PRIMARY KEY,
	nome_cargo VARCHAR (60),
	nivel VARCHAR(36)
);

CREATE TABLE cargo_departamento(
	id_cd SERIAL PRIMARY KEY,
	id_departamento INT REFERENCES departamento(id_departamento),
	id_cargo INT REFERENCES cargo(id_cargo)
);

ALTER TABLE funcionario	
	ADD COLUMN usuario_criacao VARCHAR (80);



--- Criando a trigger para ver qual usuario está fazendo os inserts de algo
CREATE TRIGGER set_usuario_criacao
BEFORE INSERT ON funcionario
FOR EACH ROW 
EXECUTE FUNCTION trg_set_usuario();


--- Criando a function da trigger dos usuarios dos inserts 
CREATE OR REPLACE FUNCTION trg_set_usuario()
RETURNS TRIGGER AS $$ 
BEGIN
	NEW.usuario_criacao	:= current_user;
	RETURN NEW;
END;
$$ LANGUAGE plpgsql;


/*---- Criando a trigger para a verificação de salarios dos funcionarios  -------
  ---- nenhum pode receber abaixo de 800 reais e nem acima de 50000 reais ------*/

CREATE TRIGGER validar_salario_funcionario
BEFORE 	INSERT OR UPDATE ON funcionario
FOR EACH ROW
EXECUTE FUNCTION trg_validar_salario();

--- Criando a function da trigger para a verificação dos salarios

CREATE OR REPLACE FUNCTION trg_validar_salario()
RETURNS TRIGGER AS $$
BEGIN
    IF NEW.salario < 800 OR NEW.salario > 50000 THEN
        RAISE EXCEPTION 'Salário inválido! Deve estar entre R$ 800,00 e R$ 50.000,00';
    END IF;

RETURN NEW;
END;
$$ LANGUAGE plpgsql;


--- Criando a function da auditoria para saber quem fez a alterações no sistema

CREATE OR REPLACE FUNCTION trg_auditoria_geral()
RETURNS TRIGGER AS $$
BEGIN
	INSERT INTO auditoria (tabela_afetada, operacao, usuario, registro_antigo, registro_novo)
	VALUES (
		TG_TABLE_NAME,
		TG_OP,
		CURRENT_USER,
		row_to_json(OLD),
		row_to_json(NEW)
	);
RETURN NEW;
END;
$$ LANGUAGE plpgsql;

--- Criando a trigger para a tabela de funcionarios

CREATE TRIGGER aud_funcionarios
AFTER INSERT OR UPDATE OR DELETE ON funcionario
FOR EACH ROW
EXECUTE FUNCTION trg_auditoria_geral();

--- Criando a trigger para a tabela cargo 

CREATE TRIGGER aud_cargo
AFTER INSERT OR UPDATE OR DELETE ON cargo
FOR EACH ROW 
EXECUTE FUNCTION trg_auditoria_geral();

--- Criando a trigger para a tabela departamento 

CREATE TRIGGER aud_departamento 
AFTER INSERT OR UPDATE OR DELETE ON departamento
FOR EACH ROW 
EXECUTE FUNCTION trg_auditoria_geral();

/*--------------- Criando a stored procedure--------*/

CREATE OR REPLACE PROCEDURE calcular_metricas(
    operacao TEXT,
    id_alvo INT DEFAULT NULL 
)
LANGUAGE plpgsql
AS $$ 
DECLARE
    resultado NUMERIC(10,2);
BEGIN

    -- Média salarial da empresa
    IF operacao = 'empresa' THEN 
        SELECT AVG(salario)
        INTO resultado
        FROM funcionario;
        
        RAISE NOTICE 'Média salarial da empresa é: R$ %', resultado;
        RETURN; 
    END IF;

    -- Média salarial de um funcionário
    IF operacao = 'funcionario' THEN 
        SELECT AVG(salario)
        INTO resultado 
        FROM funcionario
        WHERE id_funcionario = id_alvo;

        RAISE NOTICE 'Média salarial do funcionário % é: R$ %', id_alvo, resultado;
        RETURN;
    END IF;

    -- Média salarial de um departamento 
    IF operacao = 'departamento' THEN
        SELECT AVG(salario)
        INTO resultado 
        FROM funcionario
        WHERE departamento_id = id_alvo;

        RAISE NOTICE 'Média salarial do departamento % é: R$ %', id_alvo, resultado;
        RETURN;
    END IF;

    -- Caso haja uma entrada inválida
    RAISE EXCEPTION 'Entrada inválida! Use "empresa", "funcionario" ou "departamento".';
END;
$$;



/* ---- Stored para o rejuste de salario caso seja promovidO ---- */
CREATE OR REPLACE PROCEDURE promover_funcionario(
    p_id_funcionario INT,
    p_percentual NUMERIC DEFAULT 20
)
LANGUAGE plpgsql
AS $$
DECLARE
    salario_atual NUMERIC(10,2);
    salario_novo NUMERIC(10,2);
BEGIN
    -- Obter salario atual
    SELECT salario
    INTO salario_atual
    FROM funcionario
    WHERE id_funcionario = p_id_funcionario;

    -- Caso o funcionario nao exista
    IF NOT FOUND THEN
        RAISE EXCEPTION E'Funcionario % nao encontrado!', p_id_funcionario;
    END IF;

    -- Calcular novo salario
    salario_novo := salario_atual * (1 + (p_percentual / 100));

    -- Mensagem segura: concatenamos '%' ao percentual para evitar placeholders extras
    RAISE NOTICE
        'Promocao: salario antigo = R$ %, aumento = %, novo salario = R$ %',
        salario_atual,
        (p_percentual::text || '%'),
        salario_novo;

    -- Atualizar salario no banco
    UPDATE funcionario
    SET salario = salario_novo
    WHERE id_funcionario = p_id_funcionario;

    RAISE NOTICE 'Salario do funcionario % atualizado com sucesso.', p_id_funcionario;
END;
$$;


/* VAMOS COMEÇAR A FAZER OS INSERTS, OS INSERTS SERÃO ADICIONADOS DE FORMA ALEATÓRIA, PORÉM ANTES VAMOS DESABILITAR
	AS TRIGGERS TEMPORARIAMENTE PARA NÃO GERAR MUITOS REGISTROS */

	ALTER TABLE funcionario DISABLE TRIGGER ALL; -- Disabilitar as triggers 

	ALTER TABLE funcionario ENABLE TRIGGER ALL; -- Habilitar as triggers


-- EFETUANDO AS INSERÇÕES!!!

INSERT INTO departamento (nome_departamento)
VALUES
 ('TI'),
 ('Financeiro'),
 ('Recursos Humanos'),
 ('Marketing'),
 ('Logística');


---INSERINDO FUNCIONARIOS DE FOMRA ALEATORIA 

-- INSERINDO OS NOMES ALEATORIOS
CREATE OR REPLACE FUNCTION gerar_nome_aleatorio()
RETURNS TEXT
LANGUAGE plpgsql
AS $$
DECLARE
    tamanho INT := 5 + floor(random() * 8);  -- entre 5 e 12 letras
    texto TEXT := '';
    i INT;
BEGIN
    FOR i IN 1..tamanho LOOP
        texto := texto || chr(97 + floor(random() * 26)::int);
    END LOOP;

    RETURN texto;
END;
$$;


-- FUNÇÃO PARA OS E-MAILS
CREATE OR REPLACE FUNCTION gerar_email(nome TEXT)
RETURNS TEXT
LANGUAGE plpgsql
AS $$
BEGIN
    RETURN lower(nome) || '@empresa.com';
END;
$$;

-- FUNÇÃO PARA CRIAR CPF 

CREATE OR REPLACE FUNCTION gerar_cpf_valido()
RETURNS CHAR(11)
LANGUAGE plpgsql
AS $$
DECLARE
    n1 INT := floor(random() * 9);
    n2 INT := floor(random() * 9);
    n3 INT := floor(random() * 9);
    n4 INT := floor(random() * 9);
    n5 INT := floor(random() * 9);
    n6 INT := floor(random() * 9);
    n7 INT := floor(random() * 9);
    n8 INT := floor(random() * 9);
    n9 INT := floor(random() * 9);
    d1 INT;
    d2 INT;
    cpf CHAR(11);
BEGIN
    d1 := ((n1*10)+(n2*9)+(n3*8)+(n4*7)+(n5*6)+(n6*5)+(n7*4)+(n8*3)+(n9*2));
    d1 := (d1 * 10) % 11;
    IF d1 = 10 THEN d1 := 0; END IF;

    d2 := ((n1*11)+(n2*10)+(n3*9)+(n4*8)+(n5*7)+(n6*6)+(n7*5)+(n8*4)+(n9*3)+(d1*2));
    d2 := (d2 * 10) % 11;
    IF d2 = 10 THEN d2 := 0; END IF;

    cpf := CONCAT(n1,n2,n3,n4,n5,n6,n7,n8,n9,d1,d2);
    RETURN cpf;
END;
$$;

-- INSERT DOS FUNCIONARIOS

INSERT INTO funcionario (
    nome,
    dt_nascimento,
    departamento_id,
    email,
    telefone,
    salario
)
SELECT
    nome_aleatorio,

    date '1970-01-01' + (random() * 12000)::int AS dt_nascimento,

    (1 + trunc(random()*5))::int AS departamento_id,

    lower(nome_aleatorio || '@empresa.com') AS email,

    -- TELEFONE 100% ÚNICO
    lpad(nextval('seq_telefone')::text, 11, '0') AS telefone,

    ROUND((800 + random() * (50000 - 800))::NUMERIC, 2) AS salario

FROM (
    SELECT gerar_nome_aleatorio() AS nome_aleatorio
    FROM generate_series(1, 500000)
) AS base;






SELECT * FROM funcionario;
SELECT * FROM departamento;

TRUNCATE TABLE 
    auditoria,
    funcionario_cargo,
    cargo_departamento,
    funcionario,
    cargo,
    departamento,
    empresa
RESTART IDENTITY CASCADE;



	
CREATE VIEW vw_media_salarial_departamento AS
SELECT 
    d.nome_departamento,
    AVG(f.salario) AS media
FROM funcionario f
JOIN departamento d ON f.departamento_id = d.id_departamento
GROUP BY d.nome_departamento;


CREATE VIEW vw_acima_media AS
SELECT f.*
FROM funcionario f
JOIN (
   SELECT departamento_id, AVG(salario) AS media_dep
   FROM funcionario
   GROUP BY departamento_id
) m ON f.departamento_id = m.departamento_id
WHERE f.salario > m.media_dep;


SELECT * FROM vw_media_salarial_departamento;
SELECT * FROM vw_acima_media;

CREATE SEQUENCE seq_cpf_funcionario
    START 10000000000
    INCREMENT 1
    MINVALUE 10000000000
    MAXVALUE 99999999999
    CACHE 1000;

	CREATE SEQUENCE seq_telefone
    START 10000000000
    INCREMENT 1
    MINVALUE 10000000000
    MAXVALUE 99999999999
    CACHE 1000;


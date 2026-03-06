CREATE TABLE alunos(
	id SERIAL PRIMARY KEY,
	matricula_aluno CHAR(8) UNIQUE,
	nome VARCHAR(150) NOT NULL,
	dt_nascimento DATE NOT NULL
	
);

DROP TABLE alunos;

CREATE TABLE professor(
	id SERIAL PRIMARY KEY,
	nome VARCHAR(150) NOT NULL
);

CREATE TABLE notas( 
	id SERIAL PRIMARY KEY,
	id_alunos INT REFERENCES alunos(id),
	id_professor INT REFERENCES professor(id),
	id_materia INT REFERENCES materia(id),
	media NUMERIC (3,2) NOT NULL
	);

	CREATE TABLE materia (
	id SERIAL PRIMARY KEY, 
	nome VARCHAR(75)
	);

	DROP TABLE MATERIAS;

INSERT INTO alunos (matricula_aluno, nome, dt_nascimento)
VALUES
('00000001', 'Arthur Savio', '2005-03-15'),
('00000002', 'Raimundo Silva', '2004-11-02'),
('00000003', 'Eduardo Martins', '2006-07-28'),
('00000004', 'Warlen Costa', '2005-01-20'),
('00000005', 'Pedro Henrique', '2004-05-11'),
('00000006', 'Laura Gomes', '2005-09-09'),
('00000007', 'Mariana Rocha', '2006-02-14'),
('00000008', 'Carlos Alberto', '2005-12-23'),
('00000009', 'Fernanda Dias', '2004-08-30'),
('00000010', 'Isabela Monteiro', '2006-04-05');

INSERT INTO professor(nome) 
VALUES('Arnaldo'), ('Breno'), ('Edukof'), ('Rezende');

UPDATE professor
SET nome = CASE id
    WHEN 1 THEN 'João Pereira'
    WHEN 2 THEN 'Ana Beatriz'
    WHEN 3 THEN 'Carlos Lima'
    WHEN 4 THEN 'Fernanda Torres'
END;


SELECT * FROM materia;
SELECT * FROM professor;

INSERT INTO notas (id_materia, id_alunos, id_professor, media)
VALUES
-- Professor 1 - Matemática
('Matematica', 1, 1, 8.5),
('Matematica', 2, 1, 6.8),
('Matematica', 3, 1, 7.9),
('Matematica', 4, 1, 5.4),
('Matematica', 5, 1, 8.7),

-- Professor 2 - História
('História', 1, 2, 7.0),
('História', 4, 2, 6.9),
('História', 7, 2, 6.4),
('História', 10, 2, 9.3),

-- Professor 3 - Português
('Português', 2, 3, 8.2),
('Português', 5, 3, 8.6),
('Português', 8, 3, 7.9),

-- Professor 4 - Ciências
('Ciências', 3, 4, 9.0),
('Ciências', 6, 4, 8.7),
('Ciências', 9, 4, 7.5);

INSERT INTO materia (nome)
VALUES 
('Matemática'),
('Português'),
('História'),
('Geografia'),
('Ciências');

INSERT INTO notas (id_alunos, id_professor, id_materia, media)
VALUES
(1, 1, 1, 8.7),  
(2, 2, 2, 9.1), 
(3, 3, 3, 7.5),  
(4, 4, 4, 8.0),  
(5, 1, 5, 9.8);  

SELECT media FROM notas;

SELECT nome 

------ Media dos Alunos 
SELECT alunos.nome AS aluno,
	ROUND(AVG (notas.media), 2) AS media_final
	FROM NOTAS 
	JOIN alunos ON notas.id_alunos = alunos.id
	GROUP BY alunos.nome
	HAVING AVG (notas.media) > 6
	ORDER BY media_final ASC;

----  Professor por materia 
SELECT 
	professor.nome AS professor,
	materia.nome AS materia
	FROM professor
	JOIN notas ON professor.id = notas.id_professor
	JOIN materia ON notas.id_materia = materia.id
	GROUP BY professor.nome, materia.nome;


--------- TRIGGER garantindo que não haja um insert de nota abaixo de 0 e nem acima de 10
CREATE OR REPLACE FUNCTION validar_media()
RETURNS TRIGGER AS $$
BEGIN
    IF NEW.media < 0 OR NEW.media > 10 THEN
        RAISE EXCEPTION 'A média deve estar entre 0 e 10.';
    END IF;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_validar_media
BEFORE INSERT OR UPDATE ON notas
FOR EACH ROW EXECUTE FUNCTION validar_media();


----- Criando a view para alunos que tem uma média abaixo de 6, facilitando pra ver quem reprovou 

CREATE OR REPLACE VIEW vw_reprovados AS
SELECT 
    alunos.nome AS aluno,
    ROUND(AVG(notas.media), 2) AS media_final
FROM notas
JOIN alunos ON alunos.id = notas.id_alunos
GROUP BY alunos.nome
HAVING AVG(notas.media) < 6;

SELECT * FROM vw_reprovados;


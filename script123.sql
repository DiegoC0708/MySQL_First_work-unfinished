CREATE DATABASE escola;
USE escola;
-- Tabela dealunos
CREATE TABLE alunos (
	id_aluno INT PRIMARY KEY,
	nome VARCHAR(100),
	data_nascimento DATE,
	email VARCHAR(100)
);
SELECT * FROM alunos;

-- Tabela de cursos
CREATE TABLE cursos (
	id_curso INT PRIMARY KEY,
	nome_curso VARCHAR(100),
	carga_horaria INT
);
-- Visualizar
SELECT * FROM cursos;

-- Tabela de matriculas
CREATE TABLE matriculas (
	id_matriculas INT PRIMARY KEY,
	id_aluno INT,
	id_curso INT,
	data_matricula DATE,
	FOREIGN KEY (id_aluno) REFERENCES alunos(id_aluno),
	FOREIGN KEY (id_curso) REFERENCES cursos(id_curso)
    );
SELECT * FROM matriculas;

ALTER TABLE alunos ADD telefone VARCHAR(20);

ALTER TABLE CURSOS ALTER COLUMN carga_horaria TYPE SMALLINT;

-- Apagar Tabelas
DROP TABLE cursos;
DROP TABLE matriculas;
DROP TABLE alunos;

-- Inserir alunos
INSERT INTO alunos (id_aluno, nome, data_nascimento,email, telefone)
VALUES
(1, 'Ana Souza','2000-05-10','ana@email.com','11999990000'),
(2,'Carlos Lima','1999-11-22','carlos@email.com','11988887777');

-- Inserir cursos
INSERT INTO cursos(id_curso, nome_curso, carga_horaria)
VALUES
(101,'Lógica de Programação', 60),
(102,'Banco de Dados', 80);

-- Inserir matriculas
INSERT INTO matriculas (id_matriculas, id_aluno, id_curso, data_matricula)
VALUES
(1001, 1, 101, '2024-03-10'),
(1002, 2, 102, '2024-03-12');

UPDATE alunos SET telefone = '11911115555' WHERE id_aluno = 2;

DELETE FROM cursos WHERE nome_curso = 'Lógica de Programação'; 
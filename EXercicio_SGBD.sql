
drop database Gestao_AcademicaDB
drop table if exists Curso;
drop table if exists Aluno;
drop table if exists Disciplina;
drop table if exists Inscricao;

Create database Gestao_AcademicaDB
use Gestao_AcademicaDB

create table Curso (
Id_Curso  INT PRIMARY KEY IDENTITY (1,1) not null,
Nome_Curso varchar (100) not null,
DuracaoAnos varchar (50),
CreditosTotais DECIMAL(10, 2)
);

Create table Aluno (
Id_Aluno INT PRIMARY KEY IDENTITY (1,1) not null,
Nome Varchar (100) not null,
DataNasci date  not null,
Telefone varchar (20) UNIQUE not null,
Email Varchar (250) UNIQUE,
Cedula numeric UNIQUE,
nota decimal,
Id_Curso int,
FOREIGN KEY (Id_Curso) REFERENCES Curso(Id_Curso)
);

Create table Disciplina(
Id_Disciplina INT PRIMARY KEY IDENTITY (1,1),
Nome_Disciplina Varchar (100) not null,
Credito DECIMAL(10, 2) not null,
Id_Curso int not null,
FOREIGN KEY (Id_Curso) REFERENCES Curso(Id_Curso)
);

Create table Inscricao (
Id_Inscricao INT PRIMARY KEY IDENTITY (1,1) not null,
Id_Aluno int not null,
Id_Disciplina  int not null,
FOREIGN KEY (Id_Aluno) REFERENCES Aluno(Id_Aluno),
FOREIGN KEY (Id_Disciplina) REFERENCES Disciplina (Id_Disciplina)
);
----- Consultas de Tabelas -----------------

select *from Aluno;
select *from Disciplina;
select *from Curso;
select *from Inscricao;

-------- INSERÇÃO DE CURSOS---------------
INSERT INTO Curso (Nome_Curso, DuracaoAnos, CreditosTotais)
VALUES 
('Engenharia Informática', '4 anos', 240.00),
('Engenharia Civil', '5 anos', 300.00),
('Gestão de Empresas', '4 anos', 240.00);


-------- INSERÇÃO DOS ALUNOS ---------------
INSERT INTO Aluno (Nome, DataNasci, Telefone, Email, Cedula, Nota, Id_Curso)
VALUES
('Jeremias Manuel', '1995-05-10', '930401521', 'jeremiasmanuel@gmail.com', 121212, 15.5, 1),
('Bruno Costa', '2001-08-15', '923376311', 'bruno@gmail.com', 1002134, 13.0, 2),
('Nguinamau Vita', '2000-03-22', '923212122', 'nguinamauvita@gmail.com', 201341, 17.2, 1),
('Lukombo David', '2003-11-05', '923090876', 'lukombo@gmail.com', 202409, 08, 3),
('Antonio Lopes Tamba', '1991-01-19', '920321232', 'antoniotamba@gmail.com', 112345, 14.6, 3),
('Fernanda Lopes', '2001-07-30', '923000006', 'fernanda@gmail.com', 908732, 09, 2),
('Gustavo Alves', '1999-09-12', '930431221', 'gustavo@gmail.com', 234567, 11.5, 2),
('Helena Dias', '2002-12-25', '923213446', 'helena@gmail.com', 102190, 18.0, 3),
('Eng. Moyo', '2003-04-18', '921321234', 'mayo@gmail.com', 456521, 04.7, 3),
('Juliana Sousa', '2001-06-09', '92134567', 'juliana@gmail.com', 213489, 02.0, 2);

-------- INSERÇÃO DAS DISCIPLINAS ---------------
INSERT INTO Disciplina (Nome_Disciplina, Credito, Id_Curso)
VALUES
('Programação I', 5.00, 1),
('Programação II', 5.00, 1),
('Base de Dados', 4.00, 1),
('Redes de Computadores', 4.00, 1),
('Sistemas Operativos', 4.00, 1),

('Matemática Aplicada', 5.00, 2),
('Física Geral', 4.00, 2),
('Resistência dos Materiais', 5.00, 2),
('Topografia', 4.00, 2),
('Hidráulica', 4.00, 2),

('Introdução à Gestão', 4.00, 3),
('Contabilidade Geral', 5.00, 3),
('Economia I', 4.00, 3),
('Marketing', 4.00, 3),
('Gestão Financeira', 5.00, 3);

----- Inserçcao de Inscriçoes
INSERT INTO Inscricao (Id_Aluno, Id_Disciplina)
VALUES
(1,1),
(1,2),
(1,3);
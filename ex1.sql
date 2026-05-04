--ex1
CREATE PROCEDURE student_grade_points
    @conceito VARCHAR(2) -- Parâmetro de entrada (ex: 'A', 'B+')
AS
BEGIN
    SELECT 
        s.name AS Nome_Estudante,
        s.dept_name AS Dept_Estudante,
        c.title AS Titulo_Curso,
        c.dept_name AS Dept_Curso,
        t.semester AS Semestre,
        t.year AS Ano,
        t.grade AS Pontuacao_Alfanumerica, -- O conceito (A, B)
        gp.points AS Pontuacao_Numerica    -- O valor (4.0, 3.0)
    FROM student s
    JOIN takes t ON s.ID = t.ID
    JOIN section sec ON t.course_id = sec.course_id 
        AND t.sec_id = sec.sec_id 
        AND t.semester = sec.semester 
        AND t.year = sec.year
    JOIN course c ON sec.course_id = c.course_id
    LEFT JOIN grade_points gp ON t.grade = gp.grade -- Assumindo que você tem a tabela/view grade_points
    WHERE t.grade = @conceito;
END;

--ex2
GO
CREATE FUNCTION return_instructor_location (@nome_instrutor VARCHAR(50))
RETURNS TABLE
AS
RETURN (
    SELECT 
        i.name AS Nome_Instrutor,
        c.title AS Curso_Ministrado,
        t.semester AS Semestre,
        t.year AS Ano,
        sec.building AS Predio,
        sec.room_number AS Numero_Sala
    FROM instructor i
    JOIN teaches t ON i.ID = t.ID
    JOIN section sec ON t.course_id = sec.course_id 
        AND t.sec_id = sec.sec_id 
        AND t.semester = sec.semester 
        AND t.year = sec.year
    JOIN course c ON sec.course_id = c.course_id
    WHERE i.name = @nome_instrutor
);
GO

SELECT * FROM dbo.return_instructor_location('Gustafsson');
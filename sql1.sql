/*questao 1*/

select instructor.ID, instructor.name , count(teaches.sec_id) as 'number of sections' 
from instructor LEFT JOIN teaches on instructor.id = teaches.ID
GROUP BY instructor.ID,  instructor.name;

/*questao 2*/

select instructor.ID, instructor.name , (select count(teaches.sec_id) from teaches where instructor.ID = teaches.ID) as 'number of sections'
from instructor
GROUP BY instructor.ID,  instructor.name;

/*questao 3 */
select teaches.course_id, teaches.sec_id, teaches.ID, teaches.semester, teaches.[year], ISNULL(instructor.name, '-') AS 'name'
from teaches RIGHT JOIN instructor on teaches.ID = instructor.ID
where teaches.semester = 'Spring' and teaches.[year] = 2010
ORDER BY teaches.course_id;

/*questao 4*/

SELECT 
    s.ID,
    s.name,
    c.title,
    c.dept_name,
    t.grade,
    gp.points,
    c.credits,
    (c.credits * gp.points) AS [Pontos totais]
FROM student s
LEFT JOIN takes t 
    ON s.ID = t.ID
LEFT JOIN course c 
    ON t.course_id = c.course_id
LEFT JOIN grade_points gp 
    ON t.grade = gp.grade
WHERE t.grade IS NOT NULL
ORDER BY s.ID;

/*questao 5*/

CREATE VIEW coeficiente_rendimento AS
SELECT 
    s.ID,
    s.name,
    c.title,
    c.dept_name,
    t.grade,
    gp.points,
    c.credits,
    (c.credits * gp.points) AS [Pontos totais]
FROM student s
LEFT JOIN takes t 
    ON s.ID = t.ID
LEFT JOIN course c 
    ON t.course_id = c.course_id
LEFT JOIN grade_points gp 
    ON t.grade = gp.grade
WHERE t.grade IS NOT NULL;
GO
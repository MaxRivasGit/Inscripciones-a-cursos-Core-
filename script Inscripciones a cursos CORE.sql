USE InscrpicionesACursos;

INSERT INTO estudiantes(nombre, edad)
VALUES
('Mauricio', 22),
('Carlos', 23),
('Paula', 25),
('Estefani', 20),
('Evelynn', 22),
('Emilia', 23);

SELECT * FROM estudiantes;

INSERT INTO cursos(nombre, duracion)
VALUES
('Excel Basico', '2 Semanas'),
('Excel Avanzado', '3 Semanas'),
('HTML y CSS', '2 Semanas'),
('JavaScript', '2 Semanas'),
('Java y Spring', '4 Semanas');

SELECT * FROM cursos;

INSERT INTO inscripciones(estudiantes_idestudiantes, cursos_idcursos)
VALUES
(1, 3),
(1, 2),
(2, 1),
(3, 2),
(3, 4),
(4, 4),
(4, 5),
(5, 4),
(5, 5);

SELECT 
    e.idestudiantes AS ID_estudiante,
    e.nombre AS Estudiante,
    e.edad AS Edad,
    c.nombre AS Curso
FROM inscripciones i
JOIN estudiantes e ON e.idestudiantes = i.estudiantes_idestudiantes
JOIN cursos c ON c.idcursos = i.cursos_idcursos
ORDER BY e.nombre DESC;

SELECT 
    e.idestudiantes AS ID_estudiante,
    e.nombre AS Estudiante,
    e.edad AS Edad,
    c.nombre AS Curso
FROM inscripciones i
JOIN estudiantes e ON e.idestudiantes = i.estudiantes_idestudiantes
JOIN cursos c ON c.idcursos = i.cursos_idcursos
WHERE c.nombre = 'Java y Spring';

SELECT 
    e.idestudiantes AS ID_estudiante,
    e.nombre AS Estudiante,
    e.edad AS Edad,
    c.nombre AS Curso
FROM inscripciones i
JOIN estudiantes e ON e.idestudiantes = i.estudiantes_idestudiantes
JOIN cursos c ON c.idcursos = i.cursos_idcursos
WHERE e.nombre = 'Carlos';

SELECT 
    c.idcursos AS ID_Curso,
    c.nombre AS Curso,
    COUNT(i.estudiantes_idestudiantes) AS Cantidad_Estudiantes
FROM cursos c
JOIN inscripciones i ON c.idcursos = i.cursos_idcursos
GROUP BY c.idcursos, c.nombre
ORDER BY Cantidad_Estudiantes DESC;

SELECT 
    e.idestudiantes AS ID_estudiante,
    e.nombre,
    COUNT(i.cursos_idcursos) AS Cursos_Estudiante
FROM estudiantes e
LEFT JOIN inscripciones i ON e.idestudiantes = i.estudiantes_idestudiantes
GROUP BY e.idestudiantes, e.nombre
ORDER BY Cursos_Estudiante ASC;  




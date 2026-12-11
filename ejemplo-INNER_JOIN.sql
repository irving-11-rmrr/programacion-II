-- Consulta 1: Lista completa de alumnos con el nombre de su carrera
SELECT
    alumnos.id_alumno,
    alumnos.Nombre,
    alumnos.Apellido_p,
    carrera.Nombre AS Nombre_Carrera
FROM alumnos
INNER JOIN carrera
ON alumnos.id_carrera = carrera.id_carrera;

-- Consulta 2: Unicamente nombre del alumno y carrera asignada
SELECT
    alumnos.Nombre,
    carrera.Nombre AS Carrera
FROM alumnos
INNER JOIN carrera
ON alumnos.id_carrera = carrera.id_carrera;
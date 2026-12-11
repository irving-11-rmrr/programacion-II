-- Consulta 1: Todos los alumnos y su carrera (si tienen)
SELECT
    alumnos.id_alumno,
    alumnos.Nombre,
    alumnos.Apellido_p,
    carrera.Nombre AS Nombre_Carrera
FROM alumnos
LEFT JOIN carrera
ON alumnos.id_carrera = carrera.id_carrera;

-- Consulta 2: Alumnos con o sin carrera asignada
SELECT
    alumnos.id_alumno,
    alumnos.Nombre,
    carrera.Nombre AS Carrera
FROM alumnos
LEFT JOIN carrera
ON alumnos.id_carrera = carrera.id_carrera;

-- Consulta 3: Conteo de alumnos inscritos por cada carrera
SELECT
    carrera.id_carrera,
    carrera.Nombre AS Carrera,
    COUNT(alumnos.id_alumno) AS Total_Alumnos
FROM carrera
LEFT JOIN alumnos
ON carrera.id_carrera = alumnos.id_carrera
GROUP BY carrera.id_carrera, carrera.Nombre;
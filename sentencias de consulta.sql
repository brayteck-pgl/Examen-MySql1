USE MediSistema;

/*-- 1. Número de pacientes atendidos por cada médico
SELECT m.nombre, COUNT(p.id_paciente) AS total_pacientes
FROM medico as m
LEFT JOIN paciente as p ON p.id_medico = m.id_medico
GROUP BY m.id_medico, m.nombre;

-- 2 Total de días de vacaciones planificadas y disfrutadas por cada empleado
SELECT e.nombre,
       SUM(CASE WHEN v.estado = "PLANIFICADA" THEN DATEDIFF(v.fecha_fin, v.fecha_inicio) + 1 ELSE 0 END) AS dias_planificados,
       SUM(CASE WHEN v.estado = "DISFRUTADA" THEN DATEDIFF(v.fecha_fin, v.fecha_inicio) + 1 ELSE 0 END) AS dias_disfrutados
FROM empleado as e
LEFT JOIN vacacion_empleado as v ON v.id_empleado = e.id_empleado
GROUP BY e.id_empleado, e.nombre;

-- 3. Médicos con mayor cantidad de horas de consulta en la semana
SELECT m.nombre, SUM(HOUR(h.hora_fin) - HOUR(h.hora_inicio)) AS horas_semana
FROM medico as m
JOIN horario as h ON h.id_medico = m.id_medico
GROUP BY m.id_medico, m.nombre
ORDER BY horas_semana DESC;

-- 4. Número de sustituciones realizadas por cada médico sustituto
SELECT m.nombre, COUNT(*) AS total_sustituciones
FROM sustitucion s
JOIN medico m ON m.id_medico = s.id_sustituto
GROUP BY m.id_medico, m.nombre;

-- 5. Número de médicos que están actualmente en sustitución
SELECT COUNT(DISTINCT id_sustituido) AS medicos_en_sustitucion
FROM sustitucion
WHERE fecha_inicio <= CURDATE()
  AND (fecha_fin IS NULL OR fecha_fin >= CURDATE());

-- 6. Horas totales de consulta por médico por día de la semana
SELECT m.nombre, h.dia, SUM(HOUR(h.hora_fin) - HOUR(h.hora_inicio)) AS horas
FROM medico as m
JOIN horario h ON h.id_medico = m.id_medico
GROUP BY m.id_medico, m.nombre, h.dia;*/

/*-- 7. Médico con mayor cantidad de pacientes asignados
SELECT m.nombre, COUNT(p.id_paciente) AS total_pacientes
FROM medico as m
JOIN paciente as p ON p.id_medico = m.id_medico
GROUP BY m.id_medico, m.nombre
ORDER BY total_pacientes DESC
LIMIT 1;

-- 8. Empleados con más de 10 días de vacaciones disfrutadas
SELECT e.nombre, SUM(DATEDIFF(v.fecha_fin, v.fecha_inicio) + 1) AS dias_disfrutados
FROM empleado as e
JOIN vacacion_empleado v ON v.id_empleado = e.id_empleado
WHERE v.estado = "DISFRUTADA"
GROUP BY e.id_empleado, e.nombre
HAVING dias_disfrutados > 10;

-- 9. Médicos que actualmente están realizando una sustitución
SELECT m.nombre AS sustituto, s.fecha_inicio
FROM sustitucion as s
JOIN medico m ON m.id_medico = s.id_sustituto
WHERE s.fecha_inicio <= CURDATE()
  AND (s.fecha_fin IS NULL OR s.fecha_fin >= CURDATE());

-- 10. Promedio de horas de consulta por médico por día de la semana
SELECT m.nombre, h.dia, AVG(HOUR(h.hora_fin) - HOUR(h.hora_inicio)) AS promedio_horas
FROM medico as m
JOIN horario h ON h.id_medico = m.id_medico
GROUP BY m.id_medico, m.nombre, h.dia;

-- 11. Empleados con mayor número de pacientes atendidos por los médicos bajo su supervisión
SELECT e.nombre, COUNT(p.id_paciente) AS total_pacientes
FROM empleado as e
JOIN supervision s ON s.id_empleado = e.id_empleado
JOIN paciente p ON p.id_medico = s.id_medico
GROUP BY e.id_empleado, e.nombre
ORDER BY total_pacientes DESC;

-- 12. Médicos con más de 5 pacientes y total de horas de consulta en la semana
SELECT m.nombre,
       (SELECT COUNT(*) FROM paciente p WHERE p.id_medico = m.id_medico) AS total_pacientes,
       (SELECT SUM(HOUR(h.hora_fin) - HOUR(h.hora_inicio)) FROM horario h WHERE h.id_medico = m.id_medico) AS horas_semana
FROM medico as m
WHERE (SELECT COUNT(*) FROM paciente p WHERE p.id_medico = m.id_medico) > 5;

-- 13. Total de días de vacaciones planificadas y disfrutadas por cada tipo de empleado
SELECT e.tipo,
       SUM(CASE WHEN v.estado = "PLANIFICADA" THEN DATEDIFF(v.fecha_fin, v.fecha_inicio) + 1 ELSE 0 END) AS dias_planificados,
       SUM(CASE WHEN v.estado = "DISFRUTADA" THEN DATEDIFF(v.fecha_fin, v.fecha_inicio) + 1 ELSE 0 END) AS dias_disfrutados
FROM empleado e
LEFT JOIN vacacion_empleado v ON v.id_empleado = e.id_empleado
GROUP BY e.tipo;

-- 14. Total de pacientes por cada tipo de médico
SELECT m.tipo, COUNT(p.id_paciente) AS total_pacientes
FROM medico m
LEFT JOIN paciente as p ON p.id_medico = m.id_medico
GROUP BY m.tipo;*/

/*-- 15. Total de horas de consulta por médico y día de la semana (con la especialidad)
SELECT m.nombre, es.nombre AS especialidad, h.dia, SUM(HOUR(h.hora_fin) - HOUR(h.hora_inicio)) AS horas
FROM medico as m
JOIN especialidad es ON es.id_especialidad = m.id_especialidad
JOIN horario as h ON h.id_medico = m.id_medico
GROUP BY m.id_medico, m.nombre, es.nombre, h.dia
ORDER BY m.nombre;*/

/*-- 16. Número de sustituciones por tipo de médico
SELECT m.tipo, COUNT(*) AS total_sustituciones
FROM sustitucion s
JOIN medico m ON m.id_medico = s.id_sustituto
GROUP BY m.tipo;

-- 17. Total de pacientes por médico y por especialidad
SELECT es.nombre AS especialidad, m.nombre AS medico, COUNT(p.id_paciente) AS total_pacientes
FROM medico m
JOIN especialidad es ON es.id_especialidad = m.id_especialidad
LEFT JOIN paciente p ON p.id_medico = m.id_medico
GROUP BY es.nombre, m.id_medico, m.nombre;

-- 18. Empleados y médicos con más de 20 días de vacaciones planificadas
SELECT e.nombre, "EMPLEADO" AS rol, SUM(DATEDIFF(v.fecha_fin, v.fecha_inicio) + 1) AS dias
FROM empleado e
JOIN vacacion_empleado v ON v.id_empleado = e.id_empleado
WHERE v.estado = "PLANIFICADA"
GROUP BY e.id_empleado, e.nombre
HAVING dias > 20
UNION
SELECT m.nombre, "MEDICO" AS rol, SUM(DATEDIFF(v.fecha_fin, v.fecha_inicio) + 1) AS dias
FROM medico m
JOIN vacacion_medico v ON v.id_medico = m.id_medico
WHERE v.estado = "PLANIFICADA"
GROUP BY m.id_medico, m.nombre
HAVING dias > 20;*/

-- 19. Médicos con el mayor número de pacientes actualmente en sustitución
SELECT m.nombre AS medico_sustituido, COUNT(p.id_paciente) AS pacientes
FROM sustitucion s
JOIN medico m ON m.id_medico = s.id_sustituido
JOIN paciente p ON p.id_medico = m.id_medico
WHERE s.fecha_inicio <= CURDATE()
  AND (s.fecha_fin IS NULL OR s.fecha_fin >= CURDATE())
GROUP BY m.id_medico, m.nombre
ORDER BY pacientes DESC;

-- 20. Total de horas de consulta por especialidad y día de la semana
SELECT es.nombre AS especialidad, h.dia, SUM(HOUR(h.hora_fin) - HOUR(h.hora_inicio)) AS horas
FROM horario h
JOIN medico m ON m.id_medico = h.id_medico
JOIN especialidad es ON es.id_especialidad = m.id_especialidad
GROUP BY es.id_especialidad, es.nombre, h.dia;
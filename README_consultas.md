# Consultas

Todas se ejecutan sobre la base `MediSistema`.

1. **Número de pacientes atendidos por cada médico**

Uno cada médico con sus pacientes con LEFT JOIN (así salen también los que no tienen) y cuento con COUNT.

```sql
SELECT m.nombre, COUNT(p.id_paciente) AS total_pacientes
FROM medico m
LEFT JOIN paciente p ON p.id_medico = m.id_medico
GROUP BY m.id_medico, m.nombre;
```

2. **Total de días de vacaciones planificadas y disfrutadas por cada empleado**

Sumo los días de cada vacación (fecha_fin - fecha_inicio + 1) y con CASE separo planificadas y disfrutadas.

```sql
SELECT e.nombre,
       SUM(CASE WHEN v.estado = 'PLANIFICADA' THEN DATEDIFF(v.fecha_fin, v.fecha_inicio) + 1 ELSE 0 END) AS dias_planificados,
       SUM(CASE WHEN v.estado = 'DISFRUTADA' THEN DATEDIFF(v.fecha_fin, v.fecha_inicio) + 1 ELSE 0 END) AS dias_disfrutados
FROM empleado e
LEFT JOIN vacacion_empleado v ON v.id_empleado = e.id_empleado
GROUP BY e.id_empleado, e.nombre;
```

3. **Médicos con mayor cantidad de horas de consulta en la semana**

Sumo las horas de cada bloque de horario por médico y ordeno de mayor a menor. Con LIMIT 3 muestro los 3 primeros.

```sql
SELECT m.nombre, SUM(HOUR(h.hora_fin) - HOUR(h.hora_inicio)) AS horas_semana
FROM medico m
JOIN horario h ON h.id_medico = m.id_medico
GROUP BY m.id_medico, m.nombre
ORDER BY horas_semana DESC
LIMIT 3;
```

4. **Número de sustituciones realizadas por cada médico sustituto**

Cuento cuántas veces aparece cada médico como sustituto en la tabla sustitucion.

```sql
SELECT m.nombre, COUNT(*) AS total_sustituciones
FROM sustitucion s
JOIN medico m ON m.id_medico = s.id_sustituto
GROUP BY m.id_medico, m.nombre;
```

5. **Número de médicos que están actualmente en sustitución**

Cuento los médicos sustituidos en sustituciones que ya empezaron y no tienen fecha_fin (o aún no termina).

```sql
SELECT COUNT(DISTINCT id_sustituido) AS medicos_en_sustitucion
FROM sustitucion
WHERE fecha_inicio <= CURDATE()
  AND (fecha_fin IS NULL OR fecha_fin >= CURDATE());
```

6. **Horas totales de consulta por médico por día de la semana**

Agrupo por médico y día, y sumo las horas de los bloques.

```sql
SELECT m.nombre, h.dia, SUM(HOUR(h.hora_fin) - HOUR(h.hora_inicio)) AS horas
FROM medico m
JOIN horario h ON h.id_medico = m.id_medico
GROUP BY m.id_medico, m.nombre, h.dia;
```

7. **Médico con mayor cantidad de pacientes asignados**

Cuento pacientes por médico, ordeno de mayor a menor y dejo solo el primero con LIMIT 1.

```sql
SELECT m.nombre, COUNT(p.id_paciente) AS total_pacientes
FROM medico m
JOIN paciente p ON p.id_medico = m.id_medico
GROUP BY m.id_medico, m.nombre
ORDER BY total_pacientes DESC
LIMIT 1;
```

8. **Empleados con más de 10 días de vacaciones disfrutadas**

Sumo los días disfrutados por empleado y con HAVING dejo solo los que tienen más de 10.

```sql
SELECT e.nombre, SUM(DATEDIFF(v.fecha_fin, v.fecha_inicio) + 1) AS dias_disfrutados
FROM empleado e
JOIN vacacion_empleado v ON v.id_empleado = e.id_empleado
WHERE v.estado = 'DISFRUTADA'
GROUP BY e.id_empleado, e.nombre
HAVING dias_disfrutados > 10;
```

9. **Médicos que actualmente están realizando una sustitución**

Muestro los médicos sustitutos de sustituciones que están activas hoy.

```sql
SELECT m.nombre AS sustituto, s.fecha_inicio
FROM sustitucion s
JOIN medico m ON m.id_medico = s.id_sustituto
WHERE s.fecha_inicio <= CURDATE()
  AND (s.fecha_fin IS NULL OR s.fecha_fin >= CURDATE());
```

10. **Promedio de horas de consulta por médico por día de la semana**

Igual que la 6 pero con AVG para sacar el promedio de horas.

```sql
SELECT m.nombre, h.dia, AVG(HOUR(h.hora_fin) - HOUR(h.hora_inicio)) AS promedio_horas
FROM medico m
JOIN horario h ON h.id_medico = m.id_medico
GROUP BY m.id_medico, m.nombre, h.dia;
```

11. **Empleados con mayor número de pacientes atendidos por los médicos bajo su supervisión**

Empleado -> supervision -> paciente: cuento los pacientes de los médicos que supervisa cada empleado.

```sql
SELECT e.nombre, COUNT(p.id_paciente) AS total_pacientes
FROM empleado e
JOIN supervision s ON s.id_empleado = e.id_empleado
JOIN paciente p ON p.id_medico = s.id_medico
GROUP BY e.id_empleado, e.nombre
ORDER BY total_pacientes DESC;
```

12. **Médicos con más de 5 pacientes y total de horas de consulta en la semana**

Uso subconsultas para contar pacientes y sumar horas de cada médico, y filtro los que tienen más de 5 pacientes.

```sql
SELECT m.nombre,
       (SELECT COUNT(*) FROM paciente p WHERE p.id_medico = m.id_medico) AS total_pacientes,
       (SELECT SUM(HOUR(h.hora_fin) - HOUR(h.hora_inicio)) FROM horario h WHERE h.id_medico = m.id_medico) AS horas_semana
FROM medico m
WHERE (SELECT COUNT(*) FROM paciente p WHERE p.id_medico = m.id_medico) > 5;
```

13. **Total de días de vacaciones planificadas y disfrutadas por cada tipo de empleado**

Igual que la 2 pero agrupando por tipo de empleado (ATS, auxiliar, celador, administrativo).

```sql
SELECT e.tipo,
       SUM(CASE WHEN v.estado = 'PLANIFICADA' THEN DATEDIFF(v.fecha_fin, v.fecha_inicio) + 1 ELSE 0 END) AS dias_planificados,
       SUM(CASE WHEN v.estado = 'DISFRUTADA' THEN DATEDIFF(v.fecha_fin, v.fecha_inicio) + 1 ELSE 0 END) AS dias_disfrutados
FROM empleado e
LEFT JOIN vacacion_empleado v ON v.id_empleado = e.id_empleado
GROUP BY e.tipo;
```

14. **Total de pacientes por cada tipo de médico**

Agrupo los pacientes por el tipo de su médico (titular, interino, sustituto).

```sql
SELECT m.tipo, COUNT(p.id_paciente) AS total_pacientes
FROM medico m
LEFT JOIN paciente p ON p.id_medico = m.id_medico
GROUP BY m.tipo;
```

15. **Total de horas de consulta por médico y día de la semana**

Horas por médico y día, mostrando también su especialidad.

```sql
SELECT m.nombre, es.nombre AS especialidad, h.dia, SUM(HOUR(h.hora_fin) - HOUR(h.hora_inicio)) AS horas
FROM medico m
JOIN especialidad es ON es.id_especialidad = m.id_especialidad
JOIN horario h ON h.id_medico = m.id_medico
GROUP BY m.id_medico, m.nombre, es.nombre, h.dia
ORDER BY m.nombre;
```

16. **Número de sustituciones por tipo de médico**

Cuento las sustituciones según el tipo del médico que sustituye.

```sql
SELECT m.tipo, COUNT(*) AS total_sustituciones
FROM sustitucion s
JOIN medico m ON m.id_medico = s.id_sustituto
GROUP BY m.tipo;
```

17. **Total de pacientes por médico y por especialidad**

Agrupo pacientes por especialidad y médico.

```sql
SELECT es.nombre AS especialidad, m.nombre AS medico, COUNT(p.id_paciente) AS total_pacientes
FROM medico m
JOIN especialidad es ON es.id_especialidad = m.id_especialidad
LEFT JOIN paciente p ON p.id_medico = m.id_medico
GROUP BY es.nombre, m.id_medico, m.nombre;
```

18. **Empleados y médicos con más de 20 días de vacaciones planificadas**

Hago una consulta para empleados y otra para médicos, y las junto con UNION. Con HAVING dejo los de más de 20 días planificados.

```sql
SELECT e.nombre, 'EMPLEADO' AS rol, SUM(DATEDIFF(v.fecha_fin, v.fecha_inicio) + 1) AS dias
FROM empleado e
JOIN vacacion_empleado v ON v.id_empleado = e.id_empleado
WHERE v.estado = 'PLANIFICADA'
GROUP BY e.id_empleado, e.nombre
HAVING dias > 20
UNION
SELECT m.nombre, 'MEDICO' AS rol, SUM(DATEDIFF(v.fecha_fin, v.fecha_inicio) + 1) AS dias
FROM medico m
JOIN vacacion_medico v ON v.id_medico = m.id_medico
WHERE v.estado = 'PLANIFICADA'
GROUP BY m.id_medico, m.nombre
HAVING dias > 20;
```

19. **Médicos con el mayor número de pacientes actualmente en sustitución**

Cuento los pacientes de los médicos que hoy están siendo sustituidos y ordeno de mayor a menor.

```sql
SELECT m.nombre AS medico_sustituido, COUNT(p.id_paciente) AS pacientes
FROM sustitucion s
JOIN medico m ON m.id_medico = s.id_sustituido
JOIN paciente p ON p.id_medico = m.id_medico
WHERE s.fecha_inicio <= CURDATE()
  AND (s.fecha_fin IS NULL OR s.fecha_fin >= CURDATE())
GROUP BY m.id_medico, m.nombre
ORDER BY pacientes DESC;
```

20. **Total de horas de consulta por especialidad y día de la semana**

Uno horario, médico y especialidad, y sumo las horas por especialidad y día.

```sql
SELECT es.nombre AS especialidad, h.dia, SUM(HOUR(h.hora_fin) - HOUR(h.hora_inicio)) AS horas
FROM horario h
JOIN medico m ON m.id_medico = h.id_medico
JOIN especialidad es ON es.id_especialidad = m.id_especialidad
GROUP BY es.id_especialidad, es.nombre, h.dia;
```

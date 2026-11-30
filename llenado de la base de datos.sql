use medisistema;

/*INSERT INTO especialidad (nombre) VALUES
('Medicina General'),
('Pediatria'), 
('Cardiologia'), 
('Ginecologia'), 
('Dermatologia'),
('Neurologia'), 
('Traumatologia'), 
('Oftalmologia'), 
('Psiquiatria'), 
('Urologia');

INSERT INTO medico (nombre, tipo, id_especialidad) VALUES
('Laura Martinez', 'TITULAR', 1),
('Carlos Gomez', 'TITULAR', 1),
('Marta Nunez', 'INTERINO', 1),
('Andrea Torres', 'TITULAR', 2),
('Pablo Castillo', 'INTERINO', 2),
('Jorge Ramirez', 'TITULAR', 3),
('Daniela Ortiz', 'SUSTITUTO', 4),
('Ricardo Vargas', 'SUSTITUTO', 1),
('Elena Salazar', 'SUSTITUTO', 2),
('Sofia Herrera', 'TITULAR', 5);


INSERT INTO empleado (nombre, tipo) VALUES
("Camila Duarte", "ATS"),
("Luis Barrera", "ATS"),
("Natalia Mejia", "ATS"),
("Paola Rincon", "AUXILIAR"),
("Andres Quintero", "AUXILIAR"),
("Hernan Cardenas", "CELADOR"),
("Julian Ardila", "CELADOR"),
("Oscar Pinzon", "CELADOR"),
("Diana Ballesteros", "ADMINISTRATIVO"),
("Sandra Lozano", "ADMINISTRATIVO");


INSERT INTO paciente (nombre, id_medico) VALUES
("Juan Perez", 1), ("Maria Lopez", 1), ("Pedro Ruiz", 1), ("Ana Diaz", 1),
("Luis Mora", 1), ("Carmen Soto", 1), ("Jose Rojas", 1),
("Lucia Vega", 2), ("Miguel Cruz", 2), ("Isabel Leon", 2),
("Diego Pena", 2), ("Sara Rueda", 2), ("Tomas Prada", 2),
("Paula Ortega", 4), ("Mateo Flores", 4), ("Sofia Mejia", 4),
("Daniel Castro", 6), ("Gabriela Rios", 6),
("Samuel Paez", 3), ("Juliana Gil", 5);*/

/*INSERT INTO sustitucion (id_sustituto, id_sustituido, fecha_inicio, fecha_fin) VALUES
(7, 1, "2025-03-01", "2025-03-15"),
(8, 2, "2025-07-01", "2025-07-21"),
(9, 4, "2025-08-04", "2025-08-29"),
(7, 6, "2025-05-05", "2025-05-30"),
(8, 1, "2025-10-01", NULL),
(9, 5, "2025-11-10", NULL),
(3, 2, "2025-09-15", NULL),
(7, 4, "2024-12-01", "2024-12-20"),
(8, 6, "2024-06-03", "2024-06-28"),
(3, 1, "2024-02-01", "2024-02-29");

INSERT INTO supervision (id_empleado, id_medico) VALUES
(1, 1), (1, 2), (2, 4), (2, 5), (3, 6),
(3, 7), (4, 1), (4, 3), (5, 2), (5, 10);

INSERT INTO vacacion_medico (id_medico, fecha_inicio, fecha_fin, estado) VALUES
(1, "2025-03-01", "2025-03-15", "DISFRUTADA"),
(2, "2025-07-01", "2025-07-21", "DISFRUTADA"),
(4, "2025-08-04", "2025-08-29", "DISFRUTADA"),
(6, "2025-05-05", "2025-05-30", "DISFRUTADA"),
(10, "2025-09-01", "2025-09-12", "DISFRUTADA"),
(1, "2026-12-21", "2027-01-10", "PLANIFICADA"),
(2, "2027-07-05", "2027-07-25", "PLANIFICADA"),
(5, "2027-02-01", "2027-02-10", "PLANIFICADA"),
(10, "2027-03-01", "2027-03-12", "PLANIFICADA"),
(3, "2027-04-05", "2027-04-11", "PLANIFICADA");

INSERT INTO vacacion_empleado (id_empleado, fecha_inicio, fecha_fin, estado) VALUES
(1, "2025-06-02", "2025-06-13", "DISFRUTADA"),
(2, "2025-08-11", "2025-08-20", "DISFRUTADA"),
(3, "2025-12-15", "2025-12-31", "DISFRUTADA"),
(4, "2025-09-01", "2025-09-05", "DISFRUTADA"),
(6, "2025-04-14", "2025-04-30", "DISFRUTADA"),
(9, "2025-10-06", "2025-10-17", "DISFRUTADA"),
(1, "2026-12-22", "2027-01-05", "PLANIFICADA"),
(3, "2027-01-04", "2027-01-30", "PLANIFICADA"),
(5, "2026-12-23", "2027-01-12", "PLANIFICADA"),
(10, "2027-03-01", "2027-03-12", "PLANIFICADA");*/

INSERT INTO horario (id_medico, dia, hora_inicio, hora_fin) VALUES
(1, "Lunes", "08:00", "12:00"),
(1, "Lunes", "14:00", "17:00"),
(1, "Martes", "08:00", "12:00"),
(2, "Lunes", "14:00", "18:00"),
(2, "Martes", "14:00", "18:00"),
(4, "Miercoles", "08:00", "12:00"),
(4, "Jueves", "08:00", "12:00"),
(6, "Martes", "09:00", "13:00"),
(3, "Viernes", "08:00", "12:00"),
(7, "Jueves", "14:00", "18:00");

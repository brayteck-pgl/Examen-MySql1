
CREATE DATABASE IF NOT EXISTS MediSistema;
USE MediSistema;
 
CREATE TABLE IF NOT EXISTS especialidad (
    id_especialidad INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(50) NOT NULL
);
 
CREATE TABLE IF NOT EXISTS medico (
    id_medico INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(100) NOT NULL,
    tipo VARCHAR(20) NOT NULL,
    id_especialidad INT NOT NULL,
    FOREIGN KEY (id_especialidad) REFERENCES especialidad(id_especialidad)
);
 
CREATE TABLE IF NOT EXISTS paciente (
    id_paciente INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL,
    id_medico INT NOT NULL,
    FOREIGN KEY (id_medico) REFERENCES medico(id_medico)
);
 
CREATE TABLE IF NOT EXISTS empleado (
    id_empleado INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL,
    tipo VARCHAR(20) NOT NULL
);
 
CREATE TABLE IF NOT EXISTS horario (
    id_horario INT PRIMARY KEY AUTO_INCREMENT,
    id_medico INT NOT NULL,
    dia VARCHAR(15) NOT NULL,
    hora_inicio TIME NOT NULL,
    hora_fin TIME NOT NULL,
    FOREIGN KEY (id_medico) REFERENCES medico(id_medico)
);
 
CREATE TABLE IF NOT EXISTS sustitucion (
    id_sustitucion INT PRIMARY KEY AUTO_INCREMENT,
    id_sustituto INT NOT NULL,
    id_sustituido INT NOT NULL,
    fecha_inicio DATE NOT NULL,
    fecha_fin DATE,
    FOREIGN KEY (id_sustituto) REFERENCES medico(id_medico),
    FOREIGN KEY (id_sustituido) REFERENCES medico(id_medico)
);
 
CREATE TABLE IF NOT EXISTS vacacion_medico (
    id_vacacion INT PRIMARY KEY AUTO_INCREMENT,
    id_medico INT NOT NULL,
    fecha_inicio DATE NOT NULL,
    fecha_fin DATE NOT NULL,
    estado VARCHAR(20) NOT NULL,
    FOREIGN KEY (id_medico) REFERENCES medico(id_medico)
);
 
CREATE TABLE IF NOT EXISTS vacacion_empleado (
    id_vacacion INT PRIMARY KEY AUTO_INCREMENT,
    id_empleado INT NOT NULL,
    fecha_inicio DATE NOT NULL,
    fecha_fin DATE NOT NULL,
    estado VARCHAR(20) NOT NULL,
    FOREIGN KEY (id_empleado) REFERENCES empleado(id_empleado)
);
 
CREATE TABLE IF NOT EXISTS supervision (
    id_empleado INT NOT NULL,
    id_medico INT NOT NULL,
    PRIMARY KEY (id_empleado, id_medico),
    FOREIGN KEY (id_empleado) REFERENCES empleado(id_empleado),
    FOREIGN KEY (id_medico) REFERENCES medico(id_medico)
);
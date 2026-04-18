DROP DATABASE IF EXISTS medicitas;
CREATE DATABASE medicitas;
USE medicitas;

CREATE TABLE especialidades (
  id_especialidad INT AUTO_INCREMENT PRIMARY KEY,
  nombre VARCHAR(80) NOT NULL,
  descripcion VARCHAR(255) NOT NULL
);

CREATE TABLE doctores (
  id_doctor INT AUTO_INCREMENT PRIMARY KEY,
  nombre VARCHAR(80) NOT NULL,
  apellido VARCHAR(80) NOT NULL,
  correo VARCHAR(120) NOT NULL UNIQUE,
  telefono VARCHAR(20) NOT NULL,
  id_especialidad INT NOT NULL,
  consultorio VARCHAR(50) NOT NULL,
  horario VARCHAR(120) NOT NULL,
  foto VARCHAR(255) NULL,
  experiencia_anios INT NOT NULL DEFAULT 1,
  FOREIGN KEY (id_especialidad) REFERENCES especialidades(id_especialidad)
);

CREATE TABLE pacientes (
  id_paciente INT AUTO_INCREMENT PRIMARY KEY,
  nombre VARCHAR(100) NOT NULL,
  correo VARCHAR(120) NOT NULL UNIQUE,
  telefono VARCHAR(20) NOT NULL,
  fecha_nacimiento DATE NULL
);

CREATE TABLE citas (
  id_cita INT AUTO_INCREMENT PRIMARY KEY,
  id_paciente INT NOT NULL,
  id_doctor INT NOT NULL,
  fecha DATE NOT NULL,
  hora TIME NOT NULL,
  motivo VARCHAR(255) NOT NULL,
  estado ENUM('Pendiente', 'Confirmada', 'Cancelada') NOT NULL DEFAULT 'Pendiente',
  fecha_creacion TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (id_paciente) REFERENCES pacientes(id_paciente),
  FOREIGN KEY (id_doctor) REFERENCES doctores(id_doctor)
);

CREATE TABLE contactos (
  id_contacto INT AUTO_INCREMENT PRIMARY KEY,
  nombre VARCHAR(100) NOT NULL,
  correo VARCHAR(120) NOT NULL,
  asunto VARCHAR(120) NOT NULL,
  mensaje TEXT NOT NULL,
  fecha_envio TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO especialidades (nombre, descripcion) VALUES
('Medicina General', 'Consultas generales y seguimiento básico.'),
('Pediatría', 'Atención médica para niños y adolescentes.'),
('Cardiología', 'Diagnóstico y control del sistema cardiovascular.'),
('Dermatología', 'Cuidado y tratamiento de la piel.');

INSERT INTO doctores (nombre, apellido, correo, telefono, id_especialidad, consultorio, horario, foto, experiencia_anios) VALUES
('Ana', 'Ramírez', 'ana.ramirez@medicitas.com', '4491234567', 1, 'A-101', 'Lunes a Viernes 09:00 - 14:00', 'https://placehold.co/600x400?text=Dra+Ana+Ramirez', 7),
('Luis', 'Gómez', 'luis.gomez@medicitas.com', '4492223344', 2, 'B-202', 'Lunes a Sábado 10:00 - 16:00', 'https://placehold.co/600x400?text=Dr+Luis+Gomez', 10),
('María', 'Torres', 'maria.torres@medicitas.com', '4495556677', 3, 'C-303', 'Martes a Viernes 08:00 - 13:00', 'https://placehold.co/600x400?text=Dra+Maria+Torres', 12),
('Jorge', 'Santos', 'jorge.santos@medicitas.com', '4499991122', 4, 'D-404', 'Lunes a Viernes 11:00 - 18:00', 'https://placehold.co/600x400?text=Dr+Jorge+Santos', 6);

INSERT INTO pacientes (nombre, correo, telefono, fecha_nacimiento) VALUES
('Omar Hernández', 'omar@example.com', '4491112233', '2002-04-20'),
('Sofía Pérez', 'sofia@example.com', '4494445566', '2001-10-12');

INSERT INTO citas (id_paciente, id_doctor, fecha, hora, motivo, estado) VALUES
(1, 1, '2026-04-20', '10:00:00', 'Chequeo general', 'Pendiente'),
(2, 3, '2026-04-22', '09:30:00', 'Dolor en el pecho', 'Confirmada');

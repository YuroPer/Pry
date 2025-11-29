CREATE DATABASE db_rrhh;

-- Tabla de empleados unico.
CREATE TABLE empleados(
    ci INT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL,
    ap_paterno VARCHAR(50) NOT NULL,
    ap_materno VARCHAR(50),
    telefono VARCHAR(16) NOT NULL,
    correo VARCHAR(100) NOT NULL UNIQUE,
    estado BOOLEAN DEFAULT TRUE,
    fecha_ingreso DATE DEFAULT CURRENT_DATE
);

-- Tabla de usuarios y historial de cambios de usuario y contraseña.
CREATE TABLE usuarios(
    id_usuario SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    password VARCHAR(100) NOT NULL,
    id_emp INT NOT NULL,
    fecha_creacion TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    estado BOOLEAN DEFAULT TRUE,
    FOREIGN KEY (id_emp) REFERENCES empleados(ci) 
);

-- Tabla de departamentos unico.
CREATE TABLE departamentos(
    id_dep SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL UNIQUE
);

-- Tabla de empleado a que departamento pertenece.
CREATE TABLE empleado_departamento(
    id_emp INT NOT NULL,
    id_dep INT NOT NULL,
    fecha_creacion DATE DEFAULT CURRENT_DATE,
    PRIMARY KEY(id_emp, id_dep),
    FOREIGN KEY (id_emp) REFERENCES empleados(ci),
    FOREIGN KEY (id_dep) REFERENCES departamentos(id_dep)
);

-- Tabla de asistencias de los empleados.
CREATE TABLE asistencias(
    id_asi SERIAL PRIMARY KEY,
    id_emp INT NOT NULL,
    fecha TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    observacion TEXT,
    FOREIGN KEY (id_emp) REFERENCES empleados(ci)
);

-- Tabla de contratos de los empleados.
CREATE TABLE contratos (
    id_contrato SERIAL PRIMARY KEY,
    id_emp INT NOT NULL,
    fecha_inicio DATE NOT NULL,
    fecha_fin DATE,
    tipo_contrato VARCHAR(50) NOT NULL,
    salario NUMERIC(10,2) NOT NULL,
    estado BOOLEAN DEFAULT TRUE,
    observaciones TEXT,
    FOREIGN KEY (id_emp) REFERENCES empleados(ci)
);

-- Tabla de reportes de los empleados.
CREATE TABLE reportes (
    id_rep SERIAL PRIMARY KEY,
    id_emp INT NOT NULL,
    fecha TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    descripcion TEXT NOT NULL,
    FOREIGN KEY (id_emp) REFERENCES empleados(ci)
);

-- Datos empleados
INSERT INTO empleados (ci, nombre, ap_paterno, ap_materno, telefono, correo) VALUES
(101, 'Carlos', 'Gómez', 'Rojas', '76543210', 'carlos.gomez@example.com'),
(102, 'María', 'López', 'Fernández', '71234567', 'maria.lopez@example.com'),
(103, 'Juan', 'Pérez', 'Mamani', '78901234', 'juan.perez@example.com');

-- Datos usuarios
INSERT INTO usuarios (username, password, id_emp) VALUES
('carlosg', 'pass123', 101),
('marial', 'pass456', 102),
('juanp', 'pass789', 103);

-- Datos departamentos
INSERT INTO departamentos (nombre) VALUES
('Recursos Humanos'),
('Finanzas'),
('Sistemas');

-- Datos empleado_departamento
INSERT INTO empleado_departamento (id_emp, id_dep) VALUES
(101, 1),
(102, 2),
(103, 3);

-- Datos empleado_departamento
INSERT INTO asistencias (id_emp, observacion) VALUES
(101, 'Asistencia normal'),
(102, 'Llegó 10 minutos tarde'),
(103, 'Asistencia normal');

-- Datos contratos
INSERT INTO contratos (id_emp, fecha_inicio, fecha_fin, tipo_contrato, salario, observaciones) VALUES
(101, '2024-01-01', NULL, 'Indefinido', 3500.00, 'Contrato permanente'),
(102, '2024-06-15', '2025-06-15', 'Temporal', 2800.00, 'Renovable'),
(103, '2023-09-01', NULL, 'Indefinido', 4200.00, 'Responsable de sistemas');

-- Datos reportes
INSERT INTO reportes (id_emp, descripcion) VALUES
(101, 'Reporte por buen desempeño en enero.'),
(102, 'Reporte por retrasos recurrentes.'),
(103, 'Reporte por mejora en procesos de TI.');

--

UPDATE usuarios SET estado = false WHERE id_emp=101;
UPDATE usuarios SET estado = false WHERE id_emp=102;
UPDATE usuarios SET estado = false WHERE id_emp=103;

INSERT INTO usuarios (username, password, id_emp, estado) VALUES
('newcarlos', 'pass321', 101, true),
('newmarial', 'pass654', 102, true),
('juanp', 'pass999', 103, true);
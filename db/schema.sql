-- Base de datos para sistema de gestión SENA
-- Creación de base de datos y tablas

CREATE DATABASE IF NOT EXISTS sena_db;
USE sena_db;

-- Tabla de Programas de Formación
CREATE TABLE IF NOT EXISTS programas (
    id INT AUTO_INCREMENT PRIMARY KEY,
    codigo VARCHAR(20) NOT NULL UNIQUE,
    nombre VARCHAR(200) NOT NULL,
    nivel VARCHAR(50) NOT NULL,
    duracion INT NOT NULL COMMENT 'Duración en meses',
    estado VARCHAR(20) DEFAULT 'ACTIVO',
    fecha_creacion TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_codigo (codigo),
    INDEX idx_nombre (nombre)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Tabla de Fichas (Grupos de formación)
CREATE TABLE IF NOT EXISTS fichas (
    id INT AUTO_INCREMENT PRIMARY KEY,
    numero_ficha VARCHAR(20) NOT NULL UNIQUE,
    programa_id INT NOT NULL,
    fecha_inicio DATE NOT NULL,
    fecha_fin DATE NOT NULL,
    jornada VARCHAR(20) NOT NULL,
    estado VARCHAR(20) DEFAULT 'ACTIVA',
    fecha_creacion TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (programa_id) REFERENCES programas(id) ON DELETE RESTRICT ON UPDATE CASCADE,
    INDEX idx_numero_ficha (numero_ficha),
    INDEX idx_programa (programa_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Tabla de Aprendices
CREATE TABLE IF NOT EXISTS aprendices (
    id INT AUTO_INCREMENT PRIMARY KEY,
    tipo_documento VARCHAR(20) NOT NULL,
    numero_documento VARCHAR(20) NOT NULL UNIQUE,
    nombres VARCHAR(100) NOT NULL,
    apellidos VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL,
    telefono VARCHAR(20),
    direccion VARCHAR(200),
    ficha_id INT NOT NULL,
    estado VARCHAR(20) DEFAULT 'ACTIVO',
    fecha_registro TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (ficha_id) REFERENCES fichas(id) ON DELETE RESTRICT ON UPDATE CASCADE,
    INDEX idx_documento (numero_documento),
    INDEX idx_nombres (nombres, apellidos),
    INDEX idx_ficha (ficha_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Datos de ejemplo
INSERT INTO programas (codigo, nombre, nivel, duracion) VALUES
('TEC-001', 'Análisis y Desarrollo de Software', 'TECNÓLOGO', 24),
('TEC-002', 'Gestión de Redes de Datos', 'TECNÓLOGO', 24),
('TEC-003', 'Diseño Gráfico', 'TÉCNICO', 18),
('TEC-004', 'Contabilidad y Finanzas', 'TÉCNICO', 18);

INSERT INTO fichas (numero_ficha, programa_id, fecha_inicio, fecha_fin, jornada) VALUES
('2530001', 1, '2025-01-15', '2027-01-15', 'DIURNA'),
('2530002', 1, '2025-02-01', '2027-02-01', 'NOCTURNA'),
('2530003', 2, '2025-01-20', '2027-01-20', 'DIURNA'),
('2530004', 3, '2025-03-01', '2026-09-01', 'MIXTA');

INSERT INTO aprendices (tipo_documento, numero_documento, nombres, apellidos, email, telefono, ficha_id) VALUES
('CC', '1234567890', 'Juan Carlos', 'Pérez Gómez', 'juan.perez@mail.com', '3101234567', 1),
('CC', '9876543210', 'María Fernanda', 'López Díaz', 'maria.lopez@mail.com', '3209876543', 1),
('CC', '5555555555', 'Carlos Andrés', 'Rodríguez Silva', 'carlos.rodriguez@mail.com', '3155555555', 2),
('TI', '1111111111', 'Laura Sofía', 'Martínez Torres', 'laura.martinez@mail.com', '3181111111', 3);

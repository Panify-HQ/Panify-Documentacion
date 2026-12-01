-- ============================================================
-- PANIFY | SCRIPT GLOBAL DE DATOS DE PRUEBA (10 registros por tabla)
-- Base: panify (MariaDB / MySQL Workbench)
-- Adaptado a los models SQLAlchemy actuales (app/models/*).
-- Es idempotente: cada INSERT valida por llave natural (correo,
-- nombre, fecha, jti) antes de insertar, así que se puede re-ejecutar.
-- Contraseña de prueba de TODOS los usuarios: Panify2026*
-- ============================================================

ROLLBACK;
SET NAMES utf8mb4;
USE panify;
START TRANSACTION;

-- ============================================================
-- 1. ROLES
-- Conserva Superadmin intacto y asegura los 4 roles funcionales.
-- ============================================================

INSERT INTO roles (nombre)
SELECT 'Administrador'
WHERE NOT EXISTS (SELECT 1 FROM roles WHERE nombre = 'Administrador');

INSERT INTO roles (nombre)
SELECT 'Cliente'
WHERE NOT EXISTS (SELECT 1 FROM roles WHERE nombre = 'Cliente');

INSERT INTO roles (nombre)
SELECT 'Domiciliario'
WHERE NOT EXISTS (SELECT 1 FROM roles WHERE nombre = 'Domiciliario');

INSERT INTO roles (nombre)
SELECT 'Panadero'
WHERE NOT EXISTS (SELECT 1 FROM roles WHERE nombre = 'Panadero');

SET @rol_administrador := (SELECT idRol FROM roles WHERE nombre = 'Administrador' ORDER BY idRol LIMIT 1);
SET @rol_cliente       := (SELECT idRol FROM roles WHERE nombre = 'Cliente' ORDER BY idRol LIMIT 1);
SET @rol_domiciliario  := (SELECT idRol FROM roles WHERE nombre = 'Domiciliario' ORDER BY idRol LIMIT 1);
SET @rol_panadero      := (SELECT idRol FROM roles WHERE nombre = 'Panadero' ORDER BY idRol LIMIT 1);

-- ============================================================
-- 2. CLIENTES + USUARIOS (rol Cliente)
-- Reutiliza el id de perfil si el usuario ya existe; si no, MAX(id) + 1.
-- ============================================================

-- Martin Cruz Muñoz
SET @id_cliente_1 := COALESCE(
    (SELECT cliente_idCliente FROM usuarios WHERE correo = 'mcrmunoz25@gmail.com' AND cliente_idCliente IS NOT NULL ORDER BY idUsuario LIMIT 1),
    (SELECT COALESCE(MAX(idCliente), 0) + 1 FROM clientes)
);
INSERT INTO clientes (idCliente, tipoCliente, direccion)
SELECT @id_cliente_1, 'Frecuente', 'Calle 13 # 4-50, Soacha, Cundinamarca'
WHERE NOT EXISTS (SELECT 1 FROM clientes WHERE idCliente = @id_cliente_1);
INSERT INTO usuarios (
    nombre, apellido, correo, contrasena, telefono, estado,
    Rol_idRol, cliente_idCliente, panadero_idPanadero, domiciliario_idDomiciliario
)
SELECT
    'Martin', 'Cruz Muñoz', 'mcrmunoz25@gmail.com',
    '$argon2id$v=19$m=65536,t=3,p=4$2Jg4yoYoSxG/XBwmyiNSaQ$b3wOE4FhvfPEU0OtWCVpMDhFSTaKJlrKJdcUMxhjYew',
    '3000000001', 'Activo',
    @rol_cliente, @id_cliente_1, NULL, NULL
WHERE NOT EXISTS (SELECT 1 FROM usuarios WHERE correo = 'mcrmunoz25@gmail.com');

-- Kevin Julian Gonzalez Chavez
SET @id_cliente_2 := COALESCE(
    (SELECT cliente_idCliente FROM usuarios WHERE correo = 'julicahvez12@gmail.com' AND cliente_idCliente IS NOT NULL ORDER BY idUsuario LIMIT 1),
    (SELECT COALESCE(MAX(idCliente), 0) + 1 FROM clientes)
);
INSERT INTO clientes (idCliente, tipoCliente, direccion)
SELECT @id_cliente_2, 'Nuevo', 'Carrera 7 # 12-34, Soacha, Cundinamarca'
WHERE NOT EXISTS (SELECT 1 FROM clientes WHERE idCliente = @id_cliente_2);
INSERT INTO usuarios (
    nombre, apellido, correo, contrasena, telefono, estado,
    Rol_idRol, cliente_idCliente, panadero_idPanadero, domiciliario_idDomiciliario
)
SELECT
    'Kevin Julian', 'Gonzalez Chavez', 'julicahvez12@gmail.com',
    '$argon2id$v=19$m=65536,t=3,p=4$2Jg4yoYoSxG/XBwmyiNSaQ$b3wOE4FhvfPEU0OtWCVpMDhFSTaKJlrKJdcUMxhjYew',
    '3000000005', 'Activo',
    @rol_cliente, @id_cliente_2, NULL, NULL
WHERE NOT EXISTS (SELECT 1 FROM usuarios WHERE correo = 'julicahvez12@gmail.com');

-- Laura Camila Ramírez Torres
SET @id_cliente_3 := COALESCE(
    (SELECT cliente_idCliente FROM usuarios WHERE correo = 'laura.ramirez@example.com' AND cliente_idCliente IS NOT NULL ORDER BY idUsuario LIMIT 1),
    (SELECT COALESCE(MAX(idCliente), 0) + 1 FROM clientes)
);
INSERT INTO clientes (idCliente, tipoCliente, direccion)
SELECT @id_cliente_3, 'Frecuente', 'Calle 30 # 8-21, Barrio San Mateo, Soacha, Cundinamarca'
WHERE NOT EXISTS (SELECT 1 FROM clientes WHERE idCliente = @id_cliente_3);
INSERT INTO usuarios (
    nombre, apellido, correo, contrasena, telefono, estado,
    Rol_idRol, cliente_idCliente, panadero_idPanadero, domiciliario_idDomiciliario
)
SELECT
    'Laura Camila', 'Ramírez Torres', 'laura.ramirez@example.com',
    '$argon2id$v=19$m=65536,t=3,p=4$2Jg4yoYoSxG/XBwmyiNSaQ$b3wOE4FhvfPEU0OtWCVpMDhFSTaKJlrKJdcUMxhjYew',
    '3000000006', 'Activo',
    @rol_cliente, @id_cliente_3, NULL, NULL
WHERE NOT EXISTS (SELECT 1 FROM usuarios WHERE correo = 'laura.ramirez@example.com');

-- Andrés Felipe Rojas Pardo
SET @id_cliente_4 := COALESCE(
    (SELECT cliente_idCliente FROM usuarios WHERE correo = 'andres.rojas@example.com' AND cliente_idCliente IS NOT NULL ORDER BY idUsuario LIMIT 1),
    (SELECT COALESCE(MAX(idCliente), 0) + 1 FROM clientes)
);
INSERT INTO clientes (idCliente, tipoCliente, direccion)
SELECT @id_cliente_4, 'Ocasional', 'Carrera 9 # 22-15, Barrio Compartir, Soacha, Cundinamarca'
WHERE NOT EXISTS (SELECT 1 FROM clientes WHERE idCliente = @id_cliente_4);
INSERT INTO usuarios (
    nombre, apellido, correo, contrasena, telefono, estado,
    Rol_idRol, cliente_idCliente, panadero_idPanadero, domiciliario_idDomiciliario
)
SELECT
    'Andrés Felipe', 'Rojas Pardo', 'andres.rojas@example.com',
    '$argon2id$v=19$m=65536,t=3,p=4$2Jg4yoYoSxG/XBwmyiNSaQ$b3wOE4FhvfPEU0OtWCVpMDhFSTaKJlrKJdcUMxhjYew',
    '3000000007', 'Activo',
    @rol_cliente, @id_cliente_4, NULL, NULL
WHERE NOT EXISTS (SELECT 1 FROM usuarios WHERE correo = 'andres.rojas@example.com');

-- Diana Marcela Cárdenas Gil
SET @id_cliente_5 := COALESCE(
    (SELECT cliente_idCliente FROM usuarios WHERE correo = 'diana.cardenas@example.com' AND cliente_idCliente IS NOT NULL ORDER BY idUsuario LIMIT 1),
    (SELECT COALESCE(MAX(idCliente), 0) + 1 FROM clientes)
);
INSERT INTO clientes (idCliente, tipoCliente, direccion)
SELECT @id_cliente_5, 'Frecuente', 'Calle 15 # 5-40, Barrio León XIII, Soacha, Cundinamarca'
WHERE NOT EXISTS (SELECT 1 FROM clientes WHERE idCliente = @id_cliente_5);
INSERT INTO usuarios (
    nombre, apellido, correo, contrasena, telefono, estado,
    Rol_idRol, cliente_idCliente, panadero_idPanadero, domiciliario_idDomiciliario
)
SELECT
    'Diana Marcela', 'Cárdenas Gil', 'diana.cardenas@example.com',
    '$argon2id$v=19$m=65536,t=3,p=4$2Jg4yoYoSxG/XBwmyiNSaQ$b3wOE4FhvfPEU0OtWCVpMDhFSTaKJlrKJdcUMxhjYew',
    '3000000008', 'Activo',
    @rol_cliente, @id_cliente_5, NULL, NULL
WHERE NOT EXISTS (SELECT 1 FROM usuarios WHERE correo = 'diana.cardenas@example.com');

-- Julián David Moreno Ortiz
SET @id_cliente_6 := COALESCE(
    (SELECT cliente_idCliente FROM usuarios WHERE correo = 'julian.moreno@example.com' AND cliente_idCliente IS NOT NULL ORDER BY idUsuario LIMIT 1),
    (SELECT COALESCE(MAX(idCliente), 0) + 1 FROM clientes)
);
INSERT INTO clientes (idCliente, tipoCliente, direccion)
SELECT @id_cliente_6, 'Nuevo', 'Transversal 3 # 18-60, Ciudad Verde, Soacha, Cundinamarca'
WHERE NOT EXISTS (SELECT 1 FROM clientes WHERE idCliente = @id_cliente_6);
INSERT INTO usuarios (
    nombre, apellido, correo, contrasena, telefono, estado,
    Rol_idRol, cliente_idCliente, panadero_idPanadero, domiciliario_idDomiciliario
)
SELECT
    'Julián David', 'Moreno Ortiz', 'julian.moreno@example.com',
    '$argon2id$v=19$m=65536,t=3,p=4$2Jg4yoYoSxG/XBwmyiNSaQ$b3wOE4FhvfPEU0OtWCVpMDhFSTaKJlrKJdcUMxhjYew',
    '3000000009', 'Activo',
    @rol_cliente, @id_cliente_6, NULL, NULL
WHERE NOT EXISTS (SELECT 1 FROM usuarios WHERE correo = 'julian.moreno@example.com');

-- Sofía Alejandra Herrera Beltrán
SET @id_cliente_7 := COALESCE(
    (SELECT cliente_idCliente FROM usuarios WHERE correo = 'sofia.herrera@example.com' AND cliente_idCliente IS NOT NULL ORDER BY idUsuario LIMIT 1),
    (SELECT COALESCE(MAX(idCliente), 0) + 1 FROM clientes)
);
INSERT INTO clientes (idCliente, tipoCliente, direccion)
SELECT @id_cliente_7, 'Ocasional', 'Carrera 4 # 31-12, Barrio San Humberto, Soacha, Cundinamarca'
WHERE NOT EXISTS (SELECT 1 FROM clientes WHERE idCliente = @id_cliente_7);
INSERT INTO usuarios (
    nombre, apellido, correo, contrasena, telefono, estado,
    Rol_idRol, cliente_idCliente, panadero_idPanadero, domiciliario_idDomiciliario
)
SELECT
    'Sofía Alejandra', 'Herrera Beltrán', 'sofia.herrera@example.com',
    '$argon2id$v=19$m=65536,t=3,p=4$2Jg4yoYoSxG/XBwmyiNSaQ$b3wOE4FhvfPEU0OtWCVpMDhFSTaKJlrKJdcUMxhjYew',
    '3000000010', 'Activo',
    @rol_cliente, @id_cliente_7, NULL, NULL
WHERE NOT EXISTS (SELECT 1 FROM usuarios WHERE correo = 'sofia.herrera@example.com');

-- Camilo Andrés Vargas Peña
SET @id_cliente_8 := COALESCE(
    (SELECT cliente_idCliente FROM usuarios WHERE correo = 'camilo.vargas@example.com' AND cliente_idCliente IS NOT NULL ORDER BY idUsuario LIMIT 1),
    (SELECT COALESCE(MAX(idCliente), 0) + 1 FROM clientes)
);
INSERT INTO clientes (idCliente, tipoCliente, direccion)
SELECT @id_cliente_8, 'Frecuente', 'Calle 25 # 10-33, Barrio La Despensa, Soacha, Cundinamarca'
WHERE NOT EXISTS (SELECT 1 FROM clientes WHERE idCliente = @id_cliente_8);
INSERT INTO usuarios (
    nombre, apellido, correo, contrasena, telefono, estado,
    Rol_idRol, cliente_idCliente, panadero_idPanadero, domiciliario_idDomiciliario
)
SELECT
    'Camilo Andrés', 'Vargas Peña', 'camilo.vargas@example.com',
    '$argon2id$v=19$m=65536,t=3,p=4$2Jg4yoYoSxG/XBwmyiNSaQ$b3wOE4FhvfPEU0OtWCVpMDhFSTaKJlrKJdcUMxhjYew',
    '3000000011', 'Activo',
    @rol_cliente, @id_cliente_8, NULL, NULL
WHERE NOT EXISTS (SELECT 1 FROM usuarios WHERE correo = 'camilo.vargas@example.com');

-- Paola Andrea Suárez Mejía
SET @id_cliente_9 := COALESCE(
    (SELECT cliente_idCliente FROM usuarios WHERE correo = 'paola.suarez@example.com' AND cliente_idCliente IS NOT NULL ORDER BY idUsuario LIMIT 1),
    (SELECT COALESCE(MAX(idCliente), 0) + 1 FROM clientes)
);
INSERT INTO clientes (idCliente, tipoCliente, direccion)
SELECT @id_cliente_9, 'Nuevo', 'Carrera 12 # 6-27, Barrio Terreros, Soacha, Cundinamarca'
WHERE NOT EXISTS (SELECT 1 FROM clientes WHERE idCliente = @id_cliente_9);
INSERT INTO usuarios (
    nombre, apellido, correo, contrasena, telefono, estado,
    Rol_idRol, cliente_idCliente, panadero_idPanadero, domiciliario_idDomiciliario
)
SELECT
    'Paola Andrea', 'Suárez Mejía', 'paola.suarez@example.com',
    '$argon2id$v=19$m=65536,t=3,p=4$2Jg4yoYoSxG/XBwmyiNSaQ$b3wOE4FhvfPEU0OtWCVpMDhFSTaKJlrKJdcUMxhjYew',
    '3000000012', 'Activo',
    @rol_cliente, @id_cliente_9, NULL, NULL
WHERE NOT EXISTS (SELECT 1 FROM usuarios WHERE correo = 'paola.suarez@example.com');

-- Hernán Darío López Quintero
SET @id_cliente_10 := COALESCE(
    (SELECT cliente_idCliente FROM usuarios WHERE correo = 'hernan.lopez@example.com' AND cliente_idCliente IS NOT NULL ORDER BY idUsuario LIMIT 1),
    (SELECT COALESCE(MAX(idCliente), 0) + 1 FROM clientes)
);
INSERT INTO clientes (idCliente, tipoCliente, direccion)
SELECT @id_cliente_10, 'Ocasional', 'Calle 8 # 14-48, Barrio Quintanares, Soacha, Cundinamarca'
WHERE NOT EXISTS (SELECT 1 FROM clientes WHERE idCliente = @id_cliente_10);
INSERT INTO usuarios (
    nombre, apellido, correo, contrasena, telefono, estado,
    Rol_idRol, cliente_idCliente, panadero_idPanadero, domiciliario_idDomiciliario
)
SELECT
    'Hernán Darío', 'López Quintero', 'hernan.lopez@example.com',
    '$argon2id$v=19$m=65536,t=3,p=4$2Jg4yoYoSxG/XBwmyiNSaQ$b3wOE4FhvfPEU0OtWCVpMDhFSTaKJlrKJdcUMxhjYew',
    '3000000013', 'Inactivo',
    @rol_cliente, @id_cliente_10, NULL, NULL
WHERE NOT EXISTS (SELECT 1 FROM usuarios WHERE correo = 'hernan.lopez@example.com');

-- ============================================================
-- 3. PANADEROS + USUARIOS (rol Panadero)
-- ============================================================

-- Jeison Alejandro Díaz Acosta
SET @id_panadero_1 := COALESCE(
    (SELECT panadero_idPanadero FROM usuarios WHERE correo = 'diazacostajeison@gmail.com' AND panadero_idPanadero IS NOT NULL ORDER BY idUsuario LIMIT 1),
    (SELECT COALESCE(MAX(idPanadero), 0) + 1 FROM panaderos)
);
INSERT INTO panaderos (idPanadero, estadoActividad)
SELECT @id_panadero_1, 'En Turno'
WHERE NOT EXISTS (SELECT 1 FROM panaderos WHERE idPanadero = @id_panadero_1);
INSERT INTO usuarios (
    nombre, apellido, correo, contrasena, telefono, estado,
    Rol_idRol, cliente_idCliente, panadero_idPanadero, domiciliario_idDomiciliario
)
SELECT
    'Jeison Alejandro', 'Díaz Acosta', 'diazacostajeison@gmail.com',
    '$argon2id$v=19$m=65536,t=3,p=4$2Jg4yoYoSxG/XBwmyiNSaQ$b3wOE4FhvfPEU0OtWCVpMDhFSTaKJlrKJdcUMxhjYew',
    '3000000003', 'Activo',
    @rol_panadero, NULL, @id_panadero_1, NULL
WHERE NOT EXISTS (SELECT 1 FROM usuarios WHERE correo = 'diazacostajeison@gmail.com');

-- Carlos Eduardo Pinzón Roa
SET @id_panadero_2 := COALESCE(
    (SELECT panadero_idPanadero FROM usuarios WHERE correo = 'carlos.pinzon@example.com' AND panadero_idPanadero IS NOT NULL ORDER BY idUsuario LIMIT 1),
    (SELECT COALESCE(MAX(idPanadero), 0) + 1 FROM panaderos)
);
INSERT INTO panaderos (idPanadero, estadoActividad)
SELECT @id_panadero_2, 'En Turno'
WHERE NOT EXISTS (SELECT 1 FROM panaderos WHERE idPanadero = @id_panadero_2);
INSERT INTO usuarios (
    nombre, apellido, correo, contrasena, telefono, estado,
    Rol_idRol, cliente_idCliente, panadero_idPanadero, domiciliario_idDomiciliario
)
SELECT
    'Carlos Eduardo', 'Pinzón Roa', 'carlos.pinzon@example.com',
    '$argon2id$v=19$m=65536,t=3,p=4$2Jg4yoYoSxG/XBwmyiNSaQ$b3wOE4FhvfPEU0OtWCVpMDhFSTaKJlrKJdcUMxhjYew',
    '3000000014', 'Activo',
    @rol_panadero, NULL, @id_panadero_2, NULL
WHERE NOT EXISTS (SELECT 1 FROM usuarios WHERE correo = 'carlos.pinzon@example.com');

-- María Fernanda Gómez Lara
SET @id_panadero_3 := COALESCE(
    (SELECT panadero_idPanadero FROM usuarios WHERE correo = 'maria.gomez@example.com' AND panadero_idPanadero IS NOT NULL ORDER BY idUsuario LIMIT 1),
    (SELECT COALESCE(MAX(idPanadero), 0) + 1 FROM panaderos)
);
INSERT INTO panaderos (idPanadero, estadoActividad)
SELECT @id_panadero_3, 'En Turno'
WHERE NOT EXISTS (SELECT 1 FROM panaderos WHERE idPanadero = @id_panadero_3);
INSERT INTO usuarios (
    nombre, apellido, correo, contrasena, telefono, estado,
    Rol_idRol, cliente_idCliente, panadero_idPanadero, domiciliario_idDomiciliario
)
SELECT
    'María Fernanda', 'Gómez Lara', 'maria.gomez@example.com',
    '$argon2id$v=19$m=65536,t=3,p=4$2Jg4yoYoSxG/XBwmyiNSaQ$b3wOE4FhvfPEU0OtWCVpMDhFSTaKJlrKJdcUMxhjYew',
    '3000000015', 'Activo',
    @rol_panadero, NULL, @id_panadero_3, NULL
WHERE NOT EXISTS (SELECT 1 FROM usuarios WHERE correo = 'maria.gomez@example.com');

-- Luis Alberto Duarte Silva
SET @id_panadero_4 := COALESCE(
    (SELECT panadero_idPanadero FROM usuarios WHERE correo = 'luis.duarte@example.com' AND panadero_idPanadero IS NOT NULL ORDER BY idUsuario LIMIT 1),
    (SELECT COALESCE(MAX(idPanadero), 0) + 1 FROM panaderos)
);
INSERT INTO panaderos (idPanadero, estadoActividad)
SELECT @id_panadero_4, 'En Turno'
WHERE NOT EXISTS (SELECT 1 FROM panaderos WHERE idPanadero = @id_panadero_4);
INSERT INTO usuarios (
    nombre, apellido, correo, contrasena, telefono, estado,
    Rol_idRol, cliente_idCliente, panadero_idPanadero, domiciliario_idDomiciliario
)
SELECT
    'Luis Alberto', 'Duarte Silva', 'luis.duarte@example.com',
    '$argon2id$v=19$m=65536,t=3,p=4$2Jg4yoYoSxG/XBwmyiNSaQ$b3wOE4FhvfPEU0OtWCVpMDhFSTaKJlrKJdcUMxhjYew',
    '3000000016', 'Activo',
    @rol_panadero, NULL, @id_panadero_4, NULL
WHERE NOT EXISTS (SELECT 1 FROM usuarios WHERE correo = 'luis.duarte@example.com');

-- Yesenia Cortés Ruiz
SET @id_panadero_5 := COALESCE(
    (SELECT panadero_idPanadero FROM usuarios WHERE correo = 'yesenia.cortes@example.com' AND panadero_idPanadero IS NOT NULL ORDER BY idUsuario LIMIT 1),
    (SELECT COALESCE(MAX(idPanadero), 0) + 1 FROM panaderos)
);
INSERT INTO panaderos (idPanadero, estadoActividad)
SELECT @id_panadero_5, 'Descanso'
WHERE NOT EXISTS (SELECT 1 FROM panaderos WHERE idPanadero = @id_panadero_5);
INSERT INTO usuarios (
    nombre, apellido, correo, contrasena, telefono, estado,
    Rol_idRol, cliente_idCliente, panadero_idPanadero, domiciliario_idDomiciliario
)
SELECT
    'Yesenia', 'Cortés Ruiz', 'yesenia.cortes@example.com',
    '$argon2id$v=19$m=65536,t=3,p=4$2Jg4yoYoSxG/XBwmyiNSaQ$b3wOE4FhvfPEU0OtWCVpMDhFSTaKJlrKJdcUMxhjYew',
    '3000000017', 'Activo',
    @rol_panadero, NULL, @id_panadero_5, NULL
WHERE NOT EXISTS (SELECT 1 FROM usuarios WHERE correo = 'yesenia.cortes@example.com');

-- Wilson Armando Barrera Niño
SET @id_panadero_6 := COALESCE(
    (SELECT panadero_idPanadero FROM usuarios WHERE correo = 'wilson.barrera@example.com' AND panadero_idPanadero IS NOT NULL ORDER BY idUsuario LIMIT 1),
    (SELECT COALESCE(MAX(idPanadero), 0) + 1 FROM panaderos)
);
INSERT INTO panaderos (idPanadero, estadoActividad)
SELECT @id_panadero_6, 'En Turno'
WHERE NOT EXISTS (SELECT 1 FROM panaderos WHERE idPanadero = @id_panadero_6);
INSERT INTO usuarios (
    nombre, apellido, correo, contrasena, telefono, estado,
    Rol_idRol, cliente_idCliente, panadero_idPanadero, domiciliario_idDomiciliario
)
SELECT
    'Wilson Armando', 'Barrera Niño', 'wilson.barrera@example.com',
    '$argon2id$v=19$m=65536,t=3,p=4$2Jg4yoYoSxG/XBwmyiNSaQ$b3wOE4FhvfPEU0OtWCVpMDhFSTaKJlrKJdcUMxhjYew',
    '3000000018', 'Activo',
    @rol_panadero, NULL, @id_panadero_6, NULL
WHERE NOT EXISTS (SELECT 1 FROM usuarios WHERE correo = 'wilson.barrera@example.com');

-- Gloria Patricia Salamanca Díaz
SET @id_panadero_7 := COALESCE(
    (SELECT panadero_idPanadero FROM usuarios WHERE correo = 'gloria.salamanca@example.com' AND panadero_idPanadero IS NOT NULL ORDER BY idUsuario LIMIT 1),
    (SELECT COALESCE(MAX(idPanadero), 0) + 1 FROM panaderos)
);
INSERT INTO panaderos (idPanadero, estadoActividad)
SELECT @id_panadero_7, 'Descanso'
WHERE NOT EXISTS (SELECT 1 FROM panaderos WHERE idPanadero = @id_panadero_7);
INSERT INTO usuarios (
    nombre, apellido, correo, contrasena, telefono, estado,
    Rol_idRol, cliente_idCliente, panadero_idPanadero, domiciliario_idDomiciliario
)
SELECT
    'Gloria Patricia', 'Salamanca Díaz', 'gloria.salamanca@example.com',
    '$argon2id$v=19$m=65536,t=3,p=4$2Jg4yoYoSxG/XBwmyiNSaQ$b3wOE4FhvfPEU0OtWCVpMDhFSTaKJlrKJdcUMxhjYew',
    '3000000019', 'Activo',
    @rol_panadero, NULL, @id_panadero_7, NULL
WHERE NOT EXISTS (SELECT 1 FROM usuarios WHERE correo = 'gloria.salamanca@example.com');

-- Edwin Mauricio Acevedo Prieto
SET @id_panadero_8 := COALESCE(
    (SELECT panadero_idPanadero FROM usuarios WHERE correo = 'edwin.acevedo@example.com' AND panadero_idPanadero IS NOT NULL ORDER BY idUsuario LIMIT 1),
    (SELECT COALESCE(MAX(idPanadero), 0) + 1 FROM panaderos)
);
INSERT INTO panaderos (idPanadero, estadoActividad)
SELECT @id_panadero_8, 'En Turno'
WHERE NOT EXISTS (SELECT 1 FROM panaderos WHERE idPanadero = @id_panadero_8);
INSERT INTO usuarios (
    nombre, apellido, correo, contrasena, telefono, estado,
    Rol_idRol, cliente_idCliente, panadero_idPanadero, domiciliario_idDomiciliario
)
SELECT
    'Edwin Mauricio', 'Acevedo Prieto', 'edwin.acevedo@example.com',
    '$argon2id$v=19$m=65536,t=3,p=4$2Jg4yoYoSxG/XBwmyiNSaQ$b3wOE4FhvfPEU0OtWCVpMDhFSTaKJlrKJdcUMxhjYew',
    '3000000020', 'Activo',
    @rol_panadero, NULL, @id_panadero_8, NULL
WHERE NOT EXISTS (SELECT 1 FROM usuarios WHERE correo = 'edwin.acevedo@example.com');

-- Nancy Yaneth Lozano Bernal
SET @id_panadero_9 := COALESCE(
    (SELECT panadero_idPanadero FROM usuarios WHERE correo = 'nancy.lozano@example.com' AND panadero_idPanadero IS NOT NULL ORDER BY idUsuario LIMIT 1),
    (SELECT COALESCE(MAX(idPanadero), 0) + 1 FROM panaderos)
);
INSERT INTO panaderos (idPanadero, estadoActividad)
SELECT @id_panadero_9, 'Descanso'
WHERE NOT EXISTS (SELECT 1 FROM panaderos WHERE idPanadero = @id_panadero_9);
INSERT INTO usuarios (
    nombre, apellido, correo, contrasena, telefono, estado,
    Rol_idRol, cliente_idCliente, panadero_idPanadero, domiciliario_idDomiciliario
)
SELECT
    'Nancy Yaneth', 'Lozano Bernal', 'nancy.lozano@example.com',
    '$argon2id$v=19$m=65536,t=3,p=4$2Jg4yoYoSxG/XBwmyiNSaQ$b3wOE4FhvfPEU0OtWCVpMDhFSTaKJlrKJdcUMxhjYew',
    '3000000021', 'Activo',
    @rol_panadero, NULL, @id_panadero_9, NULL
WHERE NOT EXISTS (SELECT 1 FROM usuarios WHERE correo = 'nancy.lozano@example.com');

-- Óscar Iván Medina Cruz
SET @id_panadero_10 := COALESCE(
    (SELECT panadero_idPanadero FROM usuarios WHERE correo = 'oscar.medina@example.com' AND panadero_idPanadero IS NOT NULL ORDER BY idUsuario LIMIT 1),
    (SELECT COALESCE(MAX(idPanadero), 0) + 1 FROM panaderos)
);
INSERT INTO panaderos (idPanadero, estadoActividad)
SELECT @id_panadero_10, 'Inactivo'
WHERE NOT EXISTS (SELECT 1 FROM panaderos WHERE idPanadero = @id_panadero_10);
INSERT INTO usuarios (
    nombre, apellido, correo, contrasena, telefono, estado,
    Rol_idRol, cliente_idCliente, panadero_idPanadero, domiciliario_idDomiciliario
)
SELECT
    'Óscar Iván', 'Medina Cruz', 'oscar.medina@example.com',
    '$argon2id$v=19$m=65536,t=3,p=4$2Jg4yoYoSxG/XBwmyiNSaQ$b3wOE4FhvfPEU0OtWCVpMDhFSTaKJlrKJdcUMxhjYew',
    '3000000022', 'Inactivo',
    @rol_panadero, NULL, @id_panadero_10, NULL
WHERE NOT EXISTS (SELECT 1 FROM usuarios WHERE correo = 'oscar.medina@example.com');

-- ============================================================
-- 4. DOMICILIARIOS + USUARIOS (rol Domiciliario)
-- ============================================================

-- Brayan Sneyder Devia Muñoz
SET @id_domiciliario_1 := COALESCE(
    (SELECT domiciliario_idDomiciliario FROM usuarios WHERE correo = 'sneydermunos0@gmail.com' AND domiciliario_idDomiciliario IS NOT NULL ORDER BY idUsuario LIMIT 1),
    (SELECT COALESCE(MAX(idDomiciliario), 0) + 1 FROM domiciliarios)
);
INSERT INTO domiciliarios (idDomiciliario, estadoDisponibilidad)
SELECT @id_domiciliario_1, 'Libre'
WHERE NOT EXISTS (SELECT 1 FROM domiciliarios WHERE idDomiciliario = @id_domiciliario_1);
INSERT INTO usuarios (
    nombre, apellido, correo, contrasena, telefono, estado,
    Rol_idRol, cliente_idCliente, panadero_idPanadero, domiciliario_idDomiciliario
)
SELECT
    'Brayan Sneyder', 'Devia Muñoz', 'sneydermunos0@gmail.com',
    '$argon2id$v=19$m=65536,t=3,p=4$2Jg4yoYoSxG/XBwmyiNSaQ$b3wOE4FhvfPEU0OtWCVpMDhFSTaKJlrKJdcUMxhjYew',
    '3000000002', 'Activo',
    @rol_domiciliario, NULL, NULL, @id_domiciliario_1
WHERE NOT EXISTS (SELECT 1 FROM usuarios WHERE correo = 'sneydermunos0@gmail.com');

-- Jhon Fredy Aguirre Mora
SET @id_domiciliario_2 := COALESCE(
    (SELECT domiciliario_idDomiciliario FROM usuarios WHERE correo = 'jhon.aguirre@example.com' AND domiciliario_idDomiciliario IS NOT NULL ORDER BY idUsuario LIMIT 1),
    (SELECT COALESCE(MAX(idDomiciliario), 0) + 1 FROM domiciliarios)
);
INSERT INTO domiciliarios (idDomiciliario, estadoDisponibilidad)
SELECT @id_domiciliario_2, 'Ocupado'
WHERE NOT EXISTS (SELECT 1 FROM domiciliarios WHERE idDomiciliario = @id_domiciliario_2);
INSERT INTO usuarios (
    nombre, apellido, correo, contrasena, telefono, estado,
    Rol_idRol, cliente_idCliente, panadero_idPanadero, domiciliario_idDomiciliario
)
SELECT
    'Jhon Fredy', 'Aguirre Mora', 'jhon.aguirre@example.com',
    '$argon2id$v=19$m=65536,t=3,p=4$2Jg4yoYoSxG/XBwmyiNSaQ$b3wOE4FhvfPEU0OtWCVpMDhFSTaKJlrKJdcUMxhjYew',
    '3000000023', 'Activo',
    @rol_domiciliario, NULL, NULL, @id_domiciliario_2
WHERE NOT EXISTS (SELECT 1 FROM usuarios WHERE correo = 'jhon.aguirre@example.com');

-- Nicolás Ferreira Cano
SET @id_domiciliario_3 := COALESCE(
    (SELECT domiciliario_idDomiciliario FROM usuarios WHERE correo = 'nicolas.ferreira@example.com' AND domiciliario_idDomiciliario IS NOT NULL ORDER BY idUsuario LIMIT 1),
    (SELECT COALESCE(MAX(idDomiciliario), 0) + 1 FROM domiciliarios)
);
INSERT INTO domiciliarios (idDomiciliario, estadoDisponibilidad)
SELECT @id_domiciliario_3, 'Libre'
WHERE NOT EXISTS (SELECT 1 FROM domiciliarios WHERE idDomiciliario = @id_domiciliario_3);
INSERT INTO usuarios (
    nombre, apellido, correo, contrasena, telefono, estado,
    Rol_idRol, cliente_idCliente, panadero_idPanadero, domiciliario_idDomiciliario
)
SELECT
    'Nicolás', 'Ferreira Cano', 'nicolas.ferreira@example.com',
    '$argon2id$v=19$m=65536,t=3,p=4$2Jg4yoYoSxG/XBwmyiNSaQ$b3wOE4FhvfPEU0OtWCVpMDhFSTaKJlrKJdcUMxhjYew',
    '3000000024', 'Activo',
    @rol_domiciliario, NULL, NULL, @id_domiciliario_3
WHERE NOT EXISTS (SELECT 1 FROM usuarios WHERE correo = 'nicolas.ferreira@example.com');

-- Daniel Santiago Poveda Rey
SET @id_domiciliario_4 := COALESCE(
    (SELECT domiciliario_idDomiciliario FROM usuarios WHERE correo = 'daniel.poveda@example.com' AND domiciliario_idDomiciliario IS NOT NULL ORDER BY idUsuario LIMIT 1),
    (SELECT COALESCE(MAX(idDomiciliario), 0) + 1 FROM domiciliarios)
);
INSERT INTO domiciliarios (idDomiciliario, estadoDisponibilidad)
SELECT @id_domiciliario_4, 'Libre'
WHERE NOT EXISTS (SELECT 1 FROM domiciliarios WHERE idDomiciliario = @id_domiciliario_4);
INSERT INTO usuarios (
    nombre, apellido, correo, contrasena, telefono, estado,
    Rol_idRol, cliente_idCliente, panadero_idPanadero, domiciliario_idDomiciliario
)
SELECT
    'Daniel Santiago', 'Poveda Rey', 'daniel.poveda@example.com',
    '$argon2id$v=19$m=65536,t=3,p=4$2Jg4yoYoSxG/XBwmyiNSaQ$b3wOE4FhvfPEU0OtWCVpMDhFSTaKJlrKJdcUMxhjYew',
    '3000000025', 'Activo',
    @rol_domiciliario, NULL, NULL, @id_domiciliario_4
WHERE NOT EXISTS (SELECT 1 FROM usuarios WHERE correo = 'daniel.poveda@example.com');

-- Cristian Camilo Ariza Peña
SET @id_domiciliario_5 := COALESCE(
    (SELECT domiciliario_idDomiciliario FROM usuarios WHERE correo = 'cristian.ariza@example.com' AND domiciliario_idDomiciliario IS NOT NULL ORDER BY idUsuario LIMIT 1),
    (SELECT COALESCE(MAX(idDomiciliario), 0) + 1 FROM domiciliarios)
);
INSERT INTO domiciliarios (idDomiciliario, estadoDisponibilidad)
SELECT @id_domiciliario_5, 'Libre'
WHERE NOT EXISTS (SELECT 1 FROM domiciliarios WHERE idDomiciliario = @id_domiciliario_5);
INSERT INTO usuarios (
    nombre, apellido, correo, contrasena, telefono, estado,
    Rol_idRol, cliente_idCliente, panadero_idPanadero, domiciliario_idDomiciliario
)
SELECT
    'Cristian Camilo', 'Ariza Peña', 'cristian.ariza@example.com',
    '$argon2id$v=19$m=65536,t=3,p=4$2Jg4yoYoSxG/XBwmyiNSaQ$b3wOE4FhvfPEU0OtWCVpMDhFSTaKJlrKJdcUMxhjYew',
    '3000000026', 'Activo',
    @rol_domiciliario, NULL, NULL, @id_domiciliario_5
WHERE NOT EXISTS (SELECT 1 FROM usuarios WHERE correo = 'cristian.ariza@example.com');

-- Sebastián Quevedo Lugo
SET @id_domiciliario_6 := COALESCE(
    (SELECT domiciliario_idDomiciliario FROM usuarios WHERE correo = 'sebastian.quevedo@example.com' AND domiciliario_idDomiciliario IS NOT NULL ORDER BY idUsuario LIMIT 1),
    (SELECT COALESCE(MAX(idDomiciliario), 0) + 1 FROM domiciliarios)
);
INSERT INTO domiciliarios (idDomiciliario, estadoDisponibilidad)
SELECT @id_domiciliario_6, 'Libre'
WHERE NOT EXISTS (SELECT 1 FROM domiciliarios WHERE idDomiciliario = @id_domiciliario_6);
INSERT INTO usuarios (
    nombre, apellido, correo, contrasena, telefono, estado,
    Rol_idRol, cliente_idCliente, panadero_idPanadero, domiciliario_idDomiciliario
)
SELECT
    'Sebastián', 'Quevedo Lugo', 'sebastian.quevedo@example.com',
    '$argon2id$v=19$m=65536,t=3,p=4$2Jg4yoYoSxG/XBwmyiNSaQ$b3wOE4FhvfPEU0OtWCVpMDhFSTaKJlrKJdcUMxhjYew',
    '3000000027', 'Activo',
    @rol_domiciliario, NULL, NULL, @id_domiciliario_6
WHERE NOT EXISTS (SELECT 1 FROM usuarios WHERE correo = 'sebastian.quevedo@example.com');

-- Fabián Andrés Orjuela Páez
SET @id_domiciliario_7 := COALESCE(
    (SELECT domiciliario_idDomiciliario FROM usuarios WHERE correo = 'fabian.orjuela@example.com' AND domiciliario_idDomiciliario IS NOT NULL ORDER BY idUsuario LIMIT 1),
    (SELECT COALESCE(MAX(idDomiciliario), 0) + 1 FROM domiciliarios)
);
INSERT INTO domiciliarios (idDomiciliario, estadoDisponibilidad)
SELECT @id_domiciliario_7, 'Libre'
WHERE NOT EXISTS (SELECT 1 FROM domiciliarios WHERE idDomiciliario = @id_domiciliario_7);
INSERT INTO usuarios (
    nombre, apellido, correo, contrasena, telefono, estado,
    Rol_idRol, cliente_idCliente, panadero_idPanadero, domiciliario_idDomiciliario
)
SELECT
    'Fabián Andrés', 'Orjuela Páez', 'fabian.orjuela@example.com',
    '$argon2id$v=19$m=65536,t=3,p=4$2Jg4yoYoSxG/XBwmyiNSaQ$b3wOE4FhvfPEU0OtWCVpMDhFSTaKJlrKJdcUMxhjYew',
    '3000000028', 'Activo',
    @rol_domiciliario, NULL, NULL, @id_domiciliario_7
WHERE NOT EXISTS (SELECT 1 FROM usuarios WHERE correo = 'fabian.orjuela@example.com');

-- Mateo Ladino Vega
SET @id_domiciliario_8 := COALESCE(
    (SELECT domiciliario_idDomiciliario FROM usuarios WHERE correo = 'mateo.ladino@example.com' AND domiciliario_idDomiciliario IS NOT NULL ORDER BY idUsuario LIMIT 1),
    (SELECT COALESCE(MAX(idDomiciliario), 0) + 1 FROM domiciliarios)
);
INSERT INTO domiciliarios (idDomiciliario, estadoDisponibilidad)
SELECT @id_domiciliario_8, 'Libre'
WHERE NOT EXISTS (SELECT 1 FROM domiciliarios WHERE idDomiciliario = @id_domiciliario_8);
INSERT INTO usuarios (
    nombre, apellido, correo, contrasena, telefono, estado,
    Rol_idRol, cliente_idCliente, panadero_idPanadero, domiciliario_idDomiciliario
)
SELECT
    'Mateo', 'Ladino Vega', 'mateo.ladino@example.com',
    '$argon2id$v=19$m=65536,t=3,p=4$2Jg4yoYoSxG/XBwmyiNSaQ$b3wOE4FhvfPEU0OtWCVpMDhFSTaKJlrKJdcUMxhjYew',
    '3000000029', 'Activo',
    @rol_domiciliario, NULL, NULL, @id_domiciliario_8
WHERE NOT EXISTS (SELECT 1 FROM usuarios WHERE correo = 'mateo.ladino@example.com');

-- Esteban Cifuentes Mora
SET @id_domiciliario_9 := COALESCE(
    (SELECT domiciliario_idDomiciliario FROM usuarios WHERE correo = 'esteban.cifuentes@example.com' AND domiciliario_idDomiciliario IS NOT NULL ORDER BY idUsuario LIMIT 1),
    (SELECT COALESCE(MAX(idDomiciliario), 0) + 1 FROM domiciliarios)
);
INSERT INTO domiciliarios (idDomiciliario, estadoDisponibilidad)
SELECT @id_domiciliario_9, 'Libre'
WHERE NOT EXISTS (SELECT 1 FROM domiciliarios WHERE idDomiciliario = @id_domiciliario_9);
INSERT INTO usuarios (
    nombre, apellido, correo, contrasena, telefono, estado,
    Rol_idRol, cliente_idCliente, panadero_idPanadero, domiciliario_idDomiciliario
)
SELECT
    'Esteban', 'Cifuentes Mora', 'esteban.cifuentes@example.com',
    '$argon2id$v=19$m=65536,t=3,p=4$2Jg4yoYoSxG/XBwmyiNSaQ$b3wOE4FhvfPEU0OtWCVpMDhFSTaKJlrKJdcUMxhjYew',
    '3000000030', 'Activo',
    @rol_domiciliario, NULL, NULL, @id_domiciliario_9
WHERE NOT EXISTS (SELECT 1 FROM usuarios WHERE correo = 'esteban.cifuentes@example.com');

-- Ricardo Beltrán Soto
SET @id_domiciliario_10 := COALESCE(
    (SELECT domiciliario_idDomiciliario FROM usuarios WHERE correo = 'ricardo.beltran@example.com' AND domiciliario_idDomiciliario IS NOT NULL ORDER BY idUsuario LIMIT 1),
    (SELECT COALESCE(MAX(idDomiciliario), 0) + 1 FROM domiciliarios)
);
INSERT INTO domiciliarios (idDomiciliario, estadoDisponibilidad)
SELECT @id_domiciliario_10, 'Inactivo'
WHERE NOT EXISTS (SELECT 1 FROM domiciliarios WHERE idDomiciliario = @id_domiciliario_10);
INSERT INTO usuarios (
    nombre, apellido, correo, contrasena, telefono, estado,
    Rol_idRol, cliente_idCliente, panadero_idPanadero, domiciliario_idDomiciliario
)
SELECT
    'Ricardo', 'Beltrán Soto', 'ricardo.beltran@example.com',
    '$argon2id$v=19$m=65536,t=3,p=4$2Jg4yoYoSxG/XBwmyiNSaQ$b3wOE4FhvfPEU0OtWCVpMDhFSTaKJlrKJdcUMxhjYew',
    '3000000031', 'Inactivo',
    @rol_domiciliario, NULL, NULL, @id_domiciliario_10
WHERE NOT EXISTS (SELECT 1 FROM usuarios WHERE correo = 'ricardo.beltran@example.com');

-- ============================================================
-- 4.1 USUARIO ADMINISTRADOR (sin perfil específico)
-- ============================================================

INSERT INTO usuarios (
    nombre, apellido, correo, contrasena, telefono, estado,
    Rol_idRol, cliente_idCliente, panadero_idPanadero, domiciliario_idDomiciliario
)
SELECT
    'Brandon Duvan', 'Guevara Rodriguez', 'brandonduv007@gmail.com',
    '$argon2id$v=19$m=65536,t=3,p=4$2Jg4yoYoSxG/XBwmyiNSaQ$b3wOE4FhvfPEU0OtWCVpMDhFSTaKJlrKJdcUMxhjYew',
    '3000000004', 'Activo',
    @rol_administrador, NULL, NULL, NULL
WHERE NOT EXISTS (SELECT 1 FROM usuarios WHERE correo = 'brandonduv007@gmail.com');

-- ============================================================
-- 5. PRODUCTOS
-- Catálogo real de Oro Pan (fábrica de pan): categorías Pan y Dulce.
-- Incluye un producto AGOTADO y uno INACTIVO para probar alertas.
-- ============================================================

INSERT INTO productos (nombre, precio, estado, categoria, descripcion)
SELECT 'Pan Hojaldre', 2500.00, 'Disponible', 'Pan', 'Pan de masa laminada, crocante por fuera y suave por dentro.'
WHERE NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Pan Hojaldre');

INSERT INTO productos (nombre, precio, estado, categoria, descripcion)
SELECT 'Pan Blandito', 1500.00, 'Disponible', 'Pan', 'Pan suave de miga esponjosa para el desayuno.'
WHERE NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Pan Blandito');

INSERT INTO productos (nombre, precio, estado, categoria, descripcion)
SELECT 'Pan Costeño', 2000.00, 'Disponible', 'Pan', 'Pan costeño de masa ligeramente dulce y corteza dorada.'
WHERE NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Pan Costeño');

INSERT INTO productos (nombre, precio, estado, categoria, descripcion)
SELECT 'Mogolla Negra', 1800.00, 'AGOTADO', 'Pan', 'Mogolla integral oscura, ideal para acompañar comidas.'
WHERE NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Mogolla Negra');

INSERT INTO productos (nombre, precio, estado, categoria, descripcion)
SELECT 'Pan Rollo', 1500.00, 'Disponible', 'Pan', 'Pan enrollado de miga tierna.'
WHERE NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Pan Rollo');

INSERT INTO productos (nombre, precio, estado, categoria, descripcion)
SELECT 'Pan Queso', 2000.00, 'Disponible', 'Pan', 'Pan relleno de queso, horneado al momento.'
WHERE NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Pan Queso');

INSERT INTO productos (nombre, precio, estado, categoria, descripcion)
SELECT 'Pan Baguette', 3000.00, 'Disponible', 'Pan', 'Baguette de corteza crujiente y miga alveolada.'
WHERE NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Pan Baguette');

INSERT INTO productos (nombre, precio, estado, categoria, descripcion)
SELECT 'Pan Campesino', 3500.00, 'Disponible', 'Pan', 'Pan rústico de masa fermentada y corteza gruesa.'
WHERE NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Pan Campesino');

INSERT INTO productos (nombre, precio, estado, categoria, descripcion)
SELECT 'Roscón de Arequipe', 2200.00, 'Disponible', 'Dulce', 'Roscón relleno de arequipe.'
WHERE NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Roscón de Arequipe');

INSERT INTO productos (nombre, precio, estado, categoria, descripcion)
SELECT 'Lenguas', 1500.00, 'INACTIVO', 'Dulce', 'Hojaldre dulce en forma de lengua con azúcar.'
WHERE NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Lenguas');

-- ============================================================
-- 6. INVENTARIOS (uno por producto; Roscón bajo stock mínimo,
-- Mogolla Negra en 0 por estar AGOTADO)
-- ============================================================

INSERT INTO inventarios (stockMinimo, stockActual, producto_idProducto)
SELECT 20, 80, p.idProducto
FROM productos p
WHERE p.nombre = 'Pan Hojaldre'
  AND p.idProducto = (SELECT MIN(p2.idProducto) FROM productos p2 WHERE p2.nombre = p.nombre)
  AND NOT EXISTS (SELECT 1 FROM inventarios i WHERE i.producto_idProducto = p.idProducto);

INSERT INTO inventarios (stockMinimo, stockActual, producto_idProducto)
SELECT 30, 150, p.idProducto
FROM productos p
WHERE p.nombre = 'Pan Blandito'
  AND p.idProducto = (SELECT MIN(p2.idProducto) FROM productos p2 WHERE p2.nombre = p.nombre)
  AND NOT EXISTS (SELECT 1 FROM inventarios i WHERE i.producto_idProducto = p.idProducto);

INSERT INTO inventarios (stockMinimo, stockActual, producto_idProducto)
SELECT 20, 90, p.idProducto
FROM productos p
WHERE p.nombre = 'Pan Costeño'
  AND p.idProducto = (SELECT MIN(p2.idProducto) FROM productos p2 WHERE p2.nombre = p.nombre)
  AND NOT EXISTS (SELECT 1 FROM inventarios i WHERE i.producto_idProducto = p.idProducto);

INSERT INTO inventarios (stockMinimo, stockActual, producto_idProducto)
SELECT 15, 0, p.idProducto
FROM productos p
WHERE p.nombre = 'Mogolla Negra'
  AND p.idProducto = (SELECT MIN(p2.idProducto) FROM productos p2 WHERE p2.nombre = p.nombre)
  AND NOT EXISTS (SELECT 1 FROM inventarios i WHERE i.producto_idProducto = p.idProducto);

INSERT INTO inventarios (stockMinimo, stockActual, producto_idProducto)
SELECT 25, 110, p.idProducto
FROM productos p
WHERE p.nombre = 'Pan Rollo'
  AND p.idProducto = (SELECT MIN(p2.idProducto) FROM productos p2 WHERE p2.nombre = p.nombre)
  AND NOT EXISTS (SELECT 1 FROM inventarios i WHERE i.producto_idProducto = p.idProducto);

INSERT INTO inventarios (stockMinimo, stockActual, producto_idProducto)
SELECT 15, 60, p.idProducto
FROM productos p
WHERE p.nombre = 'Pan Queso'
  AND p.idProducto = (SELECT MIN(p2.idProducto) FROM productos p2 WHERE p2.nombre = p.nombre)
  AND NOT EXISTS (SELECT 1 FROM inventarios i WHERE i.producto_idProducto = p.idProducto);

INSERT INTO inventarios (stockMinimo, stockActual, producto_idProducto)
SELECT 20, 95, p.idProducto
FROM productos p
WHERE p.nombre = 'Pan Baguette'
  AND p.idProducto = (SELECT MIN(p2.idProducto) FROM productos p2 WHERE p2.nombre = p.nombre)
  AND NOT EXISTS (SELECT 1 FROM inventarios i WHERE i.producto_idProducto = p.idProducto);

INSERT INTO inventarios (stockMinimo, stockActual, producto_idProducto)
SELECT 10, 70, p.idProducto
FROM productos p
WHERE p.nombre = 'Pan Campesino'
  AND p.idProducto = (SELECT MIN(p2.idProducto) FROM productos p2 WHERE p2.nombre = p.nombre)
  AND NOT EXISTS (SELECT 1 FROM inventarios i WHERE i.producto_idProducto = p.idProducto);

INSERT INTO inventarios (stockMinimo, stockActual, producto_idProducto)
SELECT 15, 12, p.idProducto
FROM productos p
WHERE p.nombre = 'Roscón de Arequipe'
  AND p.idProducto = (SELECT MIN(p2.idProducto) FROM productos p2 WHERE p2.nombre = p.nombre)
  AND NOT EXISTS (SELECT 1 FROM inventarios i WHERE i.producto_idProducto = p.idProducto);

INSERT INTO inventarios (stockMinimo, stockActual, producto_idProducto)
SELECT 10, 25, p.idProducto
FROM productos p
WHERE p.nombre = 'Lenguas'
  AND p.idProducto = (SELECT MIN(p2.idProducto) FROM productos p2 WHERE p2.nombre = p.nombre)
  AND NOT EXISTS (SELECT 1 FROM inventarios i WHERE i.producto_idProducto = p.idProducto);

-- ============================================================
-- 7. MOVIMIENTOS (ENTRADA = producción, SALIDA = despacho)
-- ============================================================

INSERT INTO movimientos (tipoMovimiento, cantidad, fechaHora, panadero_idPanadero, producto_idProducto)
SELECT 'ENTRADA', 200, '2026-11-24 05:00:00', u.panadero_idPanadero, p.idProducto
FROM usuarios u
INNER JOIN panaderos pa ON pa.idPanadero = u.panadero_idPanadero
INNER JOIN productos p ON p.nombre = 'Pan Blandito'
WHERE u.correo = 'diazacostajeison@gmail.com'
  AND p.idProducto = (SELECT MIN(p2.idProducto) FROM productos p2 WHERE p2.nombre = 'Pan Blandito')
  AND NOT EXISTS (
      SELECT 1 FROM movimientos m
      WHERE m.tipoMovimiento = 'ENTRADA'
        AND m.cantidad = 200
        AND m.fechaHora = '2026-11-24 05:00:00'
        AND m.panadero_idPanadero = u.panadero_idPanadero
        AND m.producto_idProducto = p.idProducto
  );

INSERT INTO movimientos (tipoMovimiento, cantidad, fechaHora, panadero_idPanadero, producto_idProducto)
SELECT 'ENTRADA', 150, '2026-11-24 05:30:00', u.panadero_idPanadero, p.idProducto
FROM usuarios u
INNER JOIN panaderos pa ON pa.idPanadero = u.panadero_idPanadero
INNER JOIN productos p ON p.nombre = 'Pan Hojaldre'
WHERE u.correo = 'carlos.pinzon@example.com'
  AND p.idProducto = (SELECT MIN(p2.idProducto) FROM productos p2 WHERE p2.nombre = 'Pan Hojaldre')
  AND NOT EXISTS (
      SELECT 1 FROM movimientos m
      WHERE m.tipoMovimiento = 'ENTRADA'
        AND m.cantidad = 150
        AND m.fechaHora = '2026-11-24 05:30:00'
        AND m.panadero_idPanadero = u.panadero_idPanadero
        AND m.producto_idProducto = p.idProducto
  );

INSERT INTO movimientos (tipoMovimiento, cantidad, fechaHora, panadero_idPanadero, producto_idProducto)
SELECT 'SALIDA', 5, '2026-11-24 08:10:00', u.panadero_idPanadero, p.idProducto
FROM usuarios u
INNER JOIN panaderos pa ON pa.idPanadero = u.panadero_idPanadero
INNER JOIN productos p ON p.nombre = 'Pan Baguette'
WHERE u.correo = 'diazacostajeison@gmail.com'
  AND p.idProducto = (SELECT MIN(p2.idProducto) FROM productos p2 WHERE p2.nombre = 'Pan Baguette')
  AND NOT EXISTS (
      SELECT 1 FROM movimientos m
      WHERE m.tipoMovimiento = 'SALIDA'
        AND m.cantidad = 5
        AND m.fechaHora = '2026-11-24 08:10:00'
        AND m.panadero_idPanadero = u.panadero_idPanadero
        AND m.producto_idProducto = p.idProducto
  );

INSERT INTO movimientos (tipoMovimiento, cantidad, fechaHora, panadero_idPanadero, producto_idProducto)
SELECT 'SALIDA', 10, '2026-11-24 08:10:00', u.panadero_idPanadero, p.idProducto
FROM usuarios u
INNER JOIN panaderos pa ON pa.idPanadero = u.panadero_idPanadero
INNER JOIN productos p ON p.nombre = 'Pan Blandito'
WHERE u.correo = 'diazacostajeison@gmail.com'
  AND p.idProducto = (SELECT MIN(p2.idProducto) FROM productos p2 WHERE p2.nombre = 'Pan Blandito')
  AND NOT EXISTS (
      SELECT 1 FROM movimientos m
      WHERE m.tipoMovimiento = 'SALIDA'
        AND m.cantidad = 10
        AND m.fechaHora = '2026-11-24 08:10:00'
        AND m.panadero_idPanadero = u.panadero_idPanadero
        AND m.producto_idProducto = p.idProducto
  );

INSERT INTO movimientos (tipoMovimiento, cantidad, fechaHora, panadero_idPanadero, producto_idProducto)
SELECT 'SALIDA', 6, '2026-11-24 09:40:00', u.panadero_idPanadero, p.idProducto
FROM usuarios u
INNER JOIN panaderos pa ON pa.idPanadero = u.panadero_idPanadero
INNER JOIN productos p ON p.nombre = 'Pan Hojaldre'
WHERE u.correo = 'carlos.pinzon@example.com'
  AND p.idProducto = (SELECT MIN(p2.idProducto) FROM productos p2 WHERE p2.nombre = 'Pan Hojaldre')
  AND NOT EXISTS (
      SELECT 1 FROM movimientos m
      WHERE m.tipoMovimiento = 'SALIDA'
        AND m.cantidad = 6
        AND m.fechaHora = '2026-11-24 09:40:00'
        AND m.panadero_idPanadero = u.panadero_idPanadero
        AND m.producto_idProducto = p.idProducto
  );

INSERT INTO movimientos (tipoMovimiento, cantidad, fechaHora, panadero_idPanadero, producto_idProducto)
SELECT 'ENTRADA', 100, '2026-11-25 05:00:00', u.panadero_idPanadero, p.idProducto
FROM usuarios u
INNER JOIN panaderos pa ON pa.idPanadero = u.panadero_idPanadero
INNER JOIN productos p ON p.nombre = 'Pan Baguette'
WHERE u.correo = 'diazacostajeison@gmail.com'
  AND p.idProducto = (SELECT MIN(p2.idProducto) FROM productos p2 WHERE p2.nombre = 'Pan Baguette')
  AND NOT EXISTS (
      SELECT 1 FROM movimientos m
      WHERE m.tipoMovimiento = 'ENTRADA'
        AND m.cantidad = 100
        AND m.fechaHora = '2026-11-25 05:00:00'
        AND m.panadero_idPanadero = u.panadero_idPanadero
        AND m.producto_idProducto = p.idProducto
  );

INSERT INTO movimientos (tipoMovimiento, cantidad, fechaHora, panadero_idPanadero, producto_idProducto)
SELECT 'ENTRADA', 80, '2026-11-25 06:00:00', u.panadero_idPanadero, p.idProducto
FROM usuarios u
INNER JOIN panaderos pa ON pa.idPanadero = u.panadero_idPanadero
INNER JOIN productos p ON p.nombre = 'Pan Campesino'
WHERE u.correo = 'maria.gomez@example.com'
  AND p.idProducto = (SELECT MIN(p2.idProducto) FROM productos p2 WHERE p2.nombre = 'Pan Campesino')
  AND NOT EXISTS (
      SELECT 1 FROM movimientos m
      WHERE m.tipoMovimiento = 'ENTRADA'
        AND m.cantidad = 80
        AND m.fechaHora = '2026-11-25 06:00:00'
        AND m.panadero_idPanadero = u.panadero_idPanadero
        AND m.producto_idProducto = p.idProducto
  );

INSERT INTO movimientos (tipoMovimiento, cantidad, fechaHora, panadero_idPanadero, producto_idProducto)
SELECT 'SALIDA', 8, '2026-11-25 10:10:00', u.panadero_idPanadero, p.idProducto
FROM usuarios u
INNER JOIN panaderos pa ON pa.idPanadero = u.panadero_idPanadero
INNER JOIN productos p ON p.nombre = 'Pan Costeño'
WHERE u.correo = 'maria.gomez@example.com'
  AND p.idProducto = (SELECT MIN(p2.idProducto) FROM productos p2 WHERE p2.nombre = 'Pan Costeño')
  AND NOT EXISTS (
      SELECT 1 FROM movimientos m
      WHERE m.tipoMovimiento = 'SALIDA'
        AND m.cantidad = 8
        AND m.fechaHora = '2026-11-25 10:10:00'
        AND m.panadero_idPanadero = u.panadero_idPanadero
        AND m.producto_idProducto = p.idProducto
  );

INSERT INTO movimientos (tipoMovimiento, cantidad, fechaHora, panadero_idPanadero, producto_idProducto)
SELECT 'ENTRADA', 120, '2026-11-26 05:30:00', u.panadero_idPanadero, p.idProducto
FROM usuarios u
INNER JOIN panaderos pa ON pa.idPanadero = u.panadero_idPanadero
INNER JOIN productos p ON p.nombre = 'Pan Rollo'
WHERE u.correo = 'luis.duarte@example.com'
  AND p.idProducto = (SELECT MIN(p2.idProducto) FROM productos p2 WHERE p2.nombre = 'Pan Rollo')
  AND NOT EXISTS (
      SELECT 1 FROM movimientos m
      WHERE m.tipoMovimiento = 'ENTRADA'
        AND m.cantidad = 120
        AND m.fechaHora = '2026-11-26 05:30:00'
        AND m.panadero_idPanadero = u.panadero_idPanadero
        AND m.producto_idProducto = p.idProducto
  );

INSERT INTO movimientos (tipoMovimiento, cantidad, fechaHora, panadero_idPanadero, producto_idProducto)
SELECT 'ENTRADA', 90, '2026-11-27 05:45:00', u.panadero_idPanadero, p.idProducto
FROM usuarios u
INNER JOIN panaderos pa ON pa.idPanadero = u.panadero_idPanadero
INNER JOIN productos p ON p.nombre = 'Pan Costeño'
WHERE u.correo = 'yesenia.cortes@example.com'
  AND p.idProducto = (SELECT MIN(p2.idProducto) FROM productos p2 WHERE p2.nombre = 'Pan Costeño')
  AND NOT EXISTS (
      SELECT 1 FROM movimientos m
      WHERE m.tipoMovimiento = 'ENTRADA'
        AND m.cantidad = 90
        AND m.fechaHora = '2026-11-27 05:45:00'
        AND m.panadero_idPanadero = u.panadero_idPanadero
        AND m.producto_idProducto = p.idProducto
  );

-- ============================================================
-- 8. PEDIDOS
-- 6 Entregado, 1 En camino, 1 Listo, 1 En preparación, 1 Pendiente.
-- Los pedidos sin domiciliario (En preparación / Pendiente) quedan en NULL.
-- ============================================================

INSERT INTO pedidos (fechaHoraCreacion, fechaHoraEntregaEstimada, estadoPedido, cliente_idCliente, domiciliario_idDomiciliario)
SELECT '2026-11-24 08:00:00', '2026-11-24 09:00:00', 'Entregado', uc.cliente_idCliente, ud.domiciliario_idDomiciliario
FROM usuarios uc
CROSS JOIN usuarios ud
WHERE uc.correo = 'mcrmunoz25@gmail.com'
  AND ud.correo = 'sneydermunos0@gmail.com'
  AND uc.cliente_idCliente IS NOT NULL
  AND ud.domiciliario_idDomiciliario IS NOT NULL
  AND NOT EXISTS (
      SELECT 1 FROM pedidos pe
      WHERE pe.fechaHoraCreacion = '2026-11-24 08:00:00' AND pe.cliente_idCliente = uc.cliente_idCliente
  );

INSERT INTO pedidos (fechaHoraCreacion, fechaHoraEntregaEstimada, estadoPedido, cliente_idCliente, domiciliario_idDomiciliario)
SELECT '2026-11-24 09:30:00', '2026-11-24 10:30:00', 'Entregado', uc.cliente_idCliente, ud.domiciliario_idDomiciliario
FROM usuarios uc
CROSS JOIN usuarios ud
WHERE uc.correo = 'julicahvez12@gmail.com'
  AND ud.correo = 'sneydermunos0@gmail.com'
  AND uc.cliente_idCliente IS NOT NULL
  AND ud.domiciliario_idDomiciliario IS NOT NULL
  AND NOT EXISTS (
      SELECT 1 FROM pedidos pe
      WHERE pe.fechaHoraCreacion = '2026-11-24 09:30:00' AND pe.cliente_idCliente = uc.cliente_idCliente
  );

INSERT INTO pedidos (fechaHoraCreacion, fechaHoraEntregaEstimada, estadoPedido, cliente_idCliente, domiciliario_idDomiciliario)
SELECT '2026-11-25 08:00:00', '2026-11-25 09:00:00', 'Entregado', uc.cliente_idCliente, ud.domiciliario_idDomiciliario
FROM usuarios uc
CROSS JOIN usuarios ud
WHERE uc.correo = 'laura.ramirez@example.com'
  AND ud.correo = 'nicolas.ferreira@example.com'
  AND uc.cliente_idCliente IS NOT NULL
  AND ud.domiciliario_idDomiciliario IS NOT NULL
  AND NOT EXISTS (
      SELECT 1 FROM pedidos pe
      WHERE pe.fechaHoraCreacion = '2026-11-25 08:00:00' AND pe.cliente_idCliente = uc.cliente_idCliente
  );

INSERT INTO pedidos (fechaHoraCreacion, fechaHoraEntregaEstimada, estadoPedido, cliente_idCliente, domiciliario_idDomiciliario)
SELECT '2026-11-25 10:00:00', '2026-11-25 11:00:00', 'Entregado', uc.cliente_idCliente, ud.domiciliario_idDomiciliario
FROM usuarios uc
CROSS JOIN usuarios ud
WHERE uc.correo = 'andres.rojas@example.com'
  AND ud.correo = 'nicolas.ferreira@example.com'
  AND uc.cliente_idCliente IS NOT NULL
  AND ud.domiciliario_idDomiciliario IS NOT NULL
  AND NOT EXISTS (
      SELECT 1 FROM pedidos pe
      WHERE pe.fechaHoraCreacion = '2026-11-25 10:00:00' AND pe.cliente_idCliente = uc.cliente_idCliente
  );

INSERT INTO pedidos (fechaHoraCreacion, fechaHoraEntregaEstimada, estadoPedido, cliente_idCliente, domiciliario_idDomiciliario)
SELECT '2026-11-26 07:45:00', '2026-11-26 08:45:00', 'Entregado', uc.cliente_idCliente, ud.domiciliario_idDomiciliario
FROM usuarios uc
CROSS JOIN usuarios ud
WHERE uc.correo = 'diana.cardenas@example.com'
  AND ud.correo = 'daniel.poveda@example.com'
  AND uc.cliente_idCliente IS NOT NULL
  AND ud.domiciliario_idDomiciliario IS NOT NULL
  AND NOT EXISTS (
      SELECT 1 FROM pedidos pe
      WHERE pe.fechaHoraCreacion = '2026-11-26 07:45:00' AND pe.cliente_idCliente = uc.cliente_idCliente
  );

INSERT INTO pedidos (fechaHoraCreacion, fechaHoraEntregaEstimada, estadoPedido, cliente_idCliente, domiciliario_idDomiciliario)
SELECT '2026-11-27 09:00:00', '2026-11-27 10:00:00', 'Entregado', uc.cliente_idCliente, ud.domiciliario_idDomiciliario
FROM usuarios uc
CROSS JOIN usuarios ud
WHERE uc.correo = 'julian.moreno@example.com'
  AND ud.correo = 'daniel.poveda@example.com'
  AND uc.cliente_idCliente IS NOT NULL
  AND ud.domiciliario_idDomiciliario IS NOT NULL
  AND NOT EXISTS (
      SELECT 1 FROM pedidos pe
      WHERE pe.fechaHoraCreacion = '2026-11-27 09:00:00' AND pe.cliente_idCliente = uc.cliente_idCliente
  );

INSERT INTO pedidos (fechaHoraCreacion, fechaHoraEntregaEstimada, estadoPedido, cliente_idCliente, domiciliario_idDomiciliario)
SELECT '2026-12-01 07:30:00', '2026-12-01 08:30:00', 'En camino', uc.cliente_idCliente, ud.domiciliario_idDomiciliario
FROM usuarios uc
CROSS JOIN usuarios ud
WHERE uc.correo = 'sofia.herrera@example.com'
  AND ud.correo = 'jhon.aguirre@example.com'
  AND uc.cliente_idCliente IS NOT NULL
  AND ud.domiciliario_idDomiciliario IS NOT NULL
  AND NOT EXISTS (
      SELECT 1 FROM pedidos pe
      WHERE pe.fechaHoraCreacion = '2026-12-01 07:30:00' AND pe.cliente_idCliente = uc.cliente_idCliente
  );

INSERT INTO pedidos (fechaHoraCreacion, fechaHoraEntregaEstimada, estadoPedido, cliente_idCliente, domiciliario_idDomiciliario)
SELECT '2026-12-01 08:00:00', '2026-12-01 09:30:00', 'Listo', uc.cliente_idCliente, ud.domiciliario_idDomiciliario
FROM usuarios uc
CROSS JOIN usuarios ud
WHERE uc.correo = 'camilo.vargas@example.com'
  AND ud.correo = 'cristian.ariza@example.com'
  AND uc.cliente_idCliente IS NOT NULL
  AND ud.domiciliario_idDomiciliario IS NOT NULL
  AND NOT EXISTS (
      SELECT 1 FROM pedidos pe
      WHERE pe.fechaHoraCreacion = '2026-12-01 08:00:00' AND pe.cliente_idCliente = uc.cliente_idCliente
  );

INSERT INTO pedidos (fechaHoraCreacion, fechaHoraEntregaEstimada, estadoPedido, cliente_idCliente, domiciliario_idDomiciliario)
SELECT '2026-12-01 08:20:00', '2026-12-01 10:30:00', 'En preparación', uc.cliente_idCliente, NULL
FROM usuarios uc
WHERE uc.correo = 'paola.suarez@example.com'
  AND uc.cliente_idCliente IS NOT NULL
  AND NOT EXISTS (
      SELECT 1 FROM pedidos pe
      WHERE pe.fechaHoraCreacion = '2026-12-01 08:20:00' AND pe.cliente_idCliente = uc.cliente_idCliente
  );

INSERT INTO pedidos (fechaHoraCreacion, fechaHoraEntregaEstimada, estadoPedido, cliente_idCliente, domiciliario_idDomiciliario)
SELECT '2026-12-01 08:45:00', '2026-12-01 11:00:00', 'Pendiente', uc.cliente_idCliente, NULL
FROM usuarios uc
WHERE uc.correo = 'hernan.lopez@example.com'
  AND uc.cliente_idCliente IS NOT NULL
  AND NOT EXISTS (
      SELECT 1 FROM pedidos pe
      WHERE pe.fechaHoraCreacion = '2026-12-01 08:45:00' AND pe.cliente_idCliente = uc.cliente_idCliente
  );

-- ============================================================
-- 9. DETALLES DE PEDIDOS (2 productos por pedido; precioFijo congela el precio)
-- Solo se usan productos Disponible.
-- ============================================================

INSERT INTO detalles_pedidos (precioFijo, cantidad, pedido_idPedido, producto_idProducto)
SELECT p.precio, 5, pe.idPedido, p.idProducto
FROM pedidos pe
INNER JOIN usuarios u ON u.cliente_idCliente = pe.cliente_idCliente
INNER JOIN productos p ON p.nombre = 'Pan Baguette'
WHERE u.correo = 'mcrmunoz25@gmail.com'
  AND pe.fechaHoraCreacion = '2026-11-24 08:00:00'
  AND p.idProducto = (SELECT MIN(p2.idProducto) FROM productos p2 WHERE p2.nombre = 'Pan Baguette')
  AND NOT EXISTS (
      SELECT 1 FROM detalles_pedidos dp
      WHERE dp.pedido_idPedido = pe.idPedido AND dp.producto_idProducto = p.idProducto
  );

INSERT INTO detalles_pedidos (precioFijo, cantidad, pedido_idPedido, producto_idProducto)
SELECT p.precio, 10, pe.idPedido, p.idProducto
FROM pedidos pe
INNER JOIN usuarios u ON u.cliente_idCliente = pe.cliente_idCliente
INNER JOIN productos p ON p.nombre = 'Pan Blandito'
WHERE u.correo = 'mcrmunoz25@gmail.com'
  AND pe.fechaHoraCreacion = '2026-11-24 08:00:00'
  AND p.idProducto = (SELECT MIN(p2.idProducto) FROM productos p2 WHERE p2.nombre = 'Pan Blandito')
  AND NOT EXISTS (
      SELECT 1 FROM detalles_pedidos dp
      WHERE dp.pedido_idPedido = pe.idPedido AND dp.producto_idProducto = p.idProducto
  );

INSERT INTO detalles_pedidos (precioFijo, cantidad, pedido_idPedido, producto_idProducto)
SELECT p.precio, 6, pe.idPedido, p.idProducto
FROM pedidos pe
INNER JOIN usuarios u ON u.cliente_idCliente = pe.cliente_idCliente
INNER JOIN productos p ON p.nombre = 'Pan Hojaldre'
WHERE u.correo = 'julicahvez12@gmail.com'
  AND pe.fechaHoraCreacion = '2026-11-24 09:30:00'
  AND p.idProducto = (SELECT MIN(p2.idProducto) FROM productos p2 WHERE p2.nombre = 'Pan Hojaldre')
  AND NOT EXISTS (
      SELECT 1 FROM detalles_pedidos dp
      WHERE dp.pedido_idPedido = pe.idPedido AND dp.producto_idProducto = p.idProducto
  );

INSERT INTO detalles_pedidos (precioFijo, cantidad, pedido_idPedido, producto_idProducto)
SELECT p.precio, 4, pe.idPedido, p.idProducto
FROM pedidos pe
INNER JOIN usuarios u ON u.cliente_idCliente = pe.cliente_idCliente
INNER JOIN productos p ON p.nombre = 'Roscón de Arequipe'
WHERE u.correo = 'julicahvez12@gmail.com'
  AND pe.fechaHoraCreacion = '2026-11-24 09:30:00'
  AND p.idProducto = (SELECT MIN(p2.idProducto) FROM productos p2 WHERE p2.nombre = 'Roscón de Arequipe')
  AND NOT EXISTS (
      SELECT 1 FROM detalles_pedidos dp
      WHERE dp.pedido_idPedido = pe.idPedido AND dp.producto_idProducto = p.idProducto
  );

INSERT INTO detalles_pedidos (precioFijo, cantidad, pedido_idPedido, producto_idProducto)
SELECT p.precio, 3, pe.idPedido, p.idProducto
FROM pedidos pe
INNER JOIN usuarios u ON u.cliente_idCliente = pe.cliente_idCliente
INNER JOIN productos p ON p.nombre = 'Pan Campesino'
WHERE u.correo = 'laura.ramirez@example.com'
  AND pe.fechaHoraCreacion = '2026-11-25 08:00:00'
  AND p.idProducto = (SELECT MIN(p2.idProducto) FROM productos p2 WHERE p2.nombre = 'Pan Campesino')
  AND NOT EXISTS (
      SELECT 1 FROM detalles_pedidos dp
      WHERE dp.pedido_idPedido = pe.idPedido AND dp.producto_idProducto = p.idProducto
  );

INSERT INTO detalles_pedidos (precioFijo, cantidad, pedido_idPedido, producto_idProducto)
SELECT p.precio, 12, pe.idPedido, p.idProducto
FROM pedidos pe
INNER JOIN usuarios u ON u.cliente_idCliente = pe.cliente_idCliente
INNER JOIN productos p ON p.nombre = 'Pan Rollo'
WHERE u.correo = 'laura.ramirez@example.com'
  AND pe.fechaHoraCreacion = '2026-11-25 08:00:00'
  AND p.idProducto = (SELECT MIN(p2.idProducto) FROM productos p2 WHERE p2.nombre = 'Pan Rollo')
  AND NOT EXISTS (
      SELECT 1 FROM detalles_pedidos dp
      WHERE dp.pedido_idPedido = pe.idPedido AND dp.producto_idProducto = p.idProducto
  );

INSERT INTO detalles_pedidos (precioFijo, cantidad, pedido_idPedido, producto_idProducto)
SELECT p.precio, 8, pe.idPedido, p.idProducto
FROM pedidos pe
INNER JOIN usuarios u ON u.cliente_idCliente = pe.cliente_idCliente
INNER JOIN productos p ON p.nombre = 'Pan Costeño'
WHERE u.correo = 'andres.rojas@example.com'
  AND pe.fechaHoraCreacion = '2026-11-25 10:00:00'
  AND p.idProducto = (SELECT MIN(p2.idProducto) FROM productos p2 WHERE p2.nombre = 'Pan Costeño')
  AND NOT EXISTS (
      SELECT 1 FROM detalles_pedidos dp
      WHERE dp.pedido_idPedido = pe.idPedido AND dp.producto_idProducto = p.idProducto
  );

INSERT INTO detalles_pedidos (precioFijo, cantidad, pedido_idPedido, producto_idProducto)
SELECT p.precio, 6, pe.idPedido, p.idProducto
FROM pedidos pe
INNER JOIN usuarios u ON u.cliente_idCliente = pe.cliente_idCliente
INNER JOIN productos p ON p.nombre = 'Pan Queso'
WHERE u.correo = 'andres.rojas@example.com'
  AND pe.fechaHoraCreacion = '2026-11-25 10:00:00'
  AND p.idProducto = (SELECT MIN(p2.idProducto) FROM productos p2 WHERE p2.nombre = 'Pan Queso')
  AND NOT EXISTS (
      SELECT 1 FROM detalles_pedidos dp
      WHERE dp.pedido_idPedido = pe.idPedido AND dp.producto_idProducto = p.idProducto
  );

INSERT INTO detalles_pedidos (precioFijo, cantidad, pedido_idPedido, producto_idProducto)
SELECT p.precio, 20, pe.idPedido, p.idProducto
FROM pedidos pe
INNER JOIN usuarios u ON u.cliente_idCliente = pe.cliente_idCliente
INNER JOIN productos p ON p.nombre = 'Pan Blandito'
WHERE u.correo = 'diana.cardenas@example.com'
  AND pe.fechaHoraCreacion = '2026-11-26 07:45:00'
  AND p.idProducto = (SELECT MIN(p2.idProducto) FROM productos p2 WHERE p2.nombre = 'Pan Blandito')
  AND NOT EXISTS (
      SELECT 1 FROM detalles_pedidos dp
      WHERE dp.pedido_idPedido = pe.idPedido AND dp.producto_idProducto = p.idProducto
  );

INSERT INTO detalles_pedidos (precioFijo, cantidad, pedido_idPedido, producto_idProducto)
SELECT p.precio, 4, pe.idPedido, p.idProducto
FROM pedidos pe
INNER JOIN usuarios u ON u.cliente_idCliente = pe.cliente_idCliente
INNER JOIN productos p ON p.nombre = 'Pan Hojaldre'
WHERE u.correo = 'diana.cardenas@example.com'
  AND pe.fechaHoraCreacion = '2026-11-26 07:45:00'
  AND p.idProducto = (SELECT MIN(p2.idProducto) FROM productos p2 WHERE p2.nombre = 'Pan Hojaldre')
  AND NOT EXISTS (
      SELECT 1 FROM detalles_pedidos dp
      WHERE dp.pedido_idPedido = pe.idPedido AND dp.producto_idProducto = p.idProducto
  );

INSERT INTO detalles_pedidos (precioFijo, cantidad, pedido_idPedido, producto_idProducto)
SELECT p.precio, 4, pe.idPedido, p.idProducto
FROM pedidos pe
INNER JOIN usuarios u ON u.cliente_idCliente = pe.cliente_idCliente
INNER JOIN productos p ON p.nombre = 'Pan Baguette'
WHERE u.correo = 'julian.moreno@example.com'
  AND pe.fechaHoraCreacion = '2026-11-27 09:00:00'
  AND p.idProducto = (SELECT MIN(p2.idProducto) FROM productos p2 WHERE p2.nombre = 'Pan Baguette')
  AND NOT EXISTS (
      SELECT 1 FROM detalles_pedidos dp
      WHERE dp.pedido_idPedido = pe.idPedido AND dp.producto_idProducto = p.idProducto
  );

INSERT INTO detalles_pedidos (precioFijo, cantidad, pedido_idPedido, producto_idProducto)
SELECT p.precio, 6, pe.idPedido, p.idProducto
FROM pedidos pe
INNER JOIN usuarios u ON u.cliente_idCliente = pe.cliente_idCliente
INNER JOIN productos p ON p.nombre = 'Roscón de Arequipe'
WHERE u.correo = 'julian.moreno@example.com'
  AND pe.fechaHoraCreacion = '2026-11-27 09:00:00'
  AND p.idProducto = (SELECT MIN(p2.idProducto) FROM productos p2 WHERE p2.nombre = 'Roscón de Arequipe')
  AND NOT EXISTS (
      SELECT 1 FROM detalles_pedidos dp
      WHERE dp.pedido_idPedido = pe.idPedido AND dp.producto_idProducto = p.idProducto
  );

INSERT INTO detalles_pedidos (precioFijo, cantidad, pedido_idPedido, producto_idProducto)
SELECT p.precio, 15, pe.idPedido, p.idProducto
FROM pedidos pe
INNER JOIN usuarios u ON u.cliente_idCliente = pe.cliente_idCliente
INNER JOIN productos p ON p.nombre = 'Pan Rollo'
WHERE u.correo = 'sofia.herrera@example.com'
  AND pe.fechaHoraCreacion = '2026-12-01 07:30:00'
  AND p.idProducto = (SELECT MIN(p2.idProducto) FROM productos p2 WHERE p2.nombre = 'Pan Rollo')
  AND NOT EXISTS (
      SELECT 1 FROM detalles_pedidos dp
      WHERE dp.pedido_idPedido = pe.idPedido AND dp.producto_idProducto = p.idProducto
  );

INSERT INTO detalles_pedidos (precioFijo, cantidad, pedido_idPedido, producto_idProducto)
SELECT p.precio, 10, pe.idPedido, p.idProducto
FROM pedidos pe
INNER JOIN usuarios u ON u.cliente_idCliente = pe.cliente_idCliente
INNER JOIN productos p ON p.nombre = 'Pan Costeño'
WHERE u.correo = 'sofia.herrera@example.com'
  AND pe.fechaHoraCreacion = '2026-12-01 07:30:00'
  AND p.idProducto = (SELECT MIN(p2.idProducto) FROM productos p2 WHERE p2.nombre = 'Pan Costeño')
  AND NOT EXISTS (
      SELECT 1 FROM detalles_pedidos dp
      WHERE dp.pedido_idPedido = pe.idPedido AND dp.producto_idProducto = p.idProducto
  );

INSERT INTO detalles_pedidos (precioFijo, cantidad, pedido_idPedido, producto_idProducto)
SELECT p.precio, 10, pe.idPedido, p.idProducto
FROM pedidos pe
INNER JOIN usuarios u ON u.cliente_idCliente = pe.cliente_idCliente
INNER JOIN productos p ON p.nombre = 'Pan Queso'
WHERE u.correo = 'camilo.vargas@example.com'
  AND pe.fechaHoraCreacion = '2026-12-01 08:00:00'
  AND p.idProducto = (SELECT MIN(p2.idProducto) FROM productos p2 WHERE p2.nombre = 'Pan Queso')
  AND NOT EXISTS (
      SELECT 1 FROM detalles_pedidos dp
      WHERE dp.pedido_idPedido = pe.idPedido AND dp.producto_idProducto = p.idProducto
  );

INSERT INTO detalles_pedidos (precioFijo, cantidad, pedido_idPedido, producto_idProducto)
SELECT p.precio, 2, pe.idPedido, p.idProducto
FROM pedidos pe
INNER JOIN usuarios u ON u.cliente_idCliente = pe.cliente_idCliente
INNER JOIN productos p ON p.nombre = 'Pan Campesino'
WHERE u.correo = 'camilo.vargas@example.com'
  AND pe.fechaHoraCreacion = '2026-12-01 08:00:00'
  AND p.idProducto = (SELECT MIN(p2.idProducto) FROM productos p2 WHERE p2.nombre = 'Pan Campesino')
  AND NOT EXISTS (
      SELECT 1 FROM detalles_pedidos dp
      WHERE dp.pedido_idPedido = pe.idPedido AND dp.producto_idProducto = p.idProducto
  );

INSERT INTO detalles_pedidos (precioFijo, cantidad, pedido_idPedido, producto_idProducto)
SELECT p.precio, 8, pe.idPedido, p.idProducto
FROM pedidos pe
INNER JOIN usuarios u ON u.cliente_idCliente = pe.cliente_idCliente
INNER JOIN productos p ON p.nombre = 'Pan Hojaldre'
WHERE u.correo = 'paola.suarez@example.com'
  AND pe.fechaHoraCreacion = '2026-12-01 08:20:00'
  AND p.idProducto = (SELECT MIN(p2.idProducto) FROM productos p2 WHERE p2.nombre = 'Pan Hojaldre')
  AND NOT EXISTS (
      SELECT 1 FROM detalles_pedidos dp
      WHERE dp.pedido_idPedido = pe.idPedido AND dp.producto_idProducto = p.idProducto
  );

INSERT INTO detalles_pedidos (precioFijo, cantidad, pedido_idPedido, producto_idProducto)
SELECT p.precio, 12, pe.idPedido, p.idProducto
FROM pedidos pe
INNER JOIN usuarios u ON u.cliente_idCliente = pe.cliente_idCliente
INNER JOIN productos p ON p.nombre = 'Pan Blandito'
WHERE u.correo = 'paola.suarez@example.com'
  AND pe.fechaHoraCreacion = '2026-12-01 08:20:00'
  AND p.idProducto = (SELECT MIN(p2.idProducto) FROM productos p2 WHERE p2.nombre = 'Pan Blandito')
  AND NOT EXISTS (
      SELECT 1 FROM detalles_pedidos dp
      WHERE dp.pedido_idPedido = pe.idPedido AND dp.producto_idProducto = p.idProducto
  );

INSERT INTO detalles_pedidos (precioFijo, cantidad, pedido_idPedido, producto_idProducto)
SELECT p.precio, 5, pe.idPedido, p.idProducto
FROM pedidos pe
INNER JOIN usuarios u ON u.cliente_idCliente = pe.cliente_idCliente
INNER JOIN productos p ON p.nombre = 'Roscón de Arequipe'
WHERE u.correo = 'hernan.lopez@example.com'
  AND pe.fechaHoraCreacion = '2026-12-01 08:45:00'
  AND p.idProducto = (SELECT MIN(p2.idProducto) FROM productos p2 WHERE p2.nombre = 'Roscón de Arequipe')
  AND NOT EXISTS (
      SELECT 1 FROM detalles_pedidos dp
      WHERE dp.pedido_idPedido = pe.idPedido AND dp.producto_idProducto = p.idProducto
  );

INSERT INTO detalles_pedidos (precioFijo, cantidad, pedido_idPedido, producto_idProducto)
SELECT p.precio, 3, pe.idPedido, p.idProducto
FROM pedidos pe
INNER JOIN usuarios u ON u.cliente_idCliente = pe.cliente_idCliente
INNER JOIN productos p ON p.nombre = 'Pan Baguette'
WHERE u.correo = 'hernan.lopez@example.com'
  AND pe.fechaHoraCreacion = '2026-12-01 08:45:00'
  AND p.idProducto = (SELECT MIN(p2.idProducto) FROM productos p2 WHERE p2.nombre = 'Pan Baguette')
  AND NOT EXISTS (
      SELECT 1 FROM detalles_pedidos dp
      WHERE dp.pedido_idPedido = pe.idPedido AND dp.producto_idProducto = p.idProducto
  );

-- ============================================================
-- 10. RECIBOS (uno por pedido; totalPagar = SUM(cantidad x precioFijo))
-- ============================================================

INSERT INTO recibos (totalPagar, fechaEmision, pedido_idPedido)
SELECT SUM(dp.cantidad * dp.precioFijo), pe.fechaHoraCreacion, pe.idPedido
FROM pedidos pe
INNER JOIN detalles_pedidos dp ON dp.pedido_idPedido = pe.idPedido
INNER JOIN usuarios u ON u.cliente_idCliente = pe.cliente_idCliente
WHERE (u.correo, pe.fechaHoraCreacion) IN (
    ('mcrmunoz25@gmail.com', '2026-11-24 08:00:00'),
    ('julicahvez12@gmail.com', '2026-11-24 09:30:00'),
    ('laura.ramirez@example.com', '2026-11-25 08:00:00'),
    ('andres.rojas@example.com', '2026-11-25 10:00:00'),
    ('diana.cardenas@example.com', '2026-11-26 07:45:00'),
    ('julian.moreno@example.com', '2026-11-27 09:00:00'),
    ('sofia.herrera@example.com', '2026-12-01 07:30:00'),
    ('camilo.vargas@example.com', '2026-12-01 08:00:00'),
    ('paola.suarez@example.com', '2026-12-01 08:20:00'),
    ('hernan.lopez@example.com', '2026-12-01 08:45:00')
)
  AND NOT EXISTS (SELECT 1 FROM recibos r WHERE r.pedido_idPedido = pe.idPedido)
GROUP BY pe.idPedido, pe.fechaHoraCreacion;

-- ============================================================
-- 11. RUTAS DE ENTREGA (10) Y 12. PARADAS (10, una por ruta)
-- Los pedidos 3 y 5 tuvieron un primer intento FALLIDA y una segunda ruta
-- ENTREGADA (reintento); por eso hay 10 paradas sobre 8 pedidos asignados.
-- ============================================================

INSERT INTO rutasEntrega (estadoRuta, urlRutaGoogle, domiciliarios_idDomiciliario)
SELECT 'COMPLETADA', 'https://www.google.com/maps/dir/?api=1&origin=Soacha,+Cundinamarca&destination=Calle+13+%23+4-50%2C+Soacha%2C+Cundinamarca&travelmode=bicycling', d.idDomiciliario
FROM usuarios u
INNER JOIN domiciliarios d ON d.idDomiciliario = u.domiciliario_idDomiciliario
WHERE u.correo = 'sneydermunos0@gmail.com'
  AND NOT EXISTS (
      SELECT 1 FROM rutasEntrega r
      WHERE r.domiciliarios_idDomiciliario = d.idDomiciliario
        AND r.urlRutaGoogle = 'https://www.google.com/maps/dir/?api=1&origin=Soacha,+Cundinamarca&destination=Calle+13+%23+4-50%2C+Soacha%2C+Cundinamarca&travelmode=bicycling'
  );

INSERT INTO rutasEntrega (estadoRuta, urlRutaGoogle, domiciliarios_idDomiciliario)
SELECT 'COMPLETADA', 'https://www.google.com/maps/dir/?api=1&origin=Soacha,+Cundinamarca&destination=Carrera+7+%23+12-34%2C+Soacha%2C+Cundinamarca&travelmode=bicycling', d.idDomiciliario
FROM usuarios u
INNER JOIN domiciliarios d ON d.idDomiciliario = u.domiciliario_idDomiciliario
WHERE u.correo = 'sneydermunos0@gmail.com'
  AND NOT EXISTS (
      SELECT 1 FROM rutasEntrega r
      WHERE r.domiciliarios_idDomiciliario = d.idDomiciliario
        AND r.urlRutaGoogle = 'https://www.google.com/maps/dir/?api=1&origin=Soacha,+Cundinamarca&destination=Carrera+7+%23+12-34%2C+Soacha%2C+Cundinamarca&travelmode=bicycling'
  );

INSERT INTO rutasEntrega (estadoRuta, urlRutaGoogle, domiciliarios_idDomiciliario)
SELECT 'COMPLETADA', 'https://www.google.com/maps/dir/?api=1&origin=Soacha,+Cundinamarca&destination=Calle+30+%23+8-21%2C+Barrio+San+Mateo%2C+Soacha%2C+Cundinamarca&travelmode=bicycling&intento=1', d.idDomiciliario
FROM usuarios u
INNER JOIN domiciliarios d ON d.idDomiciliario = u.domiciliario_idDomiciliario
WHERE u.correo = 'nicolas.ferreira@example.com'
  AND NOT EXISTS (
      SELECT 1 FROM rutasEntrega r
      WHERE r.domiciliarios_idDomiciliario = d.idDomiciliario
        AND r.urlRutaGoogle = 'https://www.google.com/maps/dir/?api=1&origin=Soacha,+Cundinamarca&destination=Calle+30+%23+8-21%2C+Barrio+San+Mateo%2C+Soacha%2C+Cundinamarca&travelmode=bicycling&intento=1'
  );

INSERT INTO rutasEntrega (estadoRuta, urlRutaGoogle, domiciliarios_idDomiciliario)
SELECT 'COMPLETADA', 'https://www.google.com/maps/dir/?api=1&origin=Soacha,+Cundinamarca&destination=Calle+30+%23+8-21%2C+Barrio+San+Mateo%2C+Soacha%2C+Cundinamarca&travelmode=bicycling&intento=2', d.idDomiciliario
FROM usuarios u
INNER JOIN domiciliarios d ON d.idDomiciliario = u.domiciliario_idDomiciliario
WHERE u.correo = 'nicolas.ferreira@example.com'
  AND NOT EXISTS (
      SELECT 1 FROM rutasEntrega r
      WHERE r.domiciliarios_idDomiciliario = d.idDomiciliario
        AND r.urlRutaGoogle = 'https://www.google.com/maps/dir/?api=1&origin=Soacha,+Cundinamarca&destination=Calle+30+%23+8-21%2C+Barrio+San+Mateo%2C+Soacha%2C+Cundinamarca&travelmode=bicycling&intento=2'
  );

INSERT INTO rutasEntrega (estadoRuta, urlRutaGoogle, domiciliarios_idDomiciliario)
SELECT 'COMPLETADA', 'https://www.google.com/maps/dir/?api=1&origin=Soacha,+Cundinamarca&destination=Carrera+9+%23+22-15%2C+Barrio+Compartir%2C+Soacha%2C+Cundinamarca&travelmode=bicycling', d.idDomiciliario
FROM usuarios u
INNER JOIN domiciliarios d ON d.idDomiciliario = u.domiciliario_idDomiciliario
WHERE u.correo = 'nicolas.ferreira@example.com'
  AND NOT EXISTS (
      SELECT 1 FROM rutasEntrega r
      WHERE r.domiciliarios_idDomiciliario = d.idDomiciliario
        AND r.urlRutaGoogle = 'https://www.google.com/maps/dir/?api=1&origin=Soacha,+Cundinamarca&destination=Carrera+9+%23+22-15%2C+Barrio+Compartir%2C+Soacha%2C+Cundinamarca&travelmode=bicycling'
  );

INSERT INTO rutasEntrega (estadoRuta, urlRutaGoogle, domiciliarios_idDomiciliario)
SELECT 'COMPLETADA', 'https://www.google.com/maps/dir/?api=1&origin=Soacha,+Cundinamarca&destination=Calle+15+%23+5-40%2C+Barrio+Le%C3%B3n+XIII%2C+Soacha%2C+Cundinamarca&travelmode=bicycling&intento=1', d.idDomiciliario
FROM usuarios u
INNER JOIN domiciliarios d ON d.idDomiciliario = u.domiciliario_idDomiciliario
WHERE u.correo = 'daniel.poveda@example.com'
  AND NOT EXISTS (
      SELECT 1 FROM rutasEntrega r
      WHERE r.domiciliarios_idDomiciliario = d.idDomiciliario
        AND r.urlRutaGoogle = 'https://www.google.com/maps/dir/?api=1&origin=Soacha,+Cundinamarca&destination=Calle+15+%23+5-40%2C+Barrio+Le%C3%B3n+XIII%2C+Soacha%2C+Cundinamarca&travelmode=bicycling&intento=1'
  );

INSERT INTO rutasEntrega (estadoRuta, urlRutaGoogle, domiciliarios_idDomiciliario)
SELECT 'COMPLETADA', 'https://www.google.com/maps/dir/?api=1&origin=Soacha,+Cundinamarca&destination=Calle+15+%23+5-40%2C+Barrio+Le%C3%B3n+XIII%2C+Soacha%2C+Cundinamarca&travelmode=bicycling&intento=2', d.idDomiciliario
FROM usuarios u
INNER JOIN domiciliarios d ON d.idDomiciliario = u.domiciliario_idDomiciliario
WHERE u.correo = 'daniel.poveda@example.com'
  AND NOT EXISTS (
      SELECT 1 FROM rutasEntrega r
      WHERE r.domiciliarios_idDomiciliario = d.idDomiciliario
        AND r.urlRutaGoogle = 'https://www.google.com/maps/dir/?api=1&origin=Soacha,+Cundinamarca&destination=Calle+15+%23+5-40%2C+Barrio+Le%C3%B3n+XIII%2C+Soacha%2C+Cundinamarca&travelmode=bicycling&intento=2'
  );

INSERT INTO rutasEntrega (estadoRuta, urlRutaGoogle, domiciliarios_idDomiciliario)
SELECT 'COMPLETADA', 'https://www.google.com/maps/dir/?api=1&origin=Soacha,+Cundinamarca&destination=Transversal+3+%23+18-60%2C+Ciudad+Verde%2C+Soacha%2C+Cundinamarca&travelmode=bicycling', d.idDomiciliario
FROM usuarios u
INNER JOIN domiciliarios d ON d.idDomiciliario = u.domiciliario_idDomiciliario
WHERE u.correo = 'daniel.poveda@example.com'
  AND NOT EXISTS (
      SELECT 1 FROM rutasEntrega r
      WHERE r.domiciliarios_idDomiciliario = d.idDomiciliario
        AND r.urlRutaGoogle = 'https://www.google.com/maps/dir/?api=1&origin=Soacha,+Cundinamarca&destination=Transversal+3+%23+18-60%2C+Ciudad+Verde%2C+Soacha%2C+Cundinamarca&travelmode=bicycling'
  );

INSERT INTO rutasEntrega (estadoRuta, urlRutaGoogle, domiciliarios_idDomiciliario)
SELECT 'EN_CURSO', 'https://www.google.com/maps/dir/?api=1&origin=Soacha,+Cundinamarca&destination=Carrera+4+%23+31-12%2C+Barrio+San+Humberto%2C+Soacha%2C+Cundinamarca&travelmode=bicycling', d.idDomiciliario
FROM usuarios u
INNER JOIN domiciliarios d ON d.idDomiciliario = u.domiciliario_idDomiciliario
WHERE u.correo = 'jhon.aguirre@example.com'
  AND NOT EXISTS (
      SELECT 1 FROM rutasEntrega r
      WHERE r.domiciliarios_idDomiciliario = d.idDomiciliario
        AND r.urlRutaGoogle = 'https://www.google.com/maps/dir/?api=1&origin=Soacha,+Cundinamarca&destination=Carrera+4+%23+31-12%2C+Barrio+San+Humberto%2C+Soacha%2C+Cundinamarca&travelmode=bicycling'
  );

INSERT INTO rutasEntrega (estadoRuta, urlRutaGoogle, domiciliarios_idDomiciliario)
SELECT 'PENDIENTE', 'https://www.google.com/maps/dir/?api=1&origin=Soacha,+Cundinamarca&destination=Calle+25+%23+10-33%2C+Barrio+La+Despensa%2C+Soacha%2C+Cundinamarca&travelmode=bicycling', d.idDomiciliario
FROM usuarios u
INNER JOIN domiciliarios d ON d.idDomiciliario = u.domiciliario_idDomiciliario
WHERE u.correo = 'cristian.ariza@example.com'
  AND NOT EXISTS (
      SELECT 1 FROM rutasEntrega r
      WHERE r.domiciliarios_idDomiciliario = d.idDomiciliario
        AND r.urlRutaGoogle = 'https://www.google.com/maps/dir/?api=1&origin=Soacha,+Cundinamarca&destination=Calle+25+%23+10-33%2C+Barrio+La+Despensa%2C+Soacha%2C+Cundinamarca&travelmode=bicycling'
  );

INSERT INTO rutasParada (rutasEntrega_idRutasEntrega, pedidos_idPedido, ordenEntrega, estadoParada)
SELECT re.idRutasEntrega, pe.idPedido, 1, 'ENTREGADA'
FROM rutasEntrega re
INNER JOIN usuarios uc ON uc.correo = 'mcrmunoz25@gmail.com'
INNER JOIN pedidos pe ON pe.cliente_idCliente = uc.cliente_idCliente
                     AND pe.fechaHoraCreacion = '2026-11-24 08:00:00'
WHERE re.urlRutaGoogle = 'https://www.google.com/maps/dir/?api=1&origin=Soacha,+Cundinamarca&destination=Calle+13+%23+4-50%2C+Soacha%2C+Cundinamarca&travelmode=bicycling'
  AND NOT EXISTS (
      SELECT 1 FROM rutasParada rp
      WHERE rp.rutasEntrega_idRutasEntrega = re.idRutasEntrega
        AND rp.pedidos_idPedido = pe.idPedido
  );

INSERT INTO rutasParada (rutasEntrega_idRutasEntrega, pedidos_idPedido, ordenEntrega, estadoParada)
SELECT re.idRutasEntrega, pe.idPedido, 1, 'ENTREGADA'
FROM rutasEntrega re
INNER JOIN usuarios uc ON uc.correo = 'julicahvez12@gmail.com'
INNER JOIN pedidos pe ON pe.cliente_idCliente = uc.cliente_idCliente
                     AND pe.fechaHoraCreacion = '2026-11-24 09:30:00'
WHERE re.urlRutaGoogle = 'https://www.google.com/maps/dir/?api=1&origin=Soacha,+Cundinamarca&destination=Carrera+7+%23+12-34%2C+Soacha%2C+Cundinamarca&travelmode=bicycling'
  AND NOT EXISTS (
      SELECT 1 FROM rutasParada rp
      WHERE rp.rutasEntrega_idRutasEntrega = re.idRutasEntrega
        AND rp.pedidos_idPedido = pe.idPedido
  );

INSERT INTO rutasParada (rutasEntrega_idRutasEntrega, pedidos_idPedido, ordenEntrega, estadoParada)
SELECT re.idRutasEntrega, pe.idPedido, 1, 'FALLIDA'
FROM rutasEntrega re
INNER JOIN usuarios uc ON uc.correo = 'laura.ramirez@example.com'
INNER JOIN pedidos pe ON pe.cliente_idCliente = uc.cliente_idCliente
                     AND pe.fechaHoraCreacion = '2026-11-25 08:00:00'
WHERE re.urlRutaGoogle = 'https://www.google.com/maps/dir/?api=1&origin=Soacha,+Cundinamarca&destination=Calle+30+%23+8-21%2C+Barrio+San+Mateo%2C+Soacha%2C+Cundinamarca&travelmode=bicycling&intento=1'
  AND NOT EXISTS (
      SELECT 1 FROM rutasParada rp
      WHERE rp.rutasEntrega_idRutasEntrega = re.idRutasEntrega
        AND rp.pedidos_idPedido = pe.idPedido
  );

INSERT INTO rutasParada (rutasEntrega_idRutasEntrega, pedidos_idPedido, ordenEntrega, estadoParada)
SELECT re.idRutasEntrega, pe.idPedido, 1, 'ENTREGADA'
FROM rutasEntrega re
INNER JOIN usuarios uc ON uc.correo = 'laura.ramirez@example.com'
INNER JOIN pedidos pe ON pe.cliente_idCliente = uc.cliente_idCliente
                     AND pe.fechaHoraCreacion = '2026-11-25 08:00:00'
WHERE re.urlRutaGoogle = 'https://www.google.com/maps/dir/?api=1&origin=Soacha,+Cundinamarca&destination=Calle+30+%23+8-21%2C+Barrio+San+Mateo%2C+Soacha%2C+Cundinamarca&travelmode=bicycling&intento=2'
  AND NOT EXISTS (
      SELECT 1 FROM rutasParada rp
      WHERE rp.rutasEntrega_idRutasEntrega = re.idRutasEntrega
        AND rp.pedidos_idPedido = pe.idPedido
  );

INSERT INTO rutasParada (rutasEntrega_idRutasEntrega, pedidos_idPedido, ordenEntrega, estadoParada)
SELECT re.idRutasEntrega, pe.idPedido, 1, 'ENTREGADA'
FROM rutasEntrega re
INNER JOIN usuarios uc ON uc.correo = 'andres.rojas@example.com'
INNER JOIN pedidos pe ON pe.cliente_idCliente = uc.cliente_idCliente
                     AND pe.fechaHoraCreacion = '2026-11-25 10:00:00'
WHERE re.urlRutaGoogle = 'https://www.google.com/maps/dir/?api=1&origin=Soacha,+Cundinamarca&destination=Carrera+9+%23+22-15%2C+Barrio+Compartir%2C+Soacha%2C+Cundinamarca&travelmode=bicycling'
  AND NOT EXISTS (
      SELECT 1 FROM rutasParada rp
      WHERE rp.rutasEntrega_idRutasEntrega = re.idRutasEntrega
        AND rp.pedidos_idPedido = pe.idPedido
  );

INSERT INTO rutasParada (rutasEntrega_idRutasEntrega, pedidos_idPedido, ordenEntrega, estadoParada)
SELECT re.idRutasEntrega, pe.idPedido, 1, 'FALLIDA'
FROM rutasEntrega re
INNER JOIN usuarios uc ON uc.correo = 'diana.cardenas@example.com'
INNER JOIN pedidos pe ON pe.cliente_idCliente = uc.cliente_idCliente
                     AND pe.fechaHoraCreacion = '2026-11-26 07:45:00'
WHERE re.urlRutaGoogle = 'https://www.google.com/maps/dir/?api=1&origin=Soacha,+Cundinamarca&destination=Calle+15+%23+5-40%2C+Barrio+Le%C3%B3n+XIII%2C+Soacha%2C+Cundinamarca&travelmode=bicycling&intento=1'
  AND NOT EXISTS (
      SELECT 1 FROM rutasParada rp
      WHERE rp.rutasEntrega_idRutasEntrega = re.idRutasEntrega
        AND rp.pedidos_idPedido = pe.idPedido
  );

INSERT INTO rutasParada (rutasEntrega_idRutasEntrega, pedidos_idPedido, ordenEntrega, estadoParada)
SELECT re.idRutasEntrega, pe.idPedido, 1, 'ENTREGADA'
FROM rutasEntrega re
INNER JOIN usuarios uc ON uc.correo = 'diana.cardenas@example.com'
INNER JOIN pedidos pe ON pe.cliente_idCliente = uc.cliente_idCliente
                     AND pe.fechaHoraCreacion = '2026-11-26 07:45:00'
WHERE re.urlRutaGoogle = 'https://www.google.com/maps/dir/?api=1&origin=Soacha,+Cundinamarca&destination=Calle+15+%23+5-40%2C+Barrio+Le%C3%B3n+XIII%2C+Soacha%2C+Cundinamarca&travelmode=bicycling&intento=2'
  AND NOT EXISTS (
      SELECT 1 FROM rutasParada rp
      WHERE rp.rutasEntrega_idRutasEntrega = re.idRutasEntrega
        AND rp.pedidos_idPedido = pe.idPedido
  );

INSERT INTO rutasParada (rutasEntrega_idRutasEntrega, pedidos_idPedido, ordenEntrega, estadoParada)
SELECT re.idRutasEntrega, pe.idPedido, 1, 'ENTREGADA'
FROM rutasEntrega re
INNER JOIN usuarios uc ON uc.correo = 'julian.moreno@example.com'
INNER JOIN pedidos pe ON pe.cliente_idCliente = uc.cliente_idCliente
                     AND pe.fechaHoraCreacion = '2026-11-27 09:00:00'
WHERE re.urlRutaGoogle = 'https://www.google.com/maps/dir/?api=1&origin=Soacha,+Cundinamarca&destination=Transversal+3+%23+18-60%2C+Ciudad+Verde%2C+Soacha%2C+Cundinamarca&travelmode=bicycling'
  AND NOT EXISTS (
      SELECT 1 FROM rutasParada rp
      WHERE rp.rutasEntrega_idRutasEntrega = re.idRutasEntrega
        AND rp.pedidos_idPedido = pe.idPedido
  );

INSERT INTO rutasParada (rutasEntrega_idRutasEntrega, pedidos_idPedido, ordenEntrega, estadoParada)
SELECT re.idRutasEntrega, pe.idPedido, 1, 'PENDIENTE'
FROM rutasEntrega re
INNER JOIN usuarios uc ON uc.correo = 'sofia.herrera@example.com'
INNER JOIN pedidos pe ON pe.cliente_idCliente = uc.cliente_idCliente
                     AND pe.fechaHoraCreacion = '2026-12-01 07:30:00'
WHERE re.urlRutaGoogle = 'https://www.google.com/maps/dir/?api=1&origin=Soacha,+Cundinamarca&destination=Carrera+4+%23+31-12%2C+Barrio+San+Humberto%2C+Soacha%2C+Cundinamarca&travelmode=bicycling'
  AND NOT EXISTS (
      SELECT 1 FROM rutasParada rp
      WHERE rp.rutasEntrega_idRutasEntrega = re.idRutasEntrega
        AND rp.pedidos_idPedido = pe.idPedido
  );

INSERT INTO rutasParada (rutasEntrega_idRutasEntrega, pedidos_idPedido, ordenEntrega, estadoParada)
SELECT re.idRutasEntrega, pe.idPedido, 1, 'PENDIENTE'
FROM rutasEntrega re
INNER JOIN usuarios uc ON uc.correo = 'camilo.vargas@example.com'
INNER JOIN pedidos pe ON pe.cliente_idCliente = uc.cliente_idCliente
                     AND pe.fechaHoraCreacion = '2026-12-01 08:00:00'
WHERE re.urlRutaGoogle = 'https://www.google.com/maps/dir/?api=1&origin=Soacha,+Cundinamarca&destination=Calle+25+%23+10-33%2C+Barrio+La+Despensa%2C+Soacha%2C+Cundinamarca&travelmode=bicycling'
  AND NOT EXISTS (
      SELECT 1 FROM rutasParada rp
      WHERE rp.rutasEntrega_idRutasEntrega = re.idRutasEntrega
        AND rp.pedidos_idPedido = pe.idPedido
  );

-- ============================================================
-- 13. CODIGO_RESTABLECIMIENTO
-- codigo_hash = SHA-256 (hex, 64 caracteres) de un código de 6 dígitos.
-- vence_en = creado_en + 15 minutos.
-- ============================================================

INSERT INTO codigo_restablecimiento (usuario_idUsuario, codigo_hash, creado_en, vence_en, intentos, usado)
SELECT u.idUsuario, '4a8eec4925826f4b60526d7ac3c0a9b61ef54ac19233bafce2f4a13eb49395d2', '2026-11-26 09:00:00', DATE_ADD('2026-11-26 09:00:00', INTERVAL 15 MINUTE), 1, 1
FROM usuarios u
WHERE u.correo = 'laura.ramirez@example.com'
  AND NOT EXISTS (
      SELECT 1 FROM codigo_restablecimiento c
      WHERE c.usuario_idUsuario = u.idUsuario AND c.codigo_hash = '4a8eec4925826f4b60526d7ac3c0a9b61ef54ac19233bafce2f4a13eb49395d2'
  );

INSERT INTO codigo_restablecimiento (usuario_idUsuario, codigo_hash, creado_en, vence_en, intentos, usado)
SELECT u.idUsuario, 'c51b117fd28c69e701328cdf6fa72f495b571f80a964c1bcae4df07fa00efdb6', '2026-11-26 14:20:00', DATE_ADD('2026-11-26 14:20:00', INTERVAL 15 MINUTE), 0, 1
FROM usuarios u
WHERE u.correo = 'andres.rojas@example.com'
  AND NOT EXISTS (
      SELECT 1 FROM codigo_restablecimiento c
      WHERE c.usuario_idUsuario = u.idUsuario AND c.codigo_hash = 'c51b117fd28c69e701328cdf6fa72f495b571f80a964c1bcae4df07fa00efdb6'
  );

INSERT INTO codigo_restablecimiento (usuario_idUsuario, codigo_hash, creado_en, vence_en, intentos, usado)
SELECT u.idUsuario, '6bd515e350ee045a166db7a72f243da98200ce29bb3c07f6a0a69c5026496340', '2026-11-27 08:05:00', DATE_ADD('2026-11-27 08:05:00', INTERVAL 15 MINUTE), 3, 0
FROM usuarios u
WHERE u.correo = 'diana.cardenas@example.com'
  AND NOT EXISTS (
      SELECT 1 FROM codigo_restablecimiento c
      WHERE c.usuario_idUsuario = u.idUsuario AND c.codigo_hash = '6bd515e350ee045a166db7a72f243da98200ce29bb3c07f6a0a69c5026496340'
  );

INSERT INTO codigo_restablecimiento (usuario_idUsuario, codigo_hash, creado_en, vence_en, intentos, usado)
SELECT u.idUsuario, '0090bc7ac0d26ebadde4c20105ecf5b8ca94a429d031a93d8169bc2aebfaa45c', '2026-11-28 16:40:00', DATE_ADD('2026-11-28 16:40:00', INTERVAL 15 MINUTE), 0, 0
FROM usuarios u
WHERE u.correo = 'julian.moreno@example.com'
  AND NOT EXISTS (
      SELECT 1 FROM codigo_restablecimiento c
      WHERE c.usuario_idUsuario = u.idUsuario AND c.codigo_hash = '0090bc7ac0d26ebadde4c20105ecf5b8ca94a429d031a93d8169bc2aebfaa45c'
  );

INSERT INTO codigo_restablecimiento (usuario_idUsuario, codigo_hash, creado_en, vence_en, intentos, usado)
SELECT u.idUsuario, '81618025725fa34fe27dcc203665d1cbdec6d245fba5a2a45a08c6678a88c92a', '2026-11-29 10:15:00', DATE_ADD('2026-11-29 10:15:00', INTERVAL 15 MINUTE), 2, 1
FROM usuarios u
WHERE u.correo = 'sofia.herrera@example.com'
  AND NOT EXISTS (
      SELECT 1 FROM codigo_restablecimiento c
      WHERE c.usuario_idUsuario = u.idUsuario AND c.codigo_hash = '81618025725fa34fe27dcc203665d1cbdec6d245fba5a2a45a08c6678a88c92a'
  );

INSERT INTO codigo_restablecimiento (usuario_idUsuario, codigo_hash, creado_en, vence_en, intentos, usado)
SELECT u.idUsuario, 'b6144552467d0862d0eca036f48efab645fa529aa4a020f6a7332ea5596b55f8', '2026-11-30 11:30:00', DATE_ADD('2026-11-30 11:30:00', INTERVAL 15 MINUTE), 0, 0
FROM usuarios u
WHERE u.correo = 'camilo.vargas@example.com'
  AND NOT EXISTS (
      SELECT 1 FROM codigo_restablecimiento c
      WHERE c.usuario_idUsuario = u.idUsuario AND c.codigo_hash = 'b6144552467d0862d0eca036f48efab645fa529aa4a020f6a7332ea5596b55f8'
  );

INSERT INTO codigo_restablecimiento (usuario_idUsuario, codigo_hash, creado_en, vence_en, intentos, usado)
SELECT u.idUsuario, 'd4ebffda164339a5ef29c15df5e34bd804c55be855ff28304f439f1181f22b94', '2026-11-30 06:50:00', DATE_ADD('2026-11-30 06:50:00', INTERVAL 15 MINUTE), 1, 1
FROM usuarios u
WHERE u.correo = 'carlos.pinzon@example.com'
  AND NOT EXISTS (
      SELECT 1 FROM codigo_restablecimiento c
      WHERE c.usuario_idUsuario = u.idUsuario AND c.codigo_hash = 'd4ebffda164339a5ef29c15df5e34bd804c55be855ff28304f439f1181f22b94'
  );

INSERT INTO codigo_restablecimiento (usuario_idUsuario, codigo_hash, creado_en, vence_en, intentos, usado)
SELECT u.idUsuario, 'd336dd806a38a577e37685505a233170ba3a8a83368281c75c199e7c9498ba82', '2026-12-01 07:10:00', DATE_ADD('2026-12-01 07:10:00', INTERVAL 15 MINUTE), 0, 0
FROM usuarios u
WHERE u.correo = 'maria.gomez@example.com'
  AND NOT EXISTS (
      SELECT 1 FROM codigo_restablecimiento c
      WHERE c.usuario_idUsuario = u.idUsuario AND c.codigo_hash = 'd336dd806a38a577e37685505a233170ba3a8a83368281c75c199e7c9498ba82'
  );

INSERT INTO codigo_restablecimiento (usuario_idUsuario, codigo_hash, creado_en, vence_en, intentos, usado)
SELECT u.idUsuario, '7f3bdff9a86d46b6651247cbb810ac5e24015377a44e1683b6fc5798301d3ebc', '2026-12-01 07:45:00', DATE_ADD('2026-12-01 07:45:00', INTERVAL 15 MINUTE), 0, 0
FROM usuarios u
WHERE u.correo = 'jhon.aguirre@example.com'
  AND NOT EXISTS (
      SELECT 1 FROM codigo_restablecimiento c
      WHERE c.usuario_idUsuario = u.idUsuario AND c.codigo_hash = '7f3bdff9a86d46b6651247cbb810ac5e24015377a44e1683b6fc5798301d3ebc'
  );

INSERT INTO codigo_restablecimiento (usuario_idUsuario, codigo_hash, creado_en, vence_en, intentos, usado)
SELECT u.idUsuario, 'aae7d5be9f822c500f2e068a97dc98267b05acadf70fd1e16cd3703c728412de', '2026-11-29 18:25:00', DATE_ADD('2026-11-29 18:25:00', INTERVAL 15 MINUTE), 4, 0
FROM usuarios u
WHERE u.correo = 'nicolas.ferreira@example.com'
  AND NOT EXISTS (
      SELECT 1 FROM codigo_restablecimiento c
      WHERE c.usuario_idUsuario = u.idUsuario AND c.codigo_hash = 'aae7d5be9f822c500f2e068a97dc98267b05acadf70fd1e16cd3703c728412de'
  );

-- ============================================================
-- 14. REVOKED_TOKENS (jti = UUID de 36 caracteres)
-- ============================================================

INSERT INTO revoked_tokens (jti, expires_at)
SELECT '4dfdb839-4a05-5313-a8cc-56367f6cf45a', '2026-11-24 12:00:00'
WHERE NOT EXISTS (SELECT 1 FROM revoked_tokens WHERE jti = '4dfdb839-4a05-5313-a8cc-56367f6cf45a');

INSERT INTO revoked_tokens (jti, expires_at)
SELECT '2a1890d4-0eae-5056-bb4d-829f9e3130c1', '2026-11-25 12:00:00'
WHERE NOT EXISTS (SELECT 1 FROM revoked_tokens WHERE jti = '2a1890d4-0eae-5056-bb4d-829f9e3130c1');

INSERT INTO revoked_tokens (jti, expires_at)
SELECT '8f753e01-075f-5ffb-9d47-e095014b9466', '2026-11-26 12:00:00'
WHERE NOT EXISTS (SELECT 1 FROM revoked_tokens WHERE jti = '8f753e01-075f-5ffb-9d47-e095014b9466');

INSERT INTO revoked_tokens (jti, expires_at)
SELECT 'c9912bd3-abc8-518d-a046-4b013398afdc', '2026-11-27 12:00:00'
WHERE NOT EXISTS (SELECT 1 FROM revoked_tokens WHERE jti = 'c9912bd3-abc8-518d-a046-4b013398afdc');

INSERT INTO revoked_tokens (jti, expires_at)
SELECT '956a6a12-b974-5892-8ad2-b9d87a718eed', '2026-11-28 12:00:00'
WHERE NOT EXISTS (SELECT 1 FROM revoked_tokens WHERE jti = '956a6a12-b974-5892-8ad2-b9d87a718eed');

INSERT INTO revoked_tokens (jti, expires_at)
SELECT 'aa3a26b3-f326-5d39-bd2d-d76ef48aca3a', '2026-11-29 12:00:00'
WHERE NOT EXISTS (SELECT 1 FROM revoked_tokens WHERE jti = 'aa3a26b3-f326-5d39-bd2d-d76ef48aca3a');

INSERT INTO revoked_tokens (jti, expires_at)
SELECT '86cfed76-d6dc-55e0-bd9f-e2274a724187', '2026-11-30 12:00:00'
WHERE NOT EXISTS (SELECT 1 FROM revoked_tokens WHERE jti = '86cfed76-d6dc-55e0-bd9f-e2274a724187');

INSERT INTO revoked_tokens (jti, expires_at)
SELECT 'b1924ca3-13ca-535f-bb7d-92271146288f', '2026-12-01 12:00:00'
WHERE NOT EXISTS (SELECT 1 FROM revoked_tokens WHERE jti = 'b1924ca3-13ca-535f-bb7d-92271146288f');

INSERT INTO revoked_tokens (jti, expires_at)
SELECT '601555f5-1b1c-53b1-ac39-ceb6b7b820ee', '2026-12-01 18:00:00'
WHERE NOT EXISTS (SELECT 1 FROM revoked_tokens WHERE jti = '601555f5-1b1c-53b1-ac39-ceb6b7b820ee');

INSERT INTO revoked_tokens (jti, expires_at)
SELECT '72dfb282-7ce8-524c-bc4d-ebe6877d88dd', '2026-12-02 12:00:00'
WHERE NOT EXISTS (SELECT 1 FROM revoked_tokens WHERE jti = '72dfb282-7ce8-524c-bc4d-ebe6877d88dd');

-- alembic_version se deja intacta.

COMMIT;

-- ============================================================
-- 15. VALIDACIÓN FINAL
-- ============================================================

-- Conteo por tabla (usuarios = 30 de perfiles + 1 administrador, más los que ya existieran)
SELECT 'roles' AS tabla, COUNT(*) AS total FROM roles
UNION ALL SELECT 'usuarios', COUNT(*) FROM usuarios
UNION ALL SELECT 'clientes', COUNT(*) FROM clientes
UNION ALL SELECT 'panaderos', COUNT(*) FROM panaderos
UNION ALL SELECT 'domiciliarios', COUNT(*) FROM domiciliarios
UNION ALL SELECT 'productos', COUNT(*) FROM productos
UNION ALL SELECT 'inventarios', COUNT(*) FROM inventarios
UNION ALL SELECT 'movimientos', COUNT(*) FROM movimientos
UNION ALL SELECT 'pedidos', COUNT(*) FROM pedidos
UNION ALL SELECT 'detalles_pedidos', COUNT(*) FROM detalles_pedidos
UNION ALL SELECT 'recibos', COUNT(*) FROM recibos
UNION ALL SELECT 'rutasEntrega', COUNT(*) FROM rutasEntrega
UNION ALL SELECT 'rutasParada', COUNT(*) FROM rutasParada
UNION ALL SELECT 'codigo_restablecimiento', COUNT(*) FROM codigo_restablecimiento
UNION ALL SELECT 'revoked_tokens', COUNT(*) FROM revoked_tokens;

-- Usuarios con su rol y perfil
SELECT u.idUsuario, u.nombre, u.apellido, u.correo, r.nombre AS rol, u.estado,
       u.cliente_idCliente, u.panadero_idPanadero, u.domiciliario_idDomiciliario
FROM usuarios u
INNER JOIN roles r ON r.idRol = u.Rol_idRol
ORDER BY u.idUsuario;

-- Productos con inventario y alerta de stock
SELECT p.idProducto, p.nombre, p.precio, p.estado, p.categoria,
       i.stockMinimo, i.stockActual,
       CASE WHEN i.stockActual = 0 THEN 'AGOTADO'
            WHEN i.stockActual < i.stockMinimo THEN 'STOCK BAJO'
            ELSE 'OK' END AS estadoStock
FROM productos p
INNER JOIN inventarios i ON i.producto_idProducto = p.idProducto
ORDER BY p.idProducto;

-- Pedidos con cliente, domiciliario, recibo y verificación del total
SELECT pe.idPedido, pe.fechaHoraCreacion, pe.estadoPedido,
       uc.correo AS cliente, ud.correo AS domiciliario,
       r.totalPagar,
       (SELECT SUM(dp.cantidad * dp.precioFijo) FROM detalles_pedidos dp
         WHERE dp.pedido_idPedido = pe.idPedido) AS totalCalculado
FROM pedidos pe
INNER JOIN usuarios uc ON uc.cliente_idCliente = pe.cliente_idCliente
LEFT JOIN usuarios ud ON ud.domiciliario_idDomiciliario = pe.domiciliario_idDomiciliario
LEFT JOIN recibos r ON r.pedido_idPedido = pe.idPedido
ORDER BY pe.fechaHoraCreacion;

-- Rutas y paradas
SELECT re.idRutasEntrega, re.estadoRuta, ud.correo AS domiciliario,
       rp.pedidos_idPedido, rp.ordenEntrega, rp.estadoParada
FROM rutasEntrega re
INNER JOIN usuarios ud ON ud.domiciliario_idDomiciliario = re.domiciliarios_idDomiciliario
LEFT JOIN rutasParada rp ON rp.rutasEntrega_idRutasEntrega = re.idRutasEntrega
ORDER BY re.idRutasEntrega;
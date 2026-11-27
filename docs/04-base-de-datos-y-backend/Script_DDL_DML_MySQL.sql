-- ============================================================
-- PANIFY | SCRIPT GLOBAL DE DATOS DE PRUEBA 
-- Base: panify (MariaDB / MySQL Workbench)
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
-- 2. PERFILES ESPECÍFICOS
-- Reutiliza FK existente si el usuario ya existe; de lo contrario usa MAX(id) + 1.
-- ============================================================

SET @id_cliente_martin := COALESCE(
    (SELECT cliente_idCliente FROM usuarios WHERE correo = 'mcrmunoz25@gmail.com' AND cliente_idCliente IS NOT NULL ORDER BY idUsuario LIMIT 1),
    (SELECT COALESCE(MAX(idCliente), 0) + 1 FROM clientes)
);
INSERT INTO clientes (idCliente, tipoCliente, direccion)
SELECT @id_cliente_martin, 'Frecuente', 'Calle 13 # 4-50, Soacha, Cundinamarca'
WHERE NOT EXISTS (SELECT 1 FROM clientes WHERE idCliente = @id_cliente_martin);

SET @id_cliente_kevin := COALESCE(
    (SELECT cliente_idCliente FROM usuarios WHERE correo = 'julicahvez12@gmail.com' AND cliente_idCliente IS NOT NULL ORDER BY idUsuario LIMIT 1),
    (SELECT COALESCE(MAX(idCliente), 0) + 1 FROM clientes)
);
INSERT INTO clientes (idCliente, tipoCliente, direccion)
SELECT @id_cliente_kevin, 'Nuevo', 'Carrera 7 # 12-34, Soacha, Cundinamarca'
WHERE NOT EXISTS (SELECT 1 FROM clientes WHERE idCliente = @id_cliente_kevin);

SET @id_panadero_jeison := COALESCE(
    (SELECT panadero_idPanadero FROM usuarios WHERE correo = 'diazacostajeison@gmail.com' AND panadero_idPanadero IS NOT NULL ORDER BY idUsuario LIMIT 1),
    (SELECT COALESCE(MAX(idPanadero), 0) + 1 FROM panaderos)
);
INSERT INTO panaderos (idPanadero, estadoActividad)
SELECT @id_panadero_jeison, 'En Turno'
WHERE NOT EXISTS (SELECT 1 FROM panaderos WHERE idPanadero = @id_panadero_jeison);

SET @id_domiciliario_brayan := COALESCE(
    (SELECT domiciliario_idDomiciliario FROM usuarios WHERE correo = 'sneydermunos0@gmail.com' AND domiciliario_idDomiciliario IS NOT NULL ORDER BY idUsuario LIMIT 1),
    (SELECT COALESCE(MAX(idDomiciliario), 0) + 1 FROM domiciliarios)
);
INSERT INTO domiciliarios (idDomiciliario, estadoDisponibilidad)
SELECT @id_domiciliario_brayan, 'Libre'
WHERE NOT EXISTS (SELECT 1 FROM domiciliarios WHERE idDomiciliario = @id_domiciliario_brayan);

-- ============================================================
-- 3. USUARIOS REALES SOLICITADOS
-- Perfiles opcionales no correspondientes quedan en NULL.
-- ============================================================

INSERT INTO usuarios (
    nombre, apellido, correo, contrasena, telefono, estado,
    Rol_idRol, cliente_idCliente, panadero_idPanadero, domiciliario_idDomiciliario
)
SELECT
    'Martin', 'Cruz Muñoz', 'mcrmunoz25@gmail.com',
    '$argon2id$...', /* COMPLETAR HASH ARGON2ID MARTIN */
    '3000000001', /* COMPLETAR TELEFONO */
    'Activo', /* VERIFICAR ENUM EN USUARIOS.ESTADO */
    @rol_cliente, @id_cliente_martin, NULL, NULL
WHERE NOT EXISTS (SELECT 1 FROM usuarios WHERE correo = 'mcrmunoz25@gmail.com');

INSERT INTO usuarios (
    nombre, apellido, correo, contrasena, telefono, estado,
    Rol_idRol, cliente_idCliente, panadero_idPanadero, domiciliario_idDomiciliario
)
SELECT
    'Brayan Sneyder', 'Devia Muñoz', 'sneydermunos0@gmail.com',
    '$argon2id$...', /* COMPLETAR HASH ARGON2ID BRAYAN */
    '3000000002', /* COMPLETAR TELEFONO */
    'Activo',
    @rol_domiciliario, NULL, NULL, @id_domiciliario_brayan
WHERE NOT EXISTS (SELECT 1 FROM usuarios WHERE correo = 'sneydermunos0@gmail.com');

INSERT INTO usuarios (
    nombre, apellido, correo, contrasena, telefono, estado,
    Rol_idRol, cliente_idCliente, panadero_idPanadero, domiciliario_idDomiciliario
)
SELECT
    'Jeison Alejandro', 'Díaz Acosta', 'diazacostajeison@gmail.com',
    '$argon2id$...', /* COMPLETAR HASH ARGON2ID JEISON */
    '3000000003', /* COMPLETAR TELEFONO */
    'Activo',
    @rol_panadero, NULL, @id_panadero_jeison, NULL
WHERE NOT EXISTS (SELECT 1 FROM usuarios WHERE correo = 'diazacostajeison@gmail.com');

INSERT INTO usuarios (
    nombre, apellido, correo, contrasena, telefono, estado,
    Rol_idRol, cliente_idCliente, panadero_idPanadero, domiciliario_idDomiciliario
)
SELECT
    'Brandon Duvan', 'Guevara Rodriguez', 'brandonduv007@gmail.com',
    '$argon2id$...', /* COMPLETAR HASH ARGON2ID BRANDON */
    '3000000004', /* COMPLETAR TELEFONO */
    'Activo',
    @rol_administrador, NULL, NULL, NULL
WHERE NOT EXISTS (SELECT 1 FROM usuarios WHERE correo = 'brandonduv007@gmail.com');

INSERT INTO usuarios (
    nombre, apellido, correo, contrasena, telefono, estado,
    Rol_idRol, cliente_idCliente, panadero_idPanadero, domiciliario_idDomiciliario
)
SELECT
    'Kevin Julian', 'Gonzalez Chavez', 'julicahvez12@gmail.com',
    '$argon2id$...', /* COMPLETAR HASH ARGON2ID KEVIN */
    '3000000005', /* COMPLETAR TELEFONO */
    'Activo',
    @rol_cliente, @id_cliente_kevin, NULL, NULL
WHERE NOT EXISTS (SELECT 1 FROM usuarios WHERE correo = 'julicahvez12@gmail.com');

-- ============================================================
-- 4. PRODUCTOS
-- Asegura los 10 productos esperados en la validación consultando por nombre.
-- ============================================================

INSERT INTO productos (nombre, precio, estado)
SELECT 'Pan Aliñado', 1500.00, 'Disponible' /* COMPLETAR PRECIO Y ESTADO REALES */
WHERE NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Pan Aliñado');

INSERT INTO productos (nombre, precio, estado)
SELECT 'Pan Rollo', 1500.00, 'Disponible'
WHERE NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Pan Rollo');

INSERT INTO productos (nombre, precio, estado)
SELECT 'Roscon', 2000.00, 'Disponible'
WHERE NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Roscon');

INSERT INTO productos (nombre, precio, estado)
SELECT 'Pan de Queso', 2000.00, 'Disponible'
WHERE NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Pan de Queso');

INSERT INTO productos (nombre, precio, estado)
SELECT 'Pan Baguette', 3000.00, 'Disponible'
WHERE NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Pan Baguette');

INSERT INTO productos (nombre, precio, estado)
SELECT 'Pan Galleta', 1500.00, 'Disponible'
WHERE NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Pan Galleta');

INSERT INTO productos (nombre, precio, estado)
SELECT 'Pan Mani', 1800.00, 'Disponible'
WHERE NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Pan Mani');

INSERT INTO productos (nombre, precio, estado)
SELECT 'Pan Campesino', 3500.00, 'Disponible'
WHERE NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Pan Campesino');

INSERT INTO productos (nombre, precio, estado)
SELECT 'Lenguas', 1500.00, 'Disponible'
WHERE NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Lenguas');

INSERT INTO productos (nombre, precio, estado)
SELECT 'Pan Hojaldre', 2500.00, 'Disponible'
WHERE NOT EXISTS (SELECT 1 FROM productos WHERE nombre = 'Pan Hojaldre');
-- Guardar el modo seguro de esta conexión
SET @modo_seguro_panify = @@SESSION.sql_safe_updates;
SET SESSION sql_safe_updates = 0;

UPDATE productos
SET categoria = 'Panadería'
WHERE categoria IS NULL
  AND nombre IN (
    'Pan Aliñado', 'Pan Rollo', 'Roscon', 'Pan de Queso',
    'Pan Baguette', 'Pan Galleta', 'Pan Mani', 'Pan Campesino',
    'Lenguas', 'Pan Hojaldre'
  );

-- Restaurar el modo seguro de esta conexión
SET SESSION sql_safe_updates = @modo_seguro_panify;

-- ============================================================
-- 5. INVENTARIOS
-- Enlaza cada producto real por nombre (evitando IDs hardcodeados).
-- ============================================================

INSERT INTO inventarios (stockMinimo, stockActual, producto_idProducto)
SELECT 10, 50, p.idProducto
FROM productos p
WHERE p.nombre IN (
    'Pan Aliñado', 'Pan Rollo', 'Roscon', 'Pan de Queso', 'Pan Baguette',
    'Pan Galleta', 'Pan Mani', 'Pan Campesino', 'Lenguas', 'Pan Hojaldre'
)
  AND p.idProducto = (SELECT MIN(p2.idProducto) FROM productos p2 WHERE p2.nombre = p.nombre)
  AND NOT EXISTS (
      SELECT 1 FROM inventarios i WHERE i.producto_idProducto = p.idProducto
  );

-- ============================================================
-- 6. MOVIMIENTOS
-- Resuelve panadero e idProducto reales antes de insertar (corrige error 1452).
-- ============================================================

INSERT INTO movimientos (tipoMovimiento, cantidad, fechaHora, panadero_idPanadero, producto_idProducto)
SELECT 'ENTRADA', 50, '2026-11-25 06:00:00', u.panadero_idPanadero, p.idProducto
FROM usuarios u
INNER JOIN panaderos pa ON pa.idPanadero = u.panadero_idPanadero
INNER JOIN productos p ON p.nombre = 'Pan Baguette'
WHERE u.correo = 'diazacostajeison@gmail.com'
  AND u.panadero_idPanadero IS NOT NULL
  AND p.idProducto = (SELECT MIN(p2.idProducto) FROM productos p2 WHERE p2.nombre = 'Pan Baguette')
  AND NOT EXISTS (
      SELECT 1 FROM movimientos m
      WHERE m.tipoMovimiento = 'ENTRADA'
        AND m.cantidad = 50
        AND m.fechaHora = '2026-11-25 06:00:00'
        AND m.panadero_idPanadero = u.panadero_idPanadero
        AND m.producto_idProducto = p.idProducto
  );

-- ============================================================
-- 7 Y 8. PEDIDOS, DETALLES DE PEDIDOS Y RECIBOS
-- Pedidos de prueba de Martin (08:00:00) y Kevin (08:30:00).
-- ============================================================

INSERT INTO pedidos (
    fechaHoraCreacion,
    fechaHoraEntregaEstimada,
    estadoPedido,
    cliente_idCliente,
    domiciliario_idDomiciliario
)
SELECT '2026-11-25 08:00:00', '2026-11-25 09:00:00', 'Entregado',
       uc.cliente_idCliente, ud.domiciliario_idDomiciliario
FROM usuarios uc
INNER JOIN clientes c ON c.idCliente = uc.cliente_idCliente
CROSS JOIN usuarios ud
INNER JOIN domiciliarios d ON d.idDomiciliario = ud.domiciliario_idDomiciliario
WHERE uc.correo = 'mcrmunoz25@gmail.com'
  AND ud.correo = 'sneydermunos0@gmail.com'
  AND uc.cliente_idCliente IS NOT NULL
  AND ud.domiciliario_idDomiciliario IS NOT NULL
  AND NOT EXISTS (
      SELECT 1 FROM pedidos pe
      WHERE pe.fechaHoraCreacion = '2026-11-25 08:00:00'
        AND pe.cliente_idCliente = uc.cliente_idCliente
  );

INSERT INTO pedidos (
    fechaHoraCreacion,
    fechaHoraEntregaEstimada,
    estadoPedido,
    cliente_idCliente,
    domiciliario_idDomiciliario
)
SELECT '2026-11-25 08:30:00', '2026-11-25 09:30:00', 'Entregado',
       uc.cliente_idCliente, ud.domiciliario_idDomiciliario
FROM usuarios uc
INNER JOIN clientes c ON c.idCliente = uc.cliente_idCliente
CROSS JOIN usuarios ud
INNER JOIN domiciliarios d ON d.idDomiciliario = ud.domiciliario_idDomiciliario
WHERE uc.correo = 'julicahvez12@gmail.com'
  AND ud.correo = 'sneydermunos0@gmail.com'
  AND uc.cliente_idCliente IS NOT NULL
  AND ud.domiciliario_idDomiciliario IS NOT NULL
  AND NOT EXISTS (
      SELECT 1 FROM pedidos pe
      WHERE pe.fechaHoraCreacion = '2026-11-25 08:30:00'
        AND pe.cliente_idCliente = uc.cliente_idCliente
  );

-- ============================================================
-- 9. DETALLES DE PEDIDOS (BLOQUE CORREGIDO SIN ERROR 1064)
-- ============================================================

INSERT INTO detalles_pedidos (precioFijo, cantidad, pedido_idPedido, producto_idProducto)
SELECT p.precio, 2, pe.idPedido, p.idProducto
FROM pedidos pe
INNER JOIN clientes c ON c.idCliente = pe.cliente_idCliente
INNER JOIN usuarios u ON u.cliente_idCliente = c.idCliente
INNER JOIN productos p ON p.nombre = 'Pan Baguette'
WHERE u.correo = 'julicahvez12@gmail.com'
  AND pe.fechaHoraCreacion = '2026-11-25 08:30:00'
  AND p.idProducto = (SELECT MIN(p2.idProducto) FROM productos p2 WHERE p2.nombre = 'Pan Baguette')
  AND NOT EXISTS (
      SELECT 1 FROM detalles_pedidos dp
      WHERE dp.pedido_idPedido = pe.idPedido AND dp.producto_idProducto = p.idProducto
  );

INSERT INTO detalles_pedidos (precioFijo, cantidad, pedido_idPedido, producto_idProducto)
SELECT p.precio, 2, pe.idPedido, p.idProducto
FROM pedidos pe
INNER JOIN clientes c ON c.idCliente = pe.cliente_idCliente
INNER JOIN usuarios u ON u.cliente_idCliente = c.idCliente
INNER JOIN productos p ON p.nombre = 'Roscon'
WHERE u.correo = 'julicahvez12@gmail.com'
  AND pe.fechaHoraCreacion = '2026-11-25 08:30:00'
  AND p.idProducto = (SELECT MIN(p2.idProducto) FROM productos p2 WHERE p2.nombre = 'Roscon')
  AND NOT EXISTS (
      SELECT 1 FROM detalles_pedidos dp
      WHERE dp.pedido_idPedido = pe.idPedido AND dp.producto_idProducto = p.idProducto
  );

-- ============================================================
-- 10. RUTA DE ENTREGA Y PARADAS
-- ============================================================

SET @url_ruta_panify = 'https://www.google.com/maps/dir/Soacha,+Cundinamarca/Soacha,+Cundinamarca';

INSERT INTO rutasentrega (estadoRuta, urlRutaGoogle, domiciliarios_idDomiciliario)
SELECT 'COMPLETADA', @url_ruta_panify, d.idDomiciliario
FROM usuarios u
INNER JOIN domiciliarios d ON d.idDomiciliario = u.domiciliario_idDomiciliario
WHERE u.correo = 'sneydermunos0@gmail.com'
  AND u.domiciliario_idDomiciliario IS NOT NULL
  AND NOT EXISTS (
      SELECT 1 FROM rutasentrega r
      WHERE r.domiciliarios_idDomiciliario = d.idDomiciliario
        AND r.urlRutaGoogle = @url_ruta_panify
  );

INSERT INTO rutasparada (rutasEntrega_idRutasEntrega, pedidos_idPedido, ordenEntrega, estadoParada)
SELECT re.idRutasEntrega, pe.idPedido, 1, 'ENTREGADA'
FROM rutasentrega re
INNER JOIN domiciliarios d ON d.idDomiciliario = re.domiciliarios_idDomiciliario
INNER JOIN usuarios ud ON ud.domiciliario_idDomiciliario = d.idDomiciliario
INNER JOIN pedidos pe ON pe.fechaHoraCreacion = '2026-11-25 08:00:00'
INNER JOIN clientes c ON c.idCliente = pe.cliente_idCliente
INNER JOIN usuarios uc ON uc.cliente_idCliente = c.idCliente
WHERE ud.correo = 'sneydermunos0@gmail.com'
  AND uc.correo = 'mcrmunoz25@gmail.com'
  AND re.urlRutaGoogle = @url_ruta_panify
  AND NOT EXISTS (
      SELECT 1 FROM rutasparada rp
      WHERE rp.rutasEntrega_idRutasEntrega = re.idRutasEntrega
        AND rp.pedidos_idPedido = pe.idPedido
  );

INSERT INTO rutasparada (rutasEntrega_idRutasEntrega, pedidos_idPedido, ordenEntrega, estadoParada)
SELECT re.idRutasEntrega, pe.idPedido, 2, 'ENTREGADA'
FROM rutasentrega re
INNER JOIN domiciliarios d ON d.idDomiciliario = re.domiciliarios_idDomiciliario
INNER JOIN usuarios ud ON ud.domiciliario_idDomiciliario = d.idDomiciliario
INNER JOIN pedidos pe ON pe.fechaHoraCreacion = '2026-11-25 08:30:00'
INNER JOIN clientes c ON c.idCliente = pe.cliente_idCliente
INNER JOIN usuarios uc ON uc.cliente_idCliente = c.idCliente
WHERE ud.correo = 'sneydermunos0@gmail.com'
  AND uc.correo = 'julicahvez12@gmail.com'
  AND re.urlRutaGoogle = @url_ruta_panify
  AND NOT EXISTS (
      SELECT 1 FROM rutasparada rp
      WHERE rp.rutasEntrega_idRutasEntrega = re.idRutasEntrega
        AND rp.pedidos_idPedido = pe.idPedido
  );

-- ============================================================
-- 11. TABLAS DE SEGURIDAD
-- codigo_restablecimiento, revoked_tokens y alembic_version intactas.
-- ============================================================

COMMIT;

-- ============================================================
-- 12. VALIDACIÓN FINAL
-- ============================================================

SELECT u.idUsuario, u.nombre, u.apellido, u.correo, r.nombre AS rol,
       u.telefono, u.estado,
       u.cliente_idCliente, u.panadero_idPanadero, u.domiciliario_idDomiciliario
FROM usuarios u
INNER JOIN roles r ON r.idRol = u.Rol_idRol
WHERE u.correo IN (
    'mcrmunoz25@gmail.com',
    'sneydermunos0@gmail.com',
    'diazacostajeison@gmail.com',
    'brandonduv007@gmail.com',
    'julicahvez12@gmail.com'
)
ORDER BY u.idUsuario;

SELECT p.idProducto, p.nombre, p.precio, p.estado, p.categoria,
       i.stockMinimo, i.stockActual
FROM productos p
INNER JOIN inventarios i ON i.producto_idProducto = p.idProducto
WHERE p.nombre IN (
    'Pan Aliñado', 'Pan Rollo', 'Roscon', 'Pan de Queso', 'Pan Baguette',
    'Pan Galleta', 'Pan Mani', 'Pan Campesino', 'Lenguas', 'Pan Hojaldre'
)
ORDER BY p.idProducto;

SELECT m.idMovimiento, m.tipoMovimiento, m.cantidad, m.fechaHora,
       pa.idPanadero, p.nombre AS producto
FROM movimientos m
INNER JOIN panaderos pa ON pa.idPanadero = m.panadero_idPanadero
INNER JOIN productos p ON p.idProducto = m.producto_idProducto
INNER JOIN usuarios u ON u.panadero_idPanadero = pa.idPanadero
WHERE u.correo = 'diazacostajeison@gmail.com'
ORDER BY m.fechaHora;

SELECT pe.idPedido, pe.fechaHoraCreacion, pe.fechaHoraEntregaEstimada, pe.estadoPedido,
       uc.correo AS cliente, ud.correo AS domiciliario,
       re.estadoRuta, r.totalPagar
FROM pedidos pe
INNER JOIN usuarios uc ON uc.cliente_idCliente = pe.cliente_idCliente
INNER JOIN usuarios ud ON ud.domiciliario_idDomiciliario = pe.domiciliario_idDomiciliario
LEFT JOIN recibos r ON r.pedido_idPedido = pe.idPedido
LEFT JOIN rutasparada rp ON rp.pedidos_idPedido = pe.idPedido
LEFT JOIN rutasentrega re ON re.idRutasEntrega = rp.rutasEntrega_idRutasEntrega
WHERE uc.correo IN ('mcrmunoz25@gmail.com', 'julicahvez12@gmail.com')
  AND pe.fechaHoraCreacion IN ('2026-11-25 08:00:00', '2026-11-25 08:30:00')
ORDER BY pe.fechaHoraCreacion;

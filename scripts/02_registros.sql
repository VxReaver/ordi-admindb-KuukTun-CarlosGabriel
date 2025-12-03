
-- Almacenes
INSERT IGNORE INTO almacenes (id_almacen, nombre, ciudad, direccion, telefono, creado_por) VALUES
(1, 'Matriz Mérida', 'Mérida', 'Calle 60 #123', '9991234567', 'admin'),
(2, 'Sucursal Cancún', 'Cancún', 'Av. Tulum #456', '9987654321', 'admin'),
(3, 'Sucursal CDMX', 'Ciudad de México', 'Insurgentes Sur #789', '5551234567', 'admin'),
(4, 'Sucursal Monterrey', 'Monterrey', 'Av. Constitución #321', '8181234567', 'admin'),
(5, 'Sucursal Guadalajara', 'Guadalajara', 'Av. Vallarta #654', '3331234567', 'admin');

-- Empleados
INSERT IGNORE INTO empleados (id_empleado, nombre, apellido, puesto, telefono, creado_por) VALUES
(1, 'Carlos', 'García', 'Jefe de almacén', '9991112233', 'admin'),
(2, 'Ana', 'López', 'Auxiliar', '9982223344', 'admin'),
(3, 'Luis', 'Martínez', 'Vendedor', '5553334455', 'admin'),
(4, 'María', 'Hernández', 'Auxiliar', '8184445566', 'admin'),
(5, 'Jorge', 'Pérez', 'Supervisor', '3335556677', 'admin');

-- Clientes
INSERT IGNORE INTO clientes (id_cliente, nombre, contacto, telefono, email, creado_por) VALUES
(1, 'ElectroPartes SA', 'Juan Torres', '9998887766', 'ventas@electropartes.com', 'admin'),
(2, 'Refaccionaria Maya', 'Laura Ruiz', '9987776655', 'contacto@mayaref.com', 'admin'),
(3, 'Distribuidora Norte', 'Pedro Díaz', '5556665544', 'info@distribuidoranorte.mx', 'admin'),
(4, 'Electronix', 'Sofía Gómez', '8185554433', 'ventas@electronix.mx', 'admin'),
(5, 'TecnoRed', 'Miguel Castro', '3334443322', 'contacto@tecnored.com', 'admin');

-- Proveedores
INSERT IGNORE INTO proveedores (id_proveedor, nombre, contacto, telefono, email, creado_por) VALUES
(1, 'Proveedora del Sureste', 'Alberto Lima', '9992221111', 'alima@proveedorasureste.com', 'admin'),
(2, 'ElectroSuministros', 'Beatriz Salas', '9983332222', 'bsalas@electrosum.com', 'admin'),
(3, 'GlobalParts', 'Carlos Méndez', '5554443333', 'cmendez@globalparts.com', 'admin'),
(4, 'RefaExpress', 'Diana Ríos', '8185556666', 'drios@refaexpress.com', 'admin'),
(5, 'TecnoImport', 'Ernesto Vega', '3336665555', 'evega@tecnoimport.com', 'admin');

-- Productos
INSERT IGNORE INTO productos (id_producto, codigo, nombre, descripcion, precio, id_proveedor, creado_por) VALUES
(1, 'USB-C-001', 'Cable USB C', 'Cable de datos y carga USB tipo C', 89.00, 1, 'admin'),
(2, 'HDMI-002', 'Cable HDMI', 'Cable HDMI 2.0 1.5m', 120.00, 2, 'admin'),
(3, 'BAT-003', 'Batería CR2032', 'Batería de litio 3V', 15.00, 3, 'admin'),
(4, 'ADP-004', 'Adaptador AC/DC', 'Adaptador universal 12V 2A', 150.00, 4, 'admin'),
(5, 'FUS-005', 'Fusible 5A', 'Fusible rápido 5 amperes', 8.00, 5, 'admin');

-- Inventarios
INSERT IGNORE INTO inventarios (id_inventario, id_producto, id_almacen, cantidad, creado_por) VALUES
(1, 1, 1, 100, 'admin'),
(2, 2, 2, 50, 'admin'),
(3, 3, 3, 200, 'admin'),
(4, 4, 4, 80, 'admin'),
(5, 5, 5, 150, 'admin');

-- Movimientos
INSERT IGNORE INTO movimientos (id_movimiento, id_inventario, tipo, cantidad, fecha, id_empleado, creado_por) VALUES
(1, 1, 'entrada', 100, '2025-12-01 09:00:00', 1, 'admin'),
(2, 2, 'entrada', 50, '2025-12-01 10:00:00', 2, 'admin'),
(3, 3, 'entrada', 200, '2025-12-01 11:00:00', 3, 'admin'),
(4, 4, 'entrada', 80, '2025-12-01 12:00:00', 4, 'admin'),
(5, 5, 'entrada', 150, '2025-12-01 13:00:00', 5, 'admin');

-- Pedidos
INSERT IGNORE INTO pedidos (id_pedido, id_cliente, fecha, total, creado_por) VALUES
(1, 1, '2025-12-01 14:00:00', 178.00, 'admin'),
(2, 2, '2025-12-01 15:00:00', 240.00, 'admin'),
(3, 3, '2025-12-01 16:00:00', 30.00, 'admin'),
(4, 4, '2025-12-01 17:00:00', 300.00, 'admin'),
(5, 5, '2025-12-01 18:00:00', 16.00, 'admin');

-- Pedido detalle
INSERT IGNORE INTO pedido_detalle (id_detalle, id_pedido, id_producto, cantidad, precio_unitario, creado_por) VALUES
(1, 1, 1, 2, 89.00, 'admin'),
(2, 2, 2, 2, 120.00, 'admin'),
(3, 3, 3, 2, 15.00, 'admin'),
(4, 4, 4, 2, 150.00, 'admin'),
(5, 5, 5, 2, 8.00, 'admin');

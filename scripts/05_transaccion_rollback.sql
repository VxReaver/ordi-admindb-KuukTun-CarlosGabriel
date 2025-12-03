-- Script 05: Transacción con error intencional que genera ROLLBACK
-- Este script simula un escenario donde una inserción falla
-- y el sistema revierte todos los cambios

START TRANSACTION;

-- Insertamos algunos productos correctamente
INSERT INTO productos (codigo, nombre, descripcion, precio, id_proveedor, creado_por) VALUES
('TARJETA-001', 'Tarjeta Gráfica RTX 4080', 'Tarjeta de video NVIDIA RTX 4080 12GB', 8500.00, 1, 'admin'),
('FUENTE-002', 'Fuente 850W', 'Fuente de poder modular 850W certificada 80+Gold', 2200.00, 2, 'admin'),
('COOLER-003', 'Refrigerador CPU', 'Refrigerador de aire para CPU líquido AIO', 1800.00, 3, 'admin'),
('CABLE-004', 'Cable de poder', 'Cable de poder tripolar de 3 metros', 180.00, 4, 'admin');

-- ERROR INTENCIONAL: Intentar insertar con un código que ya existe
-- Esto genera una violación de restricción UNIQUE y causa un error
-- que provoca el ROLLBACK de toda la transacción


INSERT INTO productos (codigo, nombre, descripcion, precio, id_proveedor, creado_por) VALUES
('MODEM-005', 'Módem 5G', 'Módem de conexión 5G ultrarrápido', 2500.00, 999, 'admin');
-- ERROR: El id_proveedor 999 no existe en la tabla proveedores
-- Esto violará la restricción de clave foránea (FOREIGN KEY)
-- y causará que la transacción completa sea revertida

-- Si ocurre error, ejecutar ROLLBACK automáticamente
ROLLBACK;

-- Mensaje de confirmación
SELECT 'Transacción revertida con ROLLBACK - Error detectado' AS mensaje;
SELECT COUNT(*) AS total_productos FROM productos;

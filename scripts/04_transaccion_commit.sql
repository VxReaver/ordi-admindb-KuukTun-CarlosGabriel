-- Script 04: Transacción correcta con COMMIT
-- Inserta 10 productos correctamente en la tabla productos
-- Si todo funciona, se ejecuta COMMIT para confirmar los cambios

START TRANSACTION;

-- Insertar 10 productos nuevos correctamente
INSERT INTO productos (codigo, nombre, descripcion, precio, id_proveedor, creado_por) VALUES
('PROC-001', 'Procesador Intel i7', 'Procesador Intel Core i7 de 12ª generación', 4500.00, 1, 'admin'),
('RAM-002', 'Memoria RAM 16GB', 'Módulo de memoria RAM DDR4 16GB 3200MHz', 890.00, 2, 'admin'),
('SSD-003', 'Disco SSD 1TB', 'Disco de estado sólido NVMe 1TB', 1200.00, 3, 'admin'),
('MONI-004', 'Monitor 27"', 'Monitor LED 27 pulgadas Full HD IPS', 2100.00, 4, 'admin'),
('TECLADO-005', 'Teclado Mecánico', 'Teclado mecánico RGB con switches Blue', 1500.00, 5, 'admin'),
('MOUSE-006', 'Mouse Inalámbrico', 'Mouse inalámbrico con sensor óptico', 350.00, 1, 'admin'),
('WEBCAM-007', 'Webcam 1080p', 'Cámara web Full HD con micrófono', 650.00, 2, 'admin'),
('AURICULAR-008', 'Auriculares Bluetooth', 'Auriculares inalámbricos con cancelación de ruido', 1200.00, 3, 'admin'),
('CABLE-009', 'Cable de red Cat6', 'Cable de red categoría 6 de 5 metros', 120.00, 4, 'admin'),
('SWITCH-010', 'Switch 24 puertos', 'Switch Ethernet administrable 24 puertos', 3500.00, 5, 'admin');

-- Si todo funciona correctamente, confirmar la transacción
COMMIT;

-- Mensaje de confirmación
SELECT 'Transacción completada exitosamente con COMMIT' AS mensaje;
SELECT COUNT(*) AS total_productos FROM productos;

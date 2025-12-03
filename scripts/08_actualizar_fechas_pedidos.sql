-- Script para actualizar fechas de pedidos a noviembre 2025
-- para que los reportes funcionen correctamente

UPDATE pedidos 
SET fecha = '2025-11-05 10:00:00' 
WHERE id_pedido = 1;

UPDATE pedidos 
SET fecha = '2025-11-10 14:30:00' 
WHERE id_pedido = 2;

UPDATE pedidos 
SET fecha = '2025-11-15 09:15:00' 
WHERE id_pedido = 3;

UPDATE pedidos 
SET fecha = '2025-11-20 16:45:00' 
WHERE id_pedido = 4;

UPDATE pedidos 
SET fecha = '2025-11-25 11:20:00' 
WHERE id_pedido = 5;

-- Confirmar actualización
SELECT id_pedido, fecha FROM pedidos ORDER BY id_pedido;

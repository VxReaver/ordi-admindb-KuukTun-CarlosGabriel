-- Script 07: Reporte de ventas del 05-11-2025 al 30-11-2025
-- Incluye: nombre del producto, cliente, fecha, piezas, total y almacén
-- Considerando que los almacenes están abiertos 24 horas

SELECT 
    p.nombre AS nombre_producto,
    c.nombre AS nombre_cliente,
    pe.fecha AS fecha_venta,
    pd.cantidad AS piezas_vendidas,
    (pd.cantidad * pd.precio_unitario) AS total_vendido,
    a.nombre AS nombre_almacen,
    a.ciudad AS ciudad_almacen
FROM 
    pedidos pe
    INNER JOIN clientes c ON pe.id_cliente = c.id_cliente
    INNER JOIN pedido_detalle pd ON pe.id_pedido = pd.id_pedido
    INNER JOIN productos p ON pd.id_producto = p.id_producto
    -- Obtener el almacén del inventario asociado al producto
    INNER JOIN inventarios inv ON p.id_producto = inv.id_producto
    INNER JOIN almacenes a ON inv.id_almacen = a.id_almacen
WHERE 
    -- Filtrar por rango de fechas: 05-11-2025 al 30-11-2025 (incluye 24 horas)
    pe.fecha >= '2025-11-05 00:00:00'
    AND pe.fecha <= '2025-11-30 23:59:59'
ORDER BY 
    pe.fecha DESC,
    c.nombre ASC,
    p.nombre ASC;

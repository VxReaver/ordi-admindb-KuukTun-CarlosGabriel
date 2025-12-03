-- Script 06: Reporte de los 3 productos más vendidos en noviembre 2025
-- Obtiene: nombre del producto, total de piezas vendidas y total de venta
-- Considerando que los almacenes están abiertos 24 horas

SELECT 
    p.nombre AS nombre_producto,
    p.codigo AS codigo_producto,
    SUM(pd.cantidad) AS total_piezas_vendidas,
    SUM(pd.cantidad * pd.precio_unitario) AS total_venta,
    COUNT(DISTINCT pe.id_pedido) AS cantidad_pedidos
FROM 
    pedido_detalle pd
    INNER JOIN productos p ON pd.id_producto = p.id_producto
    INNER JOIN pedidos pe ON pd.id_pedido = pe.id_pedido
WHERE 
    -- Filtrar por mes de noviembre 2025 (considerando 24 horas)
    YEAR(pe.fecha) = 2025
    AND MONTH(pe.fecha) = 11
GROUP BY 
    p.id_producto,
    p.nombre,
    p.codigo
ORDER BY 
    total_piezas_vendidas DESC
LIMIT 3;

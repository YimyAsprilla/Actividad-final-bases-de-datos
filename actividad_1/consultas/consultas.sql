SELECT
    p.nombre AS nombre_producto,
    SUM(dp.cantidad) AS total_vendido
FROM
    detalle_pedido AS dp
JOIN
    producto AS p ON dp.ID_producto = p.ID_producto
GROUP BY
    p.nombre
ORDER BY
    total_vendido DESC
LIMIT 1;

SELECT
    cp.Desc_Categoria AS nombre_categoria,
    COUNT(p.ID_producto) AS total_productos
FROM
    producto AS p
JOIN
    Categoria_producto AS cp ON p.Categoria = cp.Id_Categoria
GROUP BY
    cp.Desc_Categoria
ORDER BY
    total_productos DESC
LIMIT 1;

SELECT
    YEAR(p.fecha_pedido) AS anio_venta,
    SUM(dp.cantidad * dp.precio_unidad) AS total_ventas
FROM
    detalle_pedido AS dp
JOIN
    pedido AS p ON dp.ID_pedido = p.ID_pedido
GROUP BY
    anio_venta
ORDER BY
    total_ventas DESC
LIMIT 1;
-- Comparación de registros entre origen y staging
SELECT 'oficina' AS tabla,
       (SELECT COUNT(*) FROM jardineria.oficina) AS origen,
       (SELECT COUNT(*) FROM jardineria_staging.stg_oficina) AS staging;

SELECT 'empleado' AS tabla,
       (SELECT COUNT(*) FROM jardineria.empleado) AS origen,
       (SELECT COUNT(*) FROM jardineria_staging.stg_empleado) AS staging;

SELECT 'categoria_producto' AS tabla,
       (SELECT COUNT(*) FROM jardineria.categoria_producto) AS origen,
       (SELECT COUNT(*) FROM jardineria_staging.stg_categoria_producto) AS staging;

SELECT 'cliente' AS tabla,
       (SELECT COUNT(*) FROM jardineria.cliente) AS origen,
       (SELECT COUNT(*) FROM jardineria_staging.stg_cliente) AS staging;

SELECT 'pedido' AS tabla,
       (SELECT COUNT(*) FROM jardineria.pedido) AS origen,
       (SELECT COUNT(*) FROM jardineria_staging.stg_pedido) AS staging;

SELECT 'producto' AS tabla,
       (SELECT COUNT(*) FROM jardineria.producto) AS origen,
       (SELECT COUNT(*) FROM jardineria_staging.stg_producto) AS staging;

SELECT 'detalle_pedido' AS tabla,
       (SELECT COUNT(*) FROM jardineria.detalle_pedido) AS origen,
       (SELECT COUNT(*) FROM jardineria_staging.stg_detalle_pedido) AS staging;

SELECT 'pago' AS tabla,
       (SELECT COUNT(*) FROM jardineria.pago) AS origen,
       (SELECT COUNT(*) FROM jardineria_staging.stg_pago) AS staging;
       
       
select * from jardineria_staging.

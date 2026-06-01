USE [AkirasBoutiques];
GO

-- 1. Seleccionar los clientes del año 2021 en base a la fecha de la factura.
SELECT f.id_factura, 
       CAST(c.nombre AS VARCHAR(100)) AS Nombre, 
       CAST(c.apellido AS VARCHAR(100)) AS Apellido, 
       f.fecha
FROM factura f
JOIN cliente c ON f.id_cliente = c.id_cliente
WHERE YEAR(f.fecha) = 2021;
GO

-- 2. Seleccionar los clientes de 2022 (hasta el momento) en base a la fecha de la factura.
SELECT f.id_factura, 
       CAST(c.nombre AS VARCHAR(100)) AS Nombre, 
       CAST(c.apellido AS VARCHAR(100)) AS Apellido, 
       f.fecha
FROM factura f
JOIN cliente c ON f.id_cliente = c.id_cliente
WHERE YEAR(f.fecha) = 2022;
GO

-- 3. Seleccionar los clientes de diciembre de 2021.
SELECT f.id_factura, 
       CAST(c.nombre AS VARCHAR(100)) AS Nombre, 
       CAST(c.apellido AS VARCHAR(100)) AS Apellido, 
       f.fecha
FROM factura f
JOIN cliente c ON f.id_cliente = c.id_cliente
WHERE YEAR(f.fecha) = 2021 AND MONTH(f.fecha) = 12;
GO

-- 4. ¿Qué compras han realizado los siguientes clientes específicos?
SELECT CAST(c.nombre AS VARCHAR(100)) AS Nombre, 
       CAST(c.apellido AS VARCHAR(100)) AS Apellido, 
       CAST(p.nombre AS VARCHAR(100)) AS Producto_Comprado, 
       d.cantidad, 
       f.fecha
FROM cliente c
JOIN factura f ON c.id_cliente = f.id_cliente
JOIN detalle d ON f.id_detalle = d.id_detalle
JOIN producto p ON d.id_producto = p.id_producto
WHERE CAST(c.nombre AS VARCHAR(100)) LIKE '%Valentina Anastasia%'
   OR CAST(c.nombre AS VARCHAR(100)) LIKE '%Zayra Manuela%'
   OR CAST(c.nombre AS VARCHAR(100)) LIKE '%Dante Eduardo%'
   OR CAST(c.nombre AS VARCHAR(100)) LIKE '%Ana Maribel%'
   OR CAST(c.nombre AS VARCHAR(100)) LIKE '%Rodrigo Ismael%';
GO

-- 5. Seleccionar el producto que más ventas ha tenido.
SELECT TOP 1 
       CAST(p.nombre AS VARCHAR(100)) AS Producto, 
       SUM(d.cantidad) AS Total_Vendido
FROM detalle d
JOIN producto p ON d.id_producto = p.id_producto
GROUP BY CAST(p.nombre AS VARCHAR(100))
ORDER BY Total_Vendido DESC;
GO

-- 6. ¿Qué producto tienen más cantidad en stock?
SELECT TOP 1 
       CAST(nombre AS VARCHAR(100)) AS Producto, 
       stock AS Cantidad_En_Stock
FROM producto
ORDER BY stock DESC;
GO

-- 7. Ordenar, de la más antigua a la más reciente, las compras que ha habido en la tienda.
SELECT f.id_factura, 
       CAST(c.nombre AS VARCHAR(100)) AS Nombre, 
       CAST(c.apellido AS VARCHAR(100)) AS Apellido, 
       f.fecha
FROM factura f
JOIN cliente c ON f.id_cliente = c.id_cliente
ORDER BY f.fecha ASC;
GO

-- 8. Ordenar alfabéticamente los nombres de todos los clientes de la tienda.
SELECT CAST(nombre AS VARCHAR(100)) AS Nombre, 
       CAST(apellido AS VARCHAR(100)) AS Apellido
FROM cliente
ORDER BY Nombre ASC, Apellido ASC;
GO

-- 9. Seleccionar cuáles productos pertenecen a cada categoría. 
SELECT CAST(c.nombre AS VARCHAR(100)) AS Categoria, 
       CAST(p.nombre AS VARCHAR(100)) AS Producto
FROM producto p
JOIN categoria c ON p.id_categoria = c.id_categoria
WHERE CAST(c.nombre AS VARCHAR(100)) IN ('Falda', 'Pantalón', 'Chamarra', 'Zapato', 'Accesorios')
ORDER BY Categoria ASC;
GO

-- 10. Seleccionar los encargados de las sucursales de la tienda Akira’s Boutique.
SELECT Nombre_Sucursal, 
       Encargado
FROM Sucursales;
GO

-- 11. Seleccionar los empleados que trabajan en la sucursal de Akira’s Boutique: Constitución.
SELECT e.Nombre AS Empleado, 
       s.Nombre_Sucursal
FROM Empleados e
JOIN Sucursales s ON e.Num_Sucursal = s.Num_Sucursal
WHERE s.Nombre_Sucursal LIKE '%Constitución%';
GO

-- 12. ¿Qué clientes son mayores de 30 años?
SELECT CAST(nombre AS VARCHAR(100)) AS Nombre, 
       CAST(apellido AS VARCHAR(100)) AS Apellido, 
       fec_nac AS Fecha_Nacimiento,
       DATEDIFF(YEAR, fec_nac, GETDATE()) AS Edad
FROM cliente
WHERE DATEDIFF(YEAR, fec_nac, GETDATE()) > 30
ORDER BY Edad DESC;
GO
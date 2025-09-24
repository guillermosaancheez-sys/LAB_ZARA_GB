USE ZaraBusiness;

-- 1. Selecciona todos los clientes.
SELECT * FROM Clientes;

-- 2. Selecciona todos los empleados.
SELECT * FROM Empleados;

-- 3. Selecciona todas las tiendas.
SELECT * FROM Tiendas;

-- 4. Selecciona todas las prendas de ropa.
SELECT * FROM Prendas;

-- 5. Clientes cuyo nombre comienza con "L".
SELECT * FROM Clientes
WHERE nombre_cliente LIKE 'L%';

-- 6. Cuenta cuántos clientes hay.
SELECT COUNT(*) AS total_clientes
FROM Clientes;

-- 7. Compras después del 1 de mayo 2023.
SELECT * FROM Compras
WHERE fecha_compra > '2023-05-01';

-- 8. Actualiza correo de un cliente específico (ej. id_cliente=1).
UPDATE Clientes
SET email_cliente = 'nuevo.email@email.com'
WHERE id_cliente = 1;

-- 9. Elimina un cliente por su ID (ej. id_cliente=1).
DELETE FROM clientes
WHERE id_cliente = 1;

-- 10. Prendas de color Negro.
SELECT * FROM Prendas
WHERE LOWER(color) = 'negro';

-- 11. Tiendas en Madrid.
SELECT * FROM Tiendas
WHERE ciudad = 'Madrid';

-- 12. Cuántas prendas con precio > 50.
SELECT COUNT(*) AS prendas_caras
FROM Prendas
WHERE precio > 50;

-- 13. Empleados que trabajan en la tienda 1.
SELECT * FROM Empleados
WHERE tienda_id = 1;

-- 14. Clientes cuyo nombre contiene "Andrés".
SELECT * FROM Clientes
WHERE nombre_cliente LIKE '%Andrés%';

-- 15. Compras del cliente con ID 2.
SELECT * FROM Compras
WHERE id_cliente = 2;

-- 16. Elimina compras con monto < 30.
DELETE FROM Compras
WHERE monto_total < 30;

-- 17. Prendas con precio entre 20 y 40.
SELECT * FROM Prendas
WHERE precio BETWEEN 20 AND 40;

-- 18. Empleados cuyo nombre contiene "a".
SELECT * FROM Empleados
WHERE nombre_empleado LIKE '%a%';

-- 19. Las 5 prendas más caras.
SELECT *
FROM Prendas
ORDER BY precio DESC
LIMIT 5;

-- 20. Compras de cliente 2 con monto > 75.
SELECT *
FROM Compras
WHERE id_cliente = 2 AND monto_total > 75;

-- 21. Prendas talla M.
SELECT * FROM Prendas
WHERE talla = 'M';

-- 22. Actualiza la talla de una prenda (ej. id_prenda=1).
UPDATE Prendas
SET talla = 'L'
WHERE id_prenda = 1;

-- 23. Empleados contratados después del 1 de enero 2022.
SELECT *
FROM Empleados
WHERE fecha_contratacion > '2022-01-01';

-- 24. Tiendas en Barcelona.
SELECT *
FROM Tiendas
WHERE ciudad = 'Barcelona';

-- 25. Elimina un empleado por su ID (ej. id_empleado=1).
DELETE FROM Empleados
WHERE id_empleado = 1;

-- 26. Compras antes del 1 de julio 2023.
SELECT *
FROM Compras
WHERE fecha_compra < '2023-07-01';

-- 27. Prendas cuyo nombre termine en "eta".
SELECT *
FROM Prendas
WHERE tipo_prenda LIKE '%eta';

-- 28. Clientes que no tengan email con "hotmail".
SELECT *
FROM Clientes
WHERE email_cliente NOT LIKE '%hotmail%';

-- 29. Cuántas compras en septiembre 2023.
SELECT COUNT(*) AS compras_sep_2023
FROM Compras
WHERE fecha_compra BETWEEN '2023-09-01' AND '2023-09-30';

-- 30. Actualiza la dirección de una tienda (ej. id_tienda=1).
UPDATE Tiendas
SET direccion = 'Nueva Dirección 123'
WHERE id_tienda = 1;

-- 31. Prendas que sean camisetas.
SELECT *
FROM Prendas
WHERE(tipo_prenda) = 'camiseta';

-- 32. Elimina prendas con precio < 20.
DELETE FROM Prendas
WHERE precio < 20;

-- 33. Todas las tiendas ordenadas por ciudad.
SELECT *
FROM Tiendas
ORDER BY ciudad;

-- 34. Empleados que sean vendedores.
SELECT *
FROM Empleados
WHERE LOWER(puesto) = 'vendedor';

-- 35. Cuántas prendas de color blanco.
SELECT COUNT(*) AS prendas_blancas
FROM Prendas
WHERE LOWER(color) = 'blanco';

-- 36. Clientes con nombres de más de 10 caracteres.
SELECT *
FROM Clientes
WHERE CHAR_LENGTH(nombre_cliente) > 10;

-- 37. Compras con monto entre 50 y 100.
SELECT *
FROM Compras
WHERE monto_total BETWEEN 50 AND 100;

-- 38. Las 3 compras más recientes.
SELECT *
FROM Compras
ORDER BY fecha_compra DESC
LIMIT 3;


-- 40. Agrupar prendas por color y contar cuántas.
SELECT color, COUNT(*) AS total
FROM Prendas
GROUP BY color;

-- 41. Añade dos tiendas nuevas en Madrid.
INSERT INTO Tiendas (nombre_tienda, direccion, ciudad, pais)
VALUES
('Zara Castellana', 'Paseo de la Castellana, 100', 'Madrid', 'España'),
('Zara Sol', 'Puerta del Sol, 5', 'Madrid', 'España');

-- 42. Cambio de Miguel Torres -> Micaela Torres
UPDATE Clientes
SET nombre_cliente = 'Micaela Torres',
    email_cliente = 'micaela.torres@email.com'
WHERE nombre_cliente = 'Miguel Torres';

# Consultas que se van a realizar al modelo de datos de la tienda online 

1. Se pretende que se puedan listar los productos disponibles por categoría, ordenados por precio. 
**Explicación de cada parte de la consulta**
- Seleccionamos de la tabla de producto el nombre y precio de cada uno de los articulos
- Tomamos el nombre de la tabla de categoria y a los datos seleccionados le ponemos de alias 'categoria'
- A la tabla de 'producto' le ponemos de alias 'p'
- Con 'WHERE' y mencionando el stock, es útil para que sea sobre los productos disponibles 
- Con 'ORDER BY' ordenamos el nombre de c y luego el precio del producto 
- Agregué DESC para que se organizarán las categorías esten en orden 
- ASC en el precio porque de esa manera lo ordena de menor a mayor dentro de la categoría a la que pertenece
**Consulta**
SELECT p.nombre, p.precio, c.nombre AS categoria 
FROM producto p 
INNER JOIN categoria c ON p.categoria_id_categoria = c.id_categoria
WHERE p.stock > 0
ORDER BY c.nombre DESC, p.precio ASC;

**Representación del resultado en el cmd**
+--------------------------------+----------+------------+
| nombre                         | precio   | categoria  |
+--------------------------------+----------+------------+
| Laptop ASUS                    |  3579.00 | Tecnologia |
| Camara digital Canon           |  3600.00 | Tecnologia |
| Reloj inteligente              |  4500.00 | Tecnologia |
| Audifonos Bluetooh             |  5500.00 | Tecnologia |
| Microondas                     |  5560.00 | Tecnologia |
| Nutribullet                    |  6500.00 | Tecnologia |
| Licuadora Ninja                |  7560.00 | Tecnologia |
| Refrigerador Samsung           | 15500.00 | Tecnologia |
| Samsumg A52                    | 16000.00 | Tecnologia |
| Laptop HP                      | 25500.00 | Tecnologia |
| Laptop MSI                     | 35500.00 | Tecnologia |
| Pantalla plana LG              | 40000.00 | Tecnologia |
| Vestido de seda                |   670.00 | Ropa       |
| Camisa Polo                    |  1500.00 | Ropa       |
| Jeans American Eagle           |  3500.00 | Ropa       |
| Cuaderno frances 100 hojas     |   120.00 | Papeleria  |
| Cuaderno profesional 100 hojas |   150.00 | Papeleria  |
| Libro de colorear              |   150.00 | Papeleria  |
| Lampara LED                    |   500.00 | Hogar      |
| Juego de sabanas rayadas       |   550.00 | Hogar      |
| Set de ollas                   |  1250.00 | Hogar      |
| Cortinas rayadas               |  1500.00 | Hogar      |
| Mesa de comedor                |  5500.00 | Hogar      |
| Silla ergonomica               |  6500.00 | Hogar      |
| Balon de futbol Nike           |   600.00 | Deportes   |
| Mochila deportiva Adidas       |  1000.00 | Deportes   |
| Tenis casuales Puma            |  1755.00 | Deportes   |
| Tenis deportivos Nike          |  2500.00 | Deportes   |
| Bicicleta de montaña           |  9000.00 | Deportes   |
| Laptop Lenovo                  | 24500.00 | Deportes   |
+--------------------------------+----------+------------+

2. Mostrar clientes con pedidos pendientes y total de compras. 
**Consulta**
SELECT c.nombre AS cliente,
COUNT(p.id_pedido) AS pedidos_pendientes,
SUM(dp.cantidad * dp.precio_unitario) AS total_compras
FROM cliente c
JOIN pedido p ON c.id_cliente = p.cliente_id_cliente
JOIN detalles_pedido dp ON p.id_pedido = dp.pedido_id_pedido
WHERE p.estado = 'pendiente'
GROUP BY c.id_cliente;

**Explicación de cada parte de la consulta**
- Seleccionamos nombre y le ponemos de alias 'cliente'
- Con COUNT realizamos un conteo general 
- SUM nos permite sumar los datos de la cantidad y el precio unitario de los productos
- Usamos dos JOINS para combinar dos tablas 
- WHERE para establecer la condición de que sea con pedidos pendientes
- GROUP BY agrupa las filas 

**Representación del resultado en el cmd**
+-----------------+--------------------+---------------+
| cliente         | pedidos_pendientes | total_compras |
+-----------------+--------------------+---------------+
| Lidia Andrade   |                  2 |      74600.00 |
| Luis Herrera    |                  3 |       8800.00 |
| Daniel Chávez   |                  1 |       5000.00 |
| Eduardo Salinas |                  2 |      42500.00 |
| Sofía Camacho   |                  1 |       4500.00 |
| Jorge Ruiz      |                  1 |       5500.00 |
+-----------------+--------------------+---------------+

3. Reporte de los 5 productos con mejor calificación.

SELECT p.nombre, AVG(r.calificacion) AS mejor_calificacion 
FROM producto p
LEFT JOIN resena r ON p.id_producto = r.id_producto
GROUP BY p.id_producto, p.nombre
ORDER BY mejor_calificacion DESC
LIMIT 5; 

**Explicación de cada parte de la consulta**
- Seleccionamos nombre de la tabla de producto 
- AVG nos permite poder sacar el promedio 
- FROM de la tabla de producto con alias 'p'
- LEFT JOIN para los registros de la tabla izquierda
- GROUP BY agrupa las filas con los mismos valores
- ORDER BY ordena los resultados de la calificación de manera DESC (mayor a menor)
-LIMIT 5; solo muestra 5 

**Representación del resultado en el cmd**
+--------------------+--------------------+
| nombre             | mejor_calificacion |
+--------------------+--------------------+
| Audifonos Bluetooh |             5.0000 |
| Silla ergonomica   |             5.0000 |
| Laptop MSI         |             5.0000 |
| Microondas         |             5.0000 |
| Mesa de comedor    |             5.0000 |
+--------------------+--------------------+

4. Consulta para ver si el cliente compró el producto 
**consulta**

SELECT * FROM pedido p INNER JOIN detalles_pedido dp ON p.id_pedido = dp.pedido_id_pedido WHERE p.cliente_id_cliente = 5 AND dp.producto_id_producto = 2;

**Representación del resultado en el cmd**
+-----------+---------------------+-----------+--------------------+------------+----------+-----------------+------------------+----------------------+
| id_pedido | fecha_pedido        | estado    | cliente_id_cliente | id_detalle | cantidad | precio_unitario | pedido_id_pedido | producto_id_producto |
+-----------+---------------------+-----------+--------------------+------------+----------+-----------------+------------------+----------------------+
|         2 | 2025-07-01 00:00:00 | entregado |                  5 |          2 |        1 |        16000.00 |                2 |                    2 |
+-----------+---------------------+-----------+--------------------+------------+----------+-----------------+------------------+----------------------+





**PROPUESTAS DE MEJORAS**
5. Consulta para filtrar solo estados de pedidos 
**Explicación de cada parte de la consulta**
De la tabla de pedido, utilizamos el id del pedido y su estado. Para el cliente, solo es necesario el nombre. 
Con INNER JOIN combinamos la tabla de pedido y la de cliente. 
Con WHERE filtramos los estados que necesitemos, en caso de querer ver los pedidos enviados, solo modificamos 'pendiente' por 'enviado'.

**Consulta**
SELECT p.id_pedido, p.estado, c.nombre AS nomb_cliente
FROM pedido p
INNER JOIN cliente c ON p.cliente_id_cliente = c.id_cliente
WHERE p.estado = 'pendiente';

**Representación del resultado en el cmd**
+-----------+-----------+------------------+
| id_pedido | estado    | nomb_cliente     |
+-----------+-----------+------------------+
|         1 | pendiente | Lidia Andrade    |
|         4 | pendiente | Luis Herrera     |
|         6 | pendiente | Daniel Chávez    |
|         8 | pendiente | Eduardo Salinas  |
|        11 | pendiente | Sofía Camacho    |
|        13 | pendiente | Jorge Ruiz       |
|        15 | pendiente | Luis Herrera     |
|        19 | pendiente | Eduardo Salinas  |
|        21 | pendiente | Lidia Andrade    |
|        22 | pendiente | Juan Perez       |
|        23 | pendiente | Carlos Rodriguez |
+-----------+-----------+------------------+

6. Consulta para saber la fecha y el id del producto correspondiente.
**Explicación de la consulta**
Tomamos la información de la fecha y el id_pedido, de la tabla de pedido. Esos datos que fueron solicitados, son los que se mostrarán en la consola. 

**Consulta**
SELECT p.fecha_pedido, p.id_pedido AS núm_pedido FROM pedido p;

**Representación del resultado en el cmd**
+---------------------+------------+
| fecha_pedido        | núm_pedido |
+---------------------+------------+
| 2025-07-01 00:00:00 |          1 |
| 2025-07-01 00:00:00 |          2 |
| 2025-07-01 00:00:00 |          3 |
| 2025-07-02 00:00:00 |          4 |
| 2025-07-02 00:00:00 |          5 |
| 2025-07-02 00:00:00 |          6 |
| 2025-07-03 00:00:00 |          7 |
| 2025-07-03 00:00:00 |          8 |
| 2025-07-03 00:00:00 |          9 |
| 2025-07-04 00:00:00 |         10 |
| 2025-07-04 00:00:00 |         11 |
| 2025-07-05 00:00:00 |         12 |
| 2025-07-05 00:00:00 |         13 |
| 2025-07-05 00:00:00 |         14 |
| 2025-07-06 00:00:00 |         15 |
| 2025-07-06 00:00:00 |         16 |
| 2025-07-06 00:00:00 |         17 |
| 2025-07-07 00:00:00 |         18 |
| 2025-07-07 00:00:00 |         19 |
| 2025-07-07 00:00:00 |         20 |
| 2025-07-28 21:17:09 |         21 |
| 2025-07-29 12:17:29 |         22 |
| 2025-07-29 20:00:39 |         23 |
+---------------------+------------+
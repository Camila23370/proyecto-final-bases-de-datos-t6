USE tienda_online;
/*
	EXPLICACIÓN GENERAL 
- DELIMITER $$: los signos cambian el delimitador compun que es ';'
- CREATE PROCEDURE: es para la creación de un nuevo procedimiento almacenado, le agregamos el nombre que deseemos 
- IN: definimos los parámetros de entrada 
- BEGIN y END: comienza el proceso con BEGIN y termina con END 
- DECLARE: declaramos las variables donde se guardará la cantidad de lo que se busca
- SELECT COUNT(*) INTO: cuenta lo total de donde le indiquemos 
- FROM: indica la tabla 
- WHERE: es la condición que estamos estableciendo 
- IF: if es una condición 
- ELSE: es para cuando no se cumple alguna condición
- END IF: fin de la condición 
- END $$: fin del procedimiento
*/

DELIMITER $$

CREATE PROCEDURE pedido_nuevo(
    IN p_cliente_id INT,
    IN p_producto_id INT,
    IN p_cantidad INT
)
BEGIN
    DECLARE pedidos_pendientes INT;
    DECLARE stock_actual INT;

    SELECT COUNT(*) INTO pedidos_pendientes
    FROM pedido
    WHERE cliente_id_cliente = p_cliente_id AND estado = 'pendiente';

    SELECT stock INTO stock_actual
    FROM producto
    WHERE id_producto = p_producto_id;

    IF pedidos_pendientes < 5 AND stock_actual >= p_cantidad THEN
        INSERT INTO pedido(fecha_pedido, estado, cliente_id_cliente)
        VALUES (NOW(), 'pendiente', p_cliente_id);

        INSERT INTO detalles_pedido(cantidad, precio_unitario, pedido_id_pedido, producto_id_producto)
        VALUES (
            p_cantidad,
            (SELECT precio FROM producto WHERE id_producto = p_producto_id),
            LAST_INSERT_ID(),
            p_producto_id
        );
    ELSE
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Pedido no permitido';
    END IF;
END $$

CREATE PROCEDURE nueva_resena(
    IN p_cliente_id INT,
    IN p_producto_id INT,
    IN p_calificacion INT,
    IN p_comentario VARCHAR(100)
)
BEGIN
    DECLARE comprado INT;

    SELECT COUNT(*) INTO comprado
    FROM detalles_pedido dp
    JOIN pedido p ON dp.pedido_id_pedido = p.id_pedido
    WHERE p.cliente_id_cliente = p_cliente_id AND dp.producto_id_producto = p_producto_id;

    IF comprado > 0 THEN
        INSERT INTO resena(id_producto, cliente_id_cliente, calificacion, comentario, fecha)
        VALUES (p_producto_id, p_cliente_id, p_calificacion, p_comentario, NOW());
    ELSE
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Cliente no compró este producto';
    END IF;
END $$

CREATE PROCEDURE stock_actualizado(
    IN p_producto_id INT,
    IN p_cantidad INT
)
BEGIN
    UPDATE producto
    SET stock = stock - p_cantidad
    WHERE id_producto = p_producto_id AND stock >= p_cantidad;
END $$

CREATE PROCEDURE estado_nuevo(
    IN p_pedido_id INT,
    IN p_estado VARCHAR(45)
)
BEGIN
    UPDATE pedido
    SET estado = p_estado
    WHERE id_pedido = p_pedido_id;
END $$

CREATE PROCEDURE resena_eliminada(
    IN p_producto_id INT
)
BEGIN
    DELETE FROM resena
    WHERE id_producto = p_producto_id;
END $$

CREATE PROCEDURE producto_agregado(
    IN p_nombre VARCHAR(45),
    IN p_descripcion VARCHAR(100),
    IN p_precio DECIMAL(10,2),
    IN p_stock INT,
    IN p_categoria_id INT
)
BEGIN
    DECLARE existe INT;

    SELECT COUNT(*) INTO existe
    FROM producto
    WHERE nombre = p_nombre AND categoria_id_categoria = p_categoria_id;

    IF existe = 0 THEN
        INSERT INTO producto(nombre, descripcion, precio, stock, categoria_id_categoria)
        VALUES (p_nombre, p_descripcion, p_precio, p_stock, p_categoria_id);
    ELSE
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Producto ya existe';
    END IF;
END $$

CREATE PROCEDURE actualizar_cliente(
    IN p_cliente_id INT,
    IN p_telefono VARCHAR(15),
    IN p_direccion VARCHAR(100)
)
BEGIN
    UPDATE cliente
    SET telefono = p_telefono, direccion = p_direccion
    WHERE id_cliente = p_cliente_id;
END $$

CREATE PROCEDURE stock_bajo()
BEGIN
    SELECT id_producto, nombre, stock
    FROM producto
    WHERE stock < 5;
END $$

DELIMITER ;

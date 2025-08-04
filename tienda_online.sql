DROP DATABASE IF EXISTS tienda_online; -- borra la base de datos en caso de que ya exista
CREATE DATABASE tienda_online; -- creación de la base de datos
USE tienda_online; -- indicar que se usará esta base de datos

-- tabla de las categorías 
CREATE TABLE categoria(
id_categoria INT PRIMARY KEY AUTO_INCREMENT, 
nombre VARCHAR(45) NOT NULL, 
descripcion VARCHAR(100)
);

-- tabla de información del cliente
CREATE TABLE cliente(
id_cliente INT PRIMARY KEY AUTO_INCREMENT, 
nombre VARCHAR(50) NOT NULL, 
correo VARCHAR(50) NOT NULL UNIQUE, -- unique es por la unicidadd de correos
telefono VARCHAR(15) NOT NULL, 
direccion VARCHAR(100) NOT NULL
);

/*
		LLAVES FORÁNEAS -> FK (FOREIGN KEY)
Las llaves foráneas son aquellas que llaman o hacen referencias a llaves 
primarias (PRIMARY KEY) de otras tablas. Establecen relaciones entre las tablas
Example: 
		FOREIGN KEY (categoria_id_categoria) REFERENCES categoria(id_categoria)
Explicación:
- FOREIGN KEY (categoria_id_categoria) = hace referencia al campo de categoria_id_categoria de la misma tabla,
										actua como la llave foránea.
- REFERENCES categoria(id_categoria) = hace referencia a otra tabla llamada 'categoria' y al campo 'id_categoria' de la tabla 'categoria'
ON DELETE CASCADE = si algo se borra en la tabla padre, también se hará en las tablas hijos, es decir, con las tablas relacionadas.
ON UPDATE CASCADE = si se modifica uhn dato en la tabla padre, pasará lo mismo con las tablas hijos 

*/
-- tabla de infromación de productos
CREATE TABLE producto(
id_producto INT  PRIMARY KEY AUTO_INCREMENT, 
nombre VARCHAR(45) NOT NULL,
descripcion VARCHAR(100), 
precio DECIMAL(10,2) NOT NULL,
stock INT NOT NULL,
categoria_id_categoria INT NOT NULL, 
FOREIGN KEY (categoria_id_categoria) REFERENCES categoria(id_categoria)
ON DELETE CASCADE
ON UPDATE CASCADE
);

-- tabla del pedido
CREATE TABLE pedido(
id_pedido INT PRIMARY KEY AUTO_INCREMENT,
fecha_pedido DATETIME NOT NULL, 
estado VARCHAR(45),
cliente_id_cliente INT NOT NULL,
FOREIGN KEY (cliente_id_cliente) REFERENCES cliente(id_cliente)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

-- tabla sobre los detalles del pedido
CREATE TABLE detalles_pedido(
id_detalle INT PRIMARY KEY AUTO_INCREMENT, 
cantidad INT NOT NULL, 
precio_unitario DECIMAL(10,2) NOT NULL,
pedido_id_pedido INT NOT NULL,
producto_id_producto INT NOT NULL,
FOREIGN KEY (pedido_id_pedido) REFERENCES pedido(id_pedido)
	ON DELETE CASCADE
	ON UPDATE CASCADE,
    FOREIGN KEY (producto_id_producto) REFERENCES producto(id_producto)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

-- tabla de las reseñas 
CREATE TABLE resena(
id_resena INT PRIMARY KEY AUTO_INCREMENT, 
id_producto INT NOT NULL, 
cliente_id_cliente INT NOT NULL,
calificacion INT NOT NULL CHECK (calificacion BETWEEN 1 AND 5),
comentario VARCHAR(100),
fecha DATETIME,
FOREIGN KEY (id_producto) REFERENCES producto(id_producto)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
FOREIGN KEY (cliente_id_cliente) REFERENCES cliente(id_cliente)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);
-- CREACIÓN DE LOS ÍNDICES 
-- la finalidad de los índices son mejorar el rendimiento de las consultas
CREATE INDEX idx_producto ON producto(nombre); -- buscamos un producto por su nombr4e
CREATE INDEX idx_categoria ON producto(categoria_id_categoria); -- buscamos un producto por categoria
CREATE INDEX idx_pedidos ON pedido(cliente_id_cliente); -- buscamos cuantos pedidos tiene un cliente
CREATE INDEX idx_fecha ON pedido(fecha_pedido); -- filtrar fechas de los pedidos 
CREATE INDEX idx_estado ON pedido(estado);  -- filtrar estados de los pedidos

-- CREACIÓN DE LOS TRIGGERS 
/* 
		Trigger para stock no negativo
El DEMILITER hace que este proceso termine hasta que vea $$. El BEFORE ON indica que se realizará antes 
de insertar el producto y se revisa si la cantidad que se va a ingresar es menor a cero. 
Con SIGNAL es un error que nosotros controlamos, el número '45000' es un error  definido por nosotros mismos
NEW = se usa para el nuevo valor que se va a ingresar 
SET MESSAGE_TEXT = mostrará el mensaje que se encuentra entre comillas 
*/
DELIMITER $$

CREATE TRIGGER stock_no_negativo 
BEFORE INSERT ON producto 
FOR EACH ROW 
BEGIN
    IF NEW.stock < 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Stock no puede ser negativo';
    END IF;
END $$

DELIMITER $$
/*
		Trigger para la unicidad de correos
Este trigger se ejecuta antes de ingresar un cliente. 
FOR EACH ROW = es para cada fila 
NEW.correo = es para un correo que se intenta ingresar
(SELECT COUNT(*) FROM cliente WHERE correo = NEW.correo) = cuenta el total de los registros que tiene el correo 
															que se intenta ingresar
Con el error '4500' es uno que estamos estableciendo nosotros mismos
Con SET MESSAGE_TEXT es el mensaje que se va a mostrar

*/
CREATE TRIGGER unicidad_correo
BEFORE INSERT ON cliente 
FOR EACH ROW 
BEGIN
    IF (SELECT COUNT(*) FROM cliente WHERE correo = NEW.correo) > 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Correo ya existente';
    END IF;
END $$

DELIMITER $$

/*
		Trigger para que sean máximo 5 pedidos
El cliente no pude tener más de 5 pedidos pendientes, por lo que este trigger es funcional para no pasar el limite. 
Se realiza antes de realizar un pedido en cada fila. 
La sección de IF lo que realiza es buscar todos los pedidos que tiene un mismo cliente y analiza cuántos hay, si sobrepasa de 5, no realiza la acción.
Por decisión propia establecemos un error controlado, que esta definido por "450000" y mostrará un mensaje al cliente, diciendo "5 pedidos en espera, no es posible agregar uno más"

*/

CREATE TRIGGER pedidos_limite
BEFORE INSERT ON pedido
FOR EACH ROW
BEGIN
    IF (
        SELECT COUNT(*) 
        FROM pedido 
        WHERE cliente_id = NEW.cliente_id AND estado = 'pendiente'
    ) 
    >= 5 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = '5 pedidos en espera, no es posible agregar uno más';
    END IF;
END $$

DELIMITER ;
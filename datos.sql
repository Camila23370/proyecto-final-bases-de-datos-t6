-- Insertar datos en categorias (5)
INSERT INTO categoria (id_categoria, nombre, descripcion) VALUES
(1, 'Tecnologia', 'Productos electronicos y electrodomesticos'),
(2, 'Ropa', 'Prendas de vestir'),
(3, 'Hogar', 'Muebles para el hogar'),
(4, 'Deportes', 'Articulos y ropa deportiva'),
(5, 'Papeleria', 'Cuadernos escolares');

-- Insertar datos en productos (30)
INSERT INTO producto (id_producto, nombre, descripcion, precio, stock, categoria_id_categoria) VALUES 
(1, 'Laptop MSI', 'Dispositivo de alto rendimiento', 35500.00, 25, '1'),
(2, 'Samsumg A52', 'Dispositivo movil compacto', 16000.00, 40, '1'),
(3, 'Audifonos Bluetooh', 'Dispositivo para reproduccion de musica', 5500.00, 15, '1'),
(4, 'Camisa Polo', 'Tela de algodon', 1500.00, 100, '2'),
(5, 'Jeans American Eagle', 'Tela de mezclilla azul claro', 3500.00, 95, '2'),
(6, 'Tenis deportivos Nike', 'Calzado para runnig', 2500.00, 70, '4'),
(7, 'Tenis casuales Puma', 'Calzado de material gamuza', 1755.00, 55, '4'),
(8, 'Laptop Lenovo', 'Dispositivo de larga duracion', 24500.00, 45, '4'),
(9, 'Laptop HP', 'Laptop compacta y de larga duracion', 25500.00, 20, '1'),
(10, 'Silla ergonomica', 'Proporciona comodidad para largas jornadas de trabajo', 6500.00, 25, '3'),
(11, 'Reloj inteligente', 'Pulsera inteligente para la vida cotidiana', 4500.00, 40, '1'),
(12, 'Lampara LED', 'Articulo para decoracon en el hogar', 500.00, 75, '3'),
(13, 'Mesa de comedor', 'Mueble para el hogar con 6 plazas', 5500.00, 15, '3'),
(14, 'Mochila deportiva Adidas', 'Mochila comoda para uso diario', 1000.00, 24, '4'),
(15, 'Microondas', 'Requiere poco consumo de energia', 5560.00, 12,'1'),
(16, 'Licuadora Ninja', 'Brinda larga duracion y resistencia', 7560.00, 10, '1'),
(17, 'Laptop ASUS', 'Computador de rendimiento militar', 3579.00, 20, '1'),
(18, 'Vestido de seda', 'Material delicado', 670.00, 50, '2'),
(19, 'Bicicleta de montaña', 'Resistente a cualquier tipo de suelo', 9000.00, 14, '4'),
(20, 'Balon de futbol Nike', 'Articulo deportivo', 600.00, 13, '4'),
(21, 'Camara digital Canon', 'Alta resolucion en fotografias', 3600.00, 14, '1'),
(22, 'Cortinas rayadas', 'Tela suave', 1500.00, 24, '3'),
(23, 'Cuaderno profesional 100 hojas', 'Hojas rayadas', 150.00, 35, '5'),
(24, 'Cuaderno frances 100 hojas', 'Cuaderno de cuadro grande', 120.00, 40, '5'),
(25, 'Libro de colorear', 'Cuaderno de dibujos animados para colorear', 150.00, 40, '5'),
(26, 'Juego de sabanas rayadas', 'Sabanas para cama king size', 550.00, 12,'3'),
(27, 'Nutribullet', 'Color azul marino', 6500.00, 18, '1'),
(28, 'Set de ollas', 'Ollas antiadherentes', 1250.00, 19,'3'),
(29, 'Refrigerador Samsung', 'Brinda amplitud y buena refrigeracion', 15500.00, 8, '1'),
(30, 'Pantalla plana LG', 'Pantalla de 60 pulgadas', 40000.00, 10, '1');

-- Insertar datos en clientes (15)
INSERT INTO cliente(id_cliente, nombre, correo, telefono, direccion) VALUES
(1, 'Juan Perez', 'juanperez@gmail.com', '5512345678', 'calle 1, CDMX'),
(2, 'Carlos Rodriguez', 'carlosrdz@gmail.com', '5556251478', 'calle 2, CDMX'),
(3, 'Camila Cruz', 'camilacr@gmail.com', '5614637540', 'calle 3, CDMX'),
(4, 'Lidia Andrade', 'lidiaandrade@gmail.com', '55 8364 9271', 'calle 4, CDMX'),
(5, 'Jorge Ruiz', 'jruiz@gmail.com', '55 8364 9272', 'calle 5, CDMX'),
(6, 'Marcela Torres', 'mtorres@gmail.com', '55 8364 9273', 'calle 6, CDMX'),
(7, 'Luis Herrera', 'lherrera@gmail.com', '55 8364 9274', 'calle 7, CDMX'),
(8, 'Fernanda Soto', 'fsoto@gmail.com', '55 8364 9275', 'calle 8, CDMX'),
(9, 'Daniel Chávez', 'dchavez@gmail.com', '55 8364 9276', 'calle 9, CDMX'),
(10, 'Paola Vázquez', 'pvazquez@gmail.com', '55 8364 9277', 'calle 10, CDMX'),
(11, 'Eduardo Salinas', 'esalinas@gmail.com', '55 8364 9278', 'calle 11, CDMX'),
(12, 'Rebeca Molina', 'rmolina@gmail.com', '55 8364 9279', 'calle 12, CDMX'),
(13, 'Alejandro Medina', 'amedina@gmail.com', '55 8364 9280', 'calle 13, CDMX'),
(14, 'Sofía Camacho', 'scamacho@gmail.com', '55 8364 9281', 'calle 14, CDMX'),
(15, 'Carlos Nieto', 'cnieto@gmail.com', '55 8364 9282', 'calle 15, CDMX');

-- Insertar datos en pedidos (20)
INSERT INTO pedido(id_pedido, fecha_pedido, estado, cliente_id_cliente) VALUES 
(1, '2025-07-01', 'pendiente', 4),
(2, '2025-07-01', 'entregado', 5),
(3, '2025-07-01', 'cancelado', 6),
(4, '2025-07-02', 'pendiente', 7),
(5, '2025-07-02', 'entregado', 8),
(6, '2025-07-02', 'pendiente', 9),
(7, '2025-07-03', 'entregado', 10),
(8, '2025-07-03', 'pendiente', 11),
(9, '2025-07-03', 'cancelado', 12),
(10, '2025-07-04', 'entregado', 13),
(11, '2025-07-04', 'pendiente', 14),
(12, '2025-07-05', 'entregado', 15),
(13, '2025-07-05', 'pendiente', 5),
(14, '2025-07-05', 'cancelado', 6),
(15, '2025-07-06', 'pendiente', 7),
(16, '2025-07-06', 'entregado', 8),
(17, '2025-07-06', 'cancelado', 9),
(18, '2025-07-07', 'entregado', 10),
(19, '2025-07-07', 'pendiente', 11),
(20, '2025-07-07', 'entregado', 12);
-- Insertar detalles de pedido (25) 
/*
Precio y puntos decimales 
En el diagrama entidad relacion se establece 'DECIMAL(10,2)', lo que quiere decir que 
10 -> número total de digitos antes y después del punto decimal
2 -> los digitos que puede haber después del punto 
*/
INSERT INTO detalles_pedido (id_detalle, cantidad, precio_unitario, pedido_id_pedido, producto_id_producto) VALUES
(1, 2, 35500.00, 1, 1),
(2, 1, 16000.00, 2, 2),
(3, 3, 5500.00, 3, 3),
(4, 2, 1500.00, 4, 4),
(5, 1, 3500.00, 5, 5),
(6, 2, 2500.00, 6, 6),
(7, 4, 1755.00, 7, 7),
(8, 1, 24500.00, 8, 8),
(9, 2, 25500.00, 9, 9),
(10, 3, 6500.00, 10, 10),
(11, 1, 4500.00, 11, 11),
(12, 2, 500.00, 12, 12),
(13, 1, 5500.00, 13, 13),
(14, 2, 1000.00, 14, 14),
(15, 1, 5560.00, 15, 15),
(16, 2, 7560.00, 16, 16),
(17, 1, 3579.00, 17, 17),
(18, 3, 670.00, 18, 18),
(19, 2, 9000.00, 19, 19),
(20, 1, 600.00, 20, 20),
(21, 1, 3600.00, 1, 21),
(22, 2, 1500.00, 2, 22),
(23, 3, 150.00, 3, 23),
(24, 2, 120.00, 4, 24),
(25, 1, 150.00, 5, 25);

-- Insertar reseñas (10) 
INSERT INTO resena (id_resena, id_producto, calificacion, comentario, fecha, cliente_id_cliente) VALUES
(1, 3, 5, 'Sonido excelente, buena duracion de bateria.', '2025-07-01', 5),
(2, 8, 4, 'Rendimiento alto, pero algo pesada.', '2025-07-02', 7),
(3, 15, 5, 'Eficiente y silencioso. Ideal para cocina.', '2025-07-03', 9),
(4, 4, 3, 'Tela agradable, pero talla reducida.', '2025-07-04', 11),
(5, 1, 5, 'Potente y rapida, ideal para gaming.', '2025-07-05', 13),
(6, 20, 4, 'Buen agarre, calidad deportiva.', '2025-07-06', 15),
(7, 24, 2, 'El papel se rompe fácilmente.', '2025-07-07', 6),
(8, 13, 5, 'Elegante y resistente.', '2025-07-07', 8),
(9, 30, 4, 'Imagen brillante, buen tamano.', '2025-07-07', 10),
(10, 10, 5, 'Comoda y util para largas sesiones de trabajo.', '2025-07-07', 12);

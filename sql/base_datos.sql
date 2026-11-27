-- Proyecto Integrador 2026
-- Taller de Base de Datos
-- Sistema de control de inventario
-- MariaDB 11.8.6

USE db_inventario;

-- =====================================
-- 1. TABLA CATEGORIAS
-- =====================================

CREATE TABLE IF NOT EXISTS categorias (
    id_categoria INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL UNIQUE,
    descripcion VARCHAR(255)
) ENGINE=InnoDB;

-- =====================================
-- 2. TABLA PRODUCTOS
-- =====================================

CREATE TABLE IF NOT EXISTS productos (
    id_producto INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(150) NOT NULL,
    descripcion VARCHAR(255),
    precio DECIMAL(10,2) NOT NULL CHECK (precio >= 0),
    stock INT NOT NULL DEFAULT 0 CHECK (stock >= 0),
    id_categoria INT NOT NULL,
    fecha_registro TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (id_categoria)
        REFERENCES categorias(id_categoria)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
) ENGINE=InnoDB;

-- =====================================
-- 3. DATOS DE PRUEBA
-- =====================================

INSERT INTO categorias (nombre, descripcion)
VALUES
('Computadoras', 'Equipos de computo'),
('Accesorios', 'Accesorios para computadoras'),
('Almacenamiento', 'Dispositivos de almacenamiento');

INSERT INTO productos
(nombre, descripcion, precio, stock, id_categoria)
VALUES
('Laptop Lenovo', 'Laptop para oficina', 12500.00, 5, 1),
('Mouse Logitech', 'Mouse inalambrico', 350.00, 20, 2),
('Teclado USB', 'Teclado para computadora', 450.00, 15, 2),
('SSD 500GB', 'Unidad de estado solido', 850.00, 10, 3),
('Memoria USB 64GB', 'Memoria portatil', 180.00, 30, 3);

-- =====================================
-- 4. PROCEDIMIENTO ALMACENADO
-- =====================================

DELIMITER //

CREATE PROCEDURE sp_listar_productos()
BEGIN
    SELECT
        p.id_producto,
        p.nombre,
        p.descripcion,
        p.precio,
        p.stock,
        c.nombre AS categoria
    FROM productos p
    INNER JOIN categorias c
        ON p.id_categoria = c.id_categoria;
END //

DELIMITER ;

-- =====================================
-- 5. FUNCION ALMACENADA
-- =====================================

DELIMITER //

CREATE FUNCTION fn_valor_producto(
    p_precio DECIMAL(10,2),
    p_stock INT
)
RETURNS DECIMAL(20,2)
DETERMINISTIC
NO SQL
BEGIN
    RETURN p_precio * p_stock;
END //

DELIMITER ;

-- =====================================
-- 6. TRIGGER
-- =====================================

DELIMITER //

CREATE TRIGGER trg_validar_producto
BEFORE INSERT ON productos
FOR EACH ROW
BEGIN
    IF NEW.stock < 0 OR NEW.precio < 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Precio o stock invalido';
    END IF;
END //

DELIMITER ;

-- =====================================
-- 7. TRANSACCION CON COMMIT
-- =====================================

START TRANSACTION;

UPDATE productos
SET stock = stock + 5
WHERE id_producto = 1;

COMMIT;

-- =====================================
-- 8. TRANSACCION CON ROLLBACK
-- =====================================

START TRANSACTION;

UPDATE productos
SET stock = stock + 100
WHERE id_producto = 2;

ROLLBACK;

-- =====================================
-- 9. CONSULTAS DE VERIFICACION
-- =====================================

SELECT * FROM categorias;

SELECT * FROM productos;

-- Consulta con JOIN

SELECT
    p.nombre AS producto,
    c.nombre AS categoria,
    p.precio,
    p.stock
FROM productos p
INNER JOIN categorias c
    ON p.id_categoria = c.id_categoria;

-- Probar procedimiento almacenado

CALL sp_listar_productos();

-- Probar funcion almacenada

SELECT
    nombre,
    precio,
    stock,
    fn_valor_producto(precio, stock) AS valor_total
FROM productos;
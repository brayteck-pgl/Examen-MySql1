create database libreria_de_sofia ;

USE libreria_de_sofia;

-- TABLA: EDITORIALES

CREATE TABLE editoriales (
    id_editorial INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(150) NOT NULL UNIQUE
);

--  TABLA: CATEGORIAS

CREATE TABLE categorias (
    id_categoria INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL UNIQUE,
    descripcion VARCHAR(255)
);

-- TABLA: AUTORES

CREATE TABLE autores (
    id_autor INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(150) NOT NULL,
    fecha_nacimiento DATE,
    nacionalidad VARCHAR(80)
);

-- TABLA: CLIENTES

CREATE TABLE clientes (
    id_cliente INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(150) NOT NULL,
    correo VARCHAR(150) NOT NULL UNIQUE,
    telefono VARCHAR(20) NOT NULL,
    direccion VARCHAR(255) NOT NULL
);

-- TABLA: ESTADOS_PEDIDO

CREATE TABLE estados_pedido (
    id_estado INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL UNIQUE
);

-- TABLA: METODOS_PAGO

CREATE TABLE metodos_pago (
    id_metodo_pago INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(80) NOT NULL UNIQUE
);

-- TABLA: LIBROS

CREATE TABLE libros (
    id_libro INT AUTO_INCREMENT PRIMARY KEY,
    titulo VARCHAR(200) NOT NULL,
    isbn VARCHAR(20) NOT NULL UNIQUE,
    fecha_publicacion DATE NOT NULL,
    precio DECIMAL(10,2) NOT NULL,
    stock INT NOT NULL,

    id_editorial INT NOT NULL,
    id_categoria INT NOT NULL,

    CONSTRAINT chk_libros_precio
        CHECK (precio > 0),

    CONSTRAINT chk_libros_stock
        CHECK (stock >= 0),

    CONSTRAINT fk_libros_editoriales
        FOREIGN KEY (id_editorial)
        REFERENCES editoriales(id_editorial),

    CONSTRAINT fk_libros_categorias
        FOREIGN KEY (id_categoria)
        REFERENCES categorias(id_categoria)
);

-- TABLA: LIBROS_AUTORES

CREATE TABLE libros_autores (
    id_libro INT NOT NULL,
    id_autor INT NOT NULL,

    PRIMARY KEY (id_libro, id_autor),

    CONSTRAINT fk_libros_autores_libros
        FOREIGN KEY (id_libro)
        REFERENCES libros(id_libro),

    CONSTRAINT fk_libros_autores_autores
        FOREIGN KEY (id_autor)
        REFERENCES autores(id_autor)
);

-- TABLA: PEDIDOS

CREATE TABLE pedidos (
    id_pedido INT AUTO_INCREMENT PRIMARY KEY,
    id_cliente INT NOT NULL,
    id_estado INT NOT NULL,
    fecha_compra DATETIME NOT NULL,

    CONSTRAINT fk_pedidos_clientes
        FOREIGN KEY (id_cliente)
        REFERENCES clientes(id_cliente),

    CONSTRAINT fk_pedidos_estados
        FOREIGN KEY (id_estado)
        REFERENCES estados_pedido(id_estado)
);

-- TABLA: DETALLE_PEDIDO

CREATE TABLE detalle_pedido (
    id_pedido INT NOT NULL,
    id_libro INT NOT NULL,
    cantidad INT NOT NULL,
    precio_unitario DECIMAL(10,2) NOT NULL,

    PRIMARY KEY (id_pedido, id_libro),

    CONSTRAINT chk_detalle_cantidad
        CHECK (cantidad > 0),

    CONSTRAINT chk_detalle_precio
        CHECK (precio_unitario > 0),

    CONSTRAINT fk_detalle_pedidos
        FOREIGN KEY (id_pedido)
        REFERENCES pedidos(id_pedido),

    CONSTRAINT fk_detalle_libros
        FOREIGN KEY (id_libro)
        REFERENCES libros(id_libro)
);

-- TABLA: TRANSACCIONES

CREATE TABLE transacciones (
    id_transaccion INT AUTO_INCREMENT PRIMARY KEY,
    id_pedido INT NOT NULL UNIQUE,
    id_metodo_pago INT NOT NULL,
    monto_total DECIMAL(10,2) NOT NULL,
    fecha_transaccion DATETIME NOT NULL,

    CONSTRAINT chk_transacciones_monto
        CHECK (monto_total > 0),

    CONSTRAINT fk_transacciones_pedidos
        FOREIGN KEY (id_pedido)
        REFERENCES pedidos(id_pedido),

    CONSTRAINT fk_transacciones_metodos
        FOREIGN KEY (id_metodo_pago)
        REFERENCES metodos_pago(id_metodo_pago)
);


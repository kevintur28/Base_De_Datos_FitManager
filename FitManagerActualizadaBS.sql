DROP DATABASE IF exists fitmanager_dylan;
CREATE DATABASE FitManager_Dylan;
USE FitManager_Dylan;

CREATE TABLE Sedes(
    id_Sedes INT AUTO_INCREMENT PRIMARY KEY,
    Nombre VARCHAR(45) NOT NULL,
    Direccion VARCHAR(45) NOT NULL
);


CREATE TABLE Proveedores(
    id_Proveedores INT AUTO_INCREMENT PRIMARY KEY,
    Nombre VARCHAR(45) NOT NULL,
    tipo_producto VARCHAR(45) NOT NULL
    );

    CREATE TABLE productos (
    id_productos INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(100) NOT NULL,
    precio DECIMAL(10,2) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE Membresias (
    id_Membresias INT AUTO_INCREMENT PRIMARY KEY,
    tipo VARCHAR(50) NOT NULL,
    precio DOUBLE NOT NULL,
    duracion_meses INT NOT NULL
);

        CREATE TABLE MetodoPago(
    id_metodopago INT AUTO_INCREMENT PRIMARY KEY,
    descripcion VARCHAR(45) NOT NULL
    );
    INSERT INTO metodopago (descripcion)
VALUES ('Efectivo'), ('Tarjeta'), ('Transferencia');

                CREATE TABLE tipo_documento (
    id_TipoDocumento INT PRIMARY KEY AUTO_INCREMENT,
    descripcion VARCHAR(50) NOT NULL
);
INSERT INTO tipo_documento (descripcion)
VALUES ('Cédula de Ciudadanía'), ('Tarjeta de Identidad');

    
CREATE TABLE roles (
    id_Roles INT PRIMARY KEY AUTO_INCREMENT,
    descripcion VARCHAR(50) NOT NULL
);

INSERT INTO roles (descripcion)
VALUES ('Administrador'), ('Cliente');

CREATE TABLE usuarios (
    id_Usuarios INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(50) NOT NULL,
    apellido VARCHAR(50) NOT NULL,
    documento VARCHAR(20) NOT NULL,
    email VARCHAR(100),
    id_TipoDocumento INT,
    id_Roles INT,
    FOREIGN KEY (id_TipoDocumento) REFERENCES tipo_documento(id_TipoDocumento),
    FOREIGN KEY (id_Roles) REFERENCES roles(id_Roles)
);
INSERT INTO usuarios (nombre, apellido, documento, email, id_TipoDocumento, id_Roles)
VALUES ('Kevin', 'Andres', '123456789', 'kevin@example.com', 1, 2);


  CREATE TABLE evaluacionesfisicas (
    id_EvaluacionesFisicas INT PRIMARY KEY AUTO_INCREMENT,
    fecha DATE NOT NULL,
    peso VARCHAR(10),
    edad VARCHAR(10),
    condicion VARCHAR(50),
    pruebas VARCHAR(100),
    id_Usuarios INT,
    FOREIGN KEY (id_Usuarios) REFERENCES usuarios(id_Usuarios)
);

CREATE TABLE Fact_Cabecera (
    id_Fact_Cabecera INT NOT NULL AUTO_INCREMENT,
    fecha_fact DATE NOT NULL,
    n_factura VARCHAR(45) NOT NULL,
    valorTotal VARCHAR(45) NOT NULL,
    id_MetodoPago INT NOT NULL,
    id_Usuarios INT NOT NULL,
    PRIMARY KEY (id_Fact_Cabecera),
    CONSTRAINT fk_usuarios_Fact_Cabecera FOREIGN KEY (id_Usuarios)
        REFERENCES usuarios(id_Usuarios),
    CONSTRAINT fk_metodoPago_Fact_Cabecera FOREIGN KEY (id_MetodoPago)
        REFERENCES metodopago(id_MetodoPago)
);



 CREATE TABLE Fact_Detallada (
    id_Fact_Detallada INT NOT NULL AUTO_INCREMENT,
    cantidad VARCHAR(45) NOT NULL,
    id_productos INT NOT NULL,
    id_Fact_Cabecera INT NOT NULL,
    id_Membresias INT NOT NULL,
    PRIMARY KEY (id_Fact_Detallada),
    CONSTRAINT fk_productos_Fact_Detallada FOREIGN KEY (id_productos)
        REFERENCES productos(id_productos),
    CONSTRAINT fk_FactCabecera_FactDetallada FOREIGN KEY (id_Fact_Cabecera)
        REFERENCES Fact_Cabecera(id_Fact_Cabecera),
    CONSTRAINT fk_Membresias_FactDetallada FOREIGN KEY (id_Membresias)
        REFERENCES Membresias(id_Membresias)
);

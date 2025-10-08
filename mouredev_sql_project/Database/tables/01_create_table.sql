
-- Ejemplos de creación de tablas en SQL (CREATE TABLE)
-- Progresivamente se agregan restricciones para mejorar la integridad de los datos

-- Tabla básica sin restricciones
CREATE TABLE test.persons (
    id int,
    name varchar(100),
    age int,
    email varchar(50),
    created date
);

-- Tabla con restricciones NOT NULL en columnas obligatorias
CREATE TABLE test.persons2 (
    id int NOT NULL,
    name varchar(100) NOT NULL,
    age int,
    email varchar(50),
    created date
);

-- Tabla con restricción UNIQUE en el campo id (valores únicos)
CREATE TABLE test.persons3 (
    id int NOT NULL,
    name varchar(100) NOT NULL,
    age int,
    email varchar(50),
    created datetime,
    UNIQUE (id)
);

-- Tabla con PRIMARY KEY en id (clave primaria única e identificadora)
CREATE TABLE test.persons4 (
    id int NOT NULL,
    name varchar(100) NOT NULL,
    age int,
    email varchar(50),
    created datetime,
    UNIQUE (id),
    PRIMARY KEY (id)
);

-- Tabla con restricción CHECK para validar que la edad sea mayor o igual a 18
CREATE TABLE test.persons5 (
    id int NOT NULL,
    name varchar(100) NOT NULL,
    age int,
    email varchar(50),
    created datetime,
    UNIQUE (id),
    PRIMARY KEY (id),
    CHECK (age >= 18)
);

-- Tabla con valor por defecto para la fecha (fecha actual del sistema)
CREATE TABLE test.persons6 (
    id int NOT NULL,
    name varchar(100) NOT NULL,
    age int,
    email varchar(50),
    created datetime DEFAULT CURRENT_TIMESTAMP(),
    UNIQUE (id),
    PRIMARY KEY (id),
    CHECK (age >= 18)
);

-- Tabla completa: ID autoincremental, restricciones de integridad y valores por defecto
CREATE TABLE test.persons7 (
    id int NOT NULL AUTO_INCREMENT,
    name varchar(100) NOT NULL,
    age int,
    email varchar(50),
    created datetime DEFAULT CURRENT_TIMESTAMP(),
    UNIQUE (id),
    PRIMARY KEY (id),
    CHECK (age >= 18)
);



-- Índices en SQL: mejorar la velocidad de búsqueda y aplicar restricciones de unicidad

-- Crear un índice simple en la columna 'name' para acelerar búsquedas
CREATE INDEX idx_name ON users(name);

-- Crear un índice único en la columna 'name' para que no se repitan nombres
CREATE UNIQUE INDEX idx_name ON users(name);

-- Crear un índice único compuesto en 'name' y 'surname' para que la combinación sea única
CREATE UNIQUE INDEX idx_name_surname ON users(name, surname);

-- Buscar usuarios por nombre utilizando el índice
SELECT * FROM users WHERE name = "brais";

-- Borrar un índice específico de la tabla
DROP INDEX idx_name_surname ON users;

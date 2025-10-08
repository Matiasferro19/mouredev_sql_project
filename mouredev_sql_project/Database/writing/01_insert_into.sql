
-- Consultas INSERT INTO: agregar nuevos registros a la tabla users


INSERT INTO users (user_id, name, surname) VALUES (7, "Maria", "Lopez"); -- Insertar un nuevo usuario especificando el ID, nombre y apellido
 
INSERT INTO users (name, surname) VALUES ("Paco", "Perez"); -- Insertar un nuevo usuario solo con nombre y apellido (el ID se genera automáticamente si es autoincremental)



-- Consultas UPDATE: modificar registros existentes en la tabla users

UPDATE users SET age = 21 WHERE user_id = 11; -- Actualizar la edad del usuario con ID 11 y establecerla en 21

UPDATE users SET age = 20, init_date = "2020-10-12"  WHERE user_id = 11; -- Actualizar varios campos a la vez (edad e init_date) del usuario con ID 11

-- Procedimientos almacenados (Stored Procedures): bloques de código SQL reutilizables

-- Cambiamos delimitador para poder usar BEGIN...END
DELIMITER //

-- Crear un procedimiento sin parámetros que trae todos los usuarios

CREATE PROCEDURE p_all_users()
BEGIN
    SELECT * FROM users;
END //

-- Volver al delimitador estándar

DELIMITER ;

-- Llamar al procedimiento

CALL p_all_users; -- Obtiene toda la tabla users

------------------------------------------------------

-- Cambiamos delimitador para procedimiento con parámetro

DELIMITER //

-- Crear un procedimiento con parámetro de entrada (IN) para filtrar por edad

CREATE PROCEDURE p_age_users(IN age_param INT)
BEGIN
    SELECT * FROM users WHERE age = age_param;
END //

-- Volver al delimitador estándar

DELIMITER ;

-- Llamar al procedimiento pasando un parámetro, ejemplo edad = 30

CALL p_age_users(30); -- Trae todos los usuarios con edad 30

-- Eliminar un procedimiento cuando ya no se necesite

DROP PROCEDURE p_age_users;



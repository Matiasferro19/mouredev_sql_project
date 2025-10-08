

-- Trigger: guardar historial de emails cuando se actualiza un usuario

-- Cambiamos el delimitador para poder usar bloques BEGIN...END

DELIMITER $$

-- Crear trigger AFTER UPDATE en la tabla users

CREATE TRIGGER tg_email
AFTER UPDATE ON users
FOR EACH ROW
BEGIN
    -- Si el email cambió, guardar el valor anterior en la tabla email_history

    IF OLD.email <> NEW.email THEN
        INSERT INTO email_history (user_id, email) 
        VALUES (OLD.user_id, OLD.email);
    END IF;
END$$

-- Volver al delimitador estándar

DELIMITER ;

-- Probar trigger: actualizar email de un usuario

UPDATE users SET email = "mouredev@gmail.com" WHERE user_id = 1;
-- Se guarda el dato anterior (email) en la tabla email_history

-- Eliminar trigger cuando ya no se necesite

DROP TRIGGER tg_email;

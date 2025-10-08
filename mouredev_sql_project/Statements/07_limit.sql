
-- Consultas con LIMIT: muestran solo una cantidad determinada de registros

SELECT * FROM users LIMIT 3; -- Seleccionar los primeros 3 usuarios de la tabla Users

SELECT * FROM users WHERE email = "sara@example.com" OR age = 36 LIMIT 1;  -- Seleccionar solo 1 usuario que tenga email "sara@example.com" o edad 36
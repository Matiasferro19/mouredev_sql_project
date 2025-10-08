
-- Consultas con LIKE: filtran registros según un patrón en texto

SELECT * FROM users WHERE email LIKE "Matias%"; -- Seleccionar usuarios cuyo email comienza con "Matias"

SELECT * FROM users WHERE email LIKE "%@%"; -- Seleccionar usuarios cuyo email contiene "@" en cualquier posición
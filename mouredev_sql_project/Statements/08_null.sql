
-- Consultas con IS NULL, IS NOT NULL y IFNULL: manejo de valores nulos

SELECT * FROM users WHERE email IS NULL; -- Seleccionar usuarios cuyo email sea NULL (sin valor)

SELECT * FROM users WHERE email IS NOT NULL; -- Seleccionar usuarios cuyo email NO sea NULL

SELECT * FROM users WHERE email IS NOT NULL AND age = 36; -- Seleccionar usuarios cuyo email NO sea NULL y que tengan 36 años

SELECT name, surname, IFNULL(age, 0) AS age_clean FROM users; -- Si age es NULL, devuelve 0; si tiene un valor, devuelve ese valor.
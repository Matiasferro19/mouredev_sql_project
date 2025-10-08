
-- Consultas con alias de columna y CONCAT para personalizar resultados

SELECT name, init_date AS "fecha de inicio en programacion" FROM users WHERE name = "matias"; -- Seleccionar el nombre y la fecha de inicio, renombrando la columna con un alias legible
 
SELECT CONCAT('Nombre:', name ,' ','Apellido:', surname) AS 'Nombre Completo' FROM users; -- Concatenar nombre y apellido en una sola columna llamada "Nombre Completo"
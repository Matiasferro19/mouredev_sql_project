
-- Uso de DISTINCT: filtra los registros duplicados y muestra solo valores únicos

SELECT distinct * FROM users; -- Seleccionar todos los registros únicos de la tabla Users

SELECT distinct age FROM users; -- Seleccionar solo las edades únicas de todos los usuarios

SELECT distinct name FROM users WHERE age = 20; -- Seleccionar los nombres únicos de los usuarios que tienen 20 años
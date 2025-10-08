
-- Consultas con ORDER BY: muestran los resultados ordenados según la columna especificada

SELECT * FROM users ORDER BY age ASC; -- Seleccionar todos los usuarios y ordenar por edad de menor a mayor

SELECT * FROM users ORDER BY age DESC; -- Seleccionar todos los usuarios y ordenar por edad de mayor a menor

SELECT * FROM users WHERE email = "sara@example.com" ORDER BY age DESC; -- Seleccionar los usuarios con email "sara@example.com" y ordenar por edad de mayor a menor


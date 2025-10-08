
-- Consultas con GROUP BY: agrupan registros según valores de una columna y aplican funciones de agregación

SELECT MAX(age) FROM users GROUP BY age; -- Obtener la edad máxima de cada grupo de edad (en este caso, cada grupo es un valor único de age)

SELECT COUNT(age), age FROM users GROUP BY age; -- Contar cuántos usuarios hay en cada grupo de edad

SELECT COUNT(age), age FROM users GROUP BY age ORDER BY age ASC; -- Contar cuántos usuarios hay en cada grupo de edad y ordenar por edad ascendente

SELECT COUNT(age), age FROM users WHERE age > 21 GROUP BY age ORDER BY age ASC; -- Contar cuántos usuarios mayores de 21 hay en cada grupo de edad y ordenar por edad ascendente
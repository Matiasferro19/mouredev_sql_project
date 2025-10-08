
-- Consultas con HAVING: filtran grupos después de aplicar funciones de agregación

SELECT COUNT(age) FROM users HAVING COUNT(age) > 3; -- Contar cuántos usuarios hay por cada edad y mostrar solo los grupos con más de 3 usuarios
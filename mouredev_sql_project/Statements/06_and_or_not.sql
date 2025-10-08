
-- Consultas con operadores lógicos: NOT, OR y AND para combinar condiciones

SELECT * FROM users WHERE NOT email = "sara@example.com"; -- Seleccionar todos los usuarios cuyo email NO sea "sara@example.com"

SELECT * FROM users WHERE email = "sara@example.com" OR age = 36; -- Seleccionar usuarios cuyo email sea "sara@example.com" o tengan 36 años

SELECT * FROM users WHERE NOT email = "sara@example.com" AND age = 36; -- Seleccionar usuarios cuyo email NO sea "sara@example.com" y tengan 36 años
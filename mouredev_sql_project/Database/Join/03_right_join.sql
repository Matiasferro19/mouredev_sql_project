
-- Consultas con RIGHT JOIN: traer todos los registros de la tabla derecha aunque no tengan coincidencias en la izquierda

-- Traer todos los usuarios y sus DNIs; si hay DNI sin usuario, el usuario aparecerá como NULL

SELECT *
FROM users
RIGHT JOIN dni
ON users.user_id = dni.user_id;

-- Traer solo nombre del usuario y número de DNI; si hay DNI sin usuario, el nombre será NULL

SELECT name, dni_number
FROM users
RIGHT JOIN dni
ON users.user_id = dni.user_id;


-- Consulta con UNION simulando FULL OUTER JOIN
-- Traer todos los usuarios y sus DNIs, incluyendo usuarios sin DNI y DNI sin usuario

SELECT users.user_id AS u_user_id, dni.user_id AS d_user_id
FROM users
LEFT JOIN dni
ON users.user_id = dni.user_id

UNION

SELECT users.user_id AS u_user_id, dni.user_id AS d_user_id
FROM users
RIGHT JOIN dni
ON users.user_id = dni.user_id;


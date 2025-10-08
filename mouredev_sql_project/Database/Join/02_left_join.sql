
-- Consultas con LEFT JOIN: traer todos los registros de la tabla izquierda aunque no tengan coincidencias en la derecha

-- Traer todos los usuarios y su DNI (si tienen), los que no tengan DNI aparecerán con NULL

SELECT name, dni_number
FROM users
LEFT JOIN dni
ON users.user_id = dni.user_id;

-- Traer todos los DNI y el usuario correspondiente (si existe), los DNI sin usuario aparecerán con NULL

SELECT name, dni_number
FROM dni
LEFT JOIN users
ON users.user_id = dni.user_id;

-- Traer todos los usuarios y los lenguajes que hablan (si tienen), usuarios sin lenguaje tendrán NULL

SELECT users.name, languages.name
FROM users
LEFT JOIN users_languages
    ON users_languages.user_id = users.user_id
LEFT JOIN languages
    ON users_languages.language_id = languages.language_id;

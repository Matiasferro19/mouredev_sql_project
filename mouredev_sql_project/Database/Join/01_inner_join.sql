
-- Consultas con JOIN: combinar datos de varias tablas según relaciones

-- INNER JOIN básico: solo trae usuarios que tienen DNI
SELECT *
FROM users
INNER JOIN dni;

-- INNER JOIN con condición explícita: traer usuarios con su DNI
SELECT *
FROM users
INNER JOIN dni
ON users.user_id = dni.user_id;

-- Seleccionar columnas específicas de usuarios y su DNI
SELECT name, dni_number
FROM users
INNER JOIN dni
ON users.user_id = dni.user_id;

-- JOIN con compañías: traer usuarios junto con la información de la compañía
SELECT *
FROM users
JOIN companies
ON users.company_id = companies.company_id;

-- Lo mismo desde la perspectiva de la tabla companies
SELECT *
FROM companies
JOIN users
ON users.company_id = companies.company_id;

-- Otra forma equivalente de escribirlo
SELECT *
FROM companies
JOIN users
ON companies.company_id = users.company_id;

-- Seleccionar columnas específicas: nombre de la compañía y del usuario
SELECT companies.name, users.name
FROM companies
JOIN users
ON companies.company_id = users.company_id;

-- JOIN múltiple para traer usuarios con los lenguajes que hablan
SELECT users.name, languages.name
FROM users
JOIN users_languages
    ON users_languages.user_id = users.user_id
JOIN languages
    ON users_languages.language_id = languages.language_id;


-- Views en SQL: vistas virtuales basadas en consultas existentes

-- Crear una vista que muestre solo usuarios mayores de edad
CREATE VIEW v_adult_users AS
SELECT name, age 
FROM users 
WHERE age >= 18;

-- Usar la vista como si fuera una tabla
SELECT * FROM v_adult_users;

-- Eliminar la vista cuando ya no se necesite
DROP VIEW v_adult_users;

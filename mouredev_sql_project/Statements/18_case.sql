
-- Consultas con CASE: crear columnas calculadas según condiciones específicas

SELECT *, -- Crear una columna que indique si el usuario es mayor o menor de edad
CASE
WHEN age > 18 THEN 'Es mayor de edad'
ELSE 'Es menor de edad'
END AS 'es mayor de edad?'
FROM users;

-- Crear una columna con varias condiciones:
-- Si age > 18 → 'Es mayor de edad'
-- Si age > 19 → 'Primer Año de Mayoria de Edad'
-- Si no cumple ninguna → 'Es menor de edad'

SELECT *,
CASE
WHEN age > 18 THEN 'Es mayor de edad'
WHEN age > 19 THEN 'Primer Año de Mayoria de Edad'
ELSE 'Es menor de edad'
END AS 'es mayor de edad?'
FROM users;

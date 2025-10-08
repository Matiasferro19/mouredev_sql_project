
-- Consultas ALTER TABLE: modificar la estructura de una tabla existente


ALTER TABLE test.persons8 -- Agregar una nueva columna 'surname' a la tabla persons8
ADD surname varchar (150);

ALTER TABLE test.persons8 -- Renombrar la columna 'surname' a 'description' 
RENAME COLUMN surname TO description;

ALTER TABLE test.persons8 -- Modificar el tipo de dato de la columna 'description' a varchar(250)
MODIFY COLUMN description varchar(250);

ALTER TABLE test.persons8  -- Eliminar la columna 'description' de la tabla
DROP COLUMN description;

ALTER TABLE hello_mysql.users -- Agregar una clave foránea a la tabla users que referencia a la tabla companies
ADD CONSTRAINT fk_companies
FOREIGN KEY(company_id) REFERENCES companies(company_id);
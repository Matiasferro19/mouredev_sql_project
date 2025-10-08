
-- Tablas con diferentes tipos de relaciones en SQL

-- 1:1 (Uno a Uno) - Cada usuario tiene un único DNI

CREATE TABLE hello_mysql.dni (
  dni_id INT AUTO_INCREMENT PRIMARY KEY,
  dni_number INT NOT NULL,
  user_id INT,
  FOREIGN KEY (user_id) REFERENCES users(user_id)
);

-- 1:N (Uno a Muchos) - Una compañía puede tener muchos usuarios

CREATE TABLE hello_mysql.companies (
  company_id int AUTO_INCREMENT PRIMARY KEY,
  name varchar(100) NOT NULL
);

-- N:N (Muchos a Muchos) - Usuarios y lenguajes, con tabla intermedia

CREATE TABLE hello_mysql.languages(
	language_id int AUTO_INCREMENT PRIMARY KEY,
    user_id int,
    
);

-- Tabla intermedia para relación N:N entre users y languages
 
CREATE TABLE hello_mysql.users_languages( -- Tabla intermedia
	users_language_id int AUTO_INCREMENT PRIMARY KEY,
    user_id int,
    language_id int,
    FOREIGN KEY(user_id) REFERENCES users(user_id),
    FOREIGN KEY(language_id) REFERENCES languages(language_id)
    UNIQUE (user_id, language_id)
);

-- INSERTS de ejemplo

-- Insertar DNIs para los usuarios

INSERT INTO dni (dni_number, user_id) VALUES (11111111,1);
INSERT INTO dni (dni_number, user_id) VALUES (22222222,2);
INSERT INTO dni (dni_number, user_id) VALUES (33333333,3);
INSERT INTO dni (dni_number) VALUES (44444444);

-- Insertar compañías

INSERT INTO companies (name) VALUES ("MoureDev");
INSERT INTO companies (name) VALUES ("Apple");
INSERT INTO companies (name) VALUES ("Google");

-- Asignar usuarios a compañías

UPDATE users SET company_id = 1 WHERE user_id = 1;
UPDATE users SET company_id = 2 WHERE user_id = 3;
UPDATE users SET company_id = 3 WHERE user_id = 4;
UPDATE users SET company_id = 1 WHERE user_id = 7;


-- Insertar relaciones usuarios-lenguajes

INSERT INTO users_languages (user_id, language_id) VALUES (1, 1);
INSERT INTO users_languages (user_id, language_id) VALUES (1, 2);
INSERT INTO users_languages (user_id, language_id) VALUES (1, 5);
INSERT INTO users_languages (user_id, language_id) VALUES (2, 3);
INSERT INTO users_languages (user_id, language_id) VALUES (2, 5);
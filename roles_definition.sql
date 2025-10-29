-- USUARIOS
CREATE USER IF NOT EXISTS 'dba_admin'@'%' IDENTIFIED BY 'DbAdmin#2025!';
CREATE USER IF NOT EXISTS 'loader'@'%'    IDENTIFIED BY 'Loader#2025!';
CREATE USER IF NOT EXISTS 'analyst'@'%'   IDENTIFIED BY 'Analyst#2025!';

--  ROLES
CREATE ROLE role_db_owner;    -- dueñ@ del esquema (DDL/DML completos)
CREATE ROLE role_loader;      -- cargas y DML (sin DROP de objetos críticos)
CREATE ROLE role_analyst_ro;  -- solo lectura sobre VISTAS publicadas

-- PRIVILEGIOS POR ROL

-- Dueño del esquema: controla tablas y vistas en ambos esquemas
GRANT
  CREATE, ALTER, DROP, INDEX,
  SELECT, INSERT, UPDATE, DELETE,
  CREATE VIEW, SHOW VIEW, TRIGGER, REFERENCES
ON demo_retail.* TO 'dba_admin'@'%';

GRANT
  CREATE, ALTER, DROP, INDEX,
  SELECT, INSERT, UPDATE, DELETE,
  CREATE VIEW, SHOW VIEW, TRIGGER, REFERENCES
ON demo_retail_v.* TO 'dba_admin'@'%';

-- Loader: ingesta y DML en demo_retail 
GRANT
  SELECT, INSERT, UPDATE, DELETE, CREATE
ON demo_retail.* TO 'loader'@'%';


-- Analista: SOLO lectura de vistas publicadas (NADA sobre tablas físicas)
GRANT
  SELECT, SHOW VIEW
ON demo_retail_v.* TO 'analyst'@'%';


-- Aplicar
FLUSH PRIVILEGES;

-- Verificar
SHOW GRANTS FOR 'dba_admin'@'%';
SHOW GRANTS FOR 'loader'@'%';
SHOW GRANTS FOR 'analyst'@'%';

SELECT * FROM information_schema.user_privileges;

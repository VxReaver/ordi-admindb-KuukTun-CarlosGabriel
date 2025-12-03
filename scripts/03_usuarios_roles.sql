-- Script de creación de usuarios y roles con permisos específicos
-- Para el sistema de inventarios de Almacenes Yucatán


-- 1. ADMIN - Permisos completos (Escribir, Leer, Modificar, Eliminar)

CREATE USER IF NOT EXISTS 'admin_total'@'localhost' IDENTIFIED BY 'admin_password_123';
CREATE USER IF NOT EXISTS 'admin_total'@'%' IDENTIFIED BY 'admin_password_123';

-- Otorgar todos los permisos en la base de datos
GRANT ALL PRIVILEGES ON kuuk_tun_CarlosGabriel.* TO 'admin_total'@'localhost';
GRANT ALL PRIVILEGES ON kuuk_tun_CarlosGabriel.* TO 'admin_total'@'%';


-- 2. ALMACENISTA - Escribir y Leer (INSERT, SELECT, UPDATE)

CREATE USER IF NOT EXISTS 'almacenista_user'@'localhost' IDENTIFIED BY 'almacenista_password_123';
CREATE USER IF NOT EXISTS 'almacenista_user'@'%' IDENTIFIED BY 'almacenista_password_123';

-- Otorgar permisos de lectura y escritura
GRANT SELECT, INSERT, UPDATE ON kuuk_tun_CarlosGabriel.* TO 'almacenista_user'@'localhost';
GRANT SELECT, INSERT, UPDATE ON kuuk_tun_CarlosGabriel.* TO 'almacenista_user'@'%';

-- 
-- 3. AUXILIAR DE ALMACÉN - Solo Leer (SELECT)
-- 
CREATE USER IF NOT EXISTS 'aux_almacen_user'@'localhost' IDENTIFIED BY 'aux_almacen_password_123';
CREATE USER IF NOT EXISTS 'aux_almacen_user'@'%' IDENTIFIED BY 'aux_almacen_password_123';

-- Otorgar solo permisos de lectura
GRANT SELECT ON kuuk_tun_CarlosGabriel.* TO 'aux_almacen_user'@'localhost';
GRANT SELECT ON kuuk_tun_CarlosGabriel.* TO 'aux_almacen_user'@'%';

-- 
-- 4. Aplicar cambios de permisos
-- 
FLUSH PRIVILEGES;

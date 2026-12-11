-- Crear y seleccionar la base de datos
create database negocio;
use negocio;

-- Crear tabla de inventario
create table if not exists inventario(
    id_prod int primary key auto_increment,
    nombre_prod varchar(100) not null,
    categoria varchar(50),
    cantidad int not null,
    precio decimal(10,2),
    proveedor varchar(100)
);

-- Insertar productos de ejemplo
INSERT INTO inventario
    (nombre_prod, categoria, cantidad, precio, proveedor)
values
    ('Laptop Dell', 'Electronica', 6, 13200.00, 'Dell'),
    ('Mouse Inalambrico', 'Accesorios', 30, 280.00, 'Genius'),
    ('Teclado Mecanico', 'Accesorios', 12, 950.00, 'HyperX'),
    ('Monitor LG', 'Electronica', 9, 3800.00, 'LG'),
    ('Escaner Brother', 'Oficina', 4, 2900.00, 'Brother'),
    ('Memoria SD 64GB', 'Almacenamiento', 35, 180.00, 'SanDisk'),
    ('SSD 500GB', 'Almacenamiento', 15, 980.00, 'Kingston'),
    ('Diadema Gamer', 'Accesorios', 18, 720.00, 'Logitech'),
    ('Tablet Samsung', 'Electronica', 5, 4900.00, 'Samsung'),
    ('Microfono USB', 'Audio', 10, 850.00, 'Fifine');

-- Verificar registros
select * from inventario;

-- Crear usuarios locales
CREATE USER 'empleado'@'localhost' IDENTIFIED BY 'Empleado123';
CREATE USER 'administrador'@'localhost' IDENTIFIED BY 'Admin123';

-- Asignar permisos iniciales
GRANT SELECT ON negocio.Inventario to 'empleado'@'localhost';
GRANT SELECT, INSERT, UPDATE, DELETE ON negocio.inventario to 'administrador'@'localhost';

-- Revisar permisos asignados
show grants for 'empleado'@'localhost';
show grants for 'administrador'@'localhost';

-- Quitar permisos especificos
revoke select on negocio.inventario from 'empleado'@'localhost';
revoke delete on negocio.inventario from 'administrador'@'localhost';

-- Confirmar cambios en permisos
show grants for 'empleado'@'localhost';
show grants for 'administrador'@'localhost';

-- Crear usuario personalizado y darle permisos
create user 'ricardo.emp' identified by 'ricardo369';
GRANT SELECT, INSERT, UPDATE, DELETE ON negocio.inventario to 'ricardo.emp';
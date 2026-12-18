-- Base de datos para el Banco de Alimentos Solidario
-- Parte II: Insercion de datos (DML)

use BancoAlimentos_OERA
go

-- 1. INSERT
--Tabla CategoriaEmpresa 
select * from OERA.CategoriaEmpresa
select * from Turismo_OERA.Compras.Categoria_Proveedor

INSERT INTO OERA.CategoriaEmpresa (NombreCategoria, Descripcion, FechaRegistro)
select
	nomcat_proveedor as NombreCategoria,
	despcripcion as Descripcion,
	GETDATE() as fecha_registro
from Turismo_OERA.Compras.Categoria_Proveedor

select * from OERA.CategoriaEmpresa
go

--Tabla EmpresasDonantes
INSERT INTO OERA.EmpresasDonantes
	(RazonSocial, RUC, Telefono, Correo, Estado, IdCategoria, FechaRegistro)
VALUES
	('Agroindustrias Andinas Cajamarca S.A.C.', '20487651230', '(+51)976100201', 'contacto@agroandinas.com.pe', 1, 1, GETDATE()),
	('Lácteos del Norte S.R.L.', '20512398745', '(+51)976100202', 'ventas@lacteosdelnorte.com.pe', 1, 2, GETDATE()),
	('Molinos San Isidro S.A.', '20398124567', '(+51)976100203', 'donaciones@molinossanisidro.com.pe', 1, 3, GETDATE()),
	('Frutas del Valle E.I.R.L.', '20604578123', '(+51)976100204', 'gerencia@frutasdelvalle.com.pe', 1, 1, GETDATE()),
	('Cooperativa Agraria La Esperanza', '20145879632', '(+51)976100205', 'info@coopesperanza.org.pe', 1, 2, GETDATE()),
	('Conservas del Pacífico S.A.C.', '20556677889', '(+51)976100206', 'ventas@conservaspacifico.com.pe', 0, 3, GETDATE())

select * from OERA.EmpresasDonantes
go

--Tabla CategoriaAlimento
INSERT INTO OERA.CategoriaAlimento (NombreCategoria, FechaRegistro)
VALUES
	('Granos y Cereales', GETDATE()),
	('Lácteos y Derivados', GETDATE()),
	('Frutas y Verduras', GETDATE()),
	('Conservas y Abarrotes', GETDATE())

select * from OERA.CategoriaAlimento
go

--Tabla Alimentos

INSERT INTO OERA.Alimentos
	(Nombre, IdCategoria, IdEmpresa, FechaIngreso, FechaVencimiento, Cantidad, UnidadMedida, Estado, FechaRegistro)
VALUES
	('Arroz', 1, 3, '2026-12-01', '2027-12-01', 500, 'kg', 'Disponible', GETDATE()),
	('Fideos Spaghetti', 1, 3, '2026-12-01', '2027-10-15', 300, 'kg', 'Reservado', GETDATE()),
	('Harina de Trigo', 1, 3, '2026-12-03', '2027-06-03', 250, 'kg', 'Disponible', GETDATE()),
	('Lenteja', 1, 5, '2026-12-02', '2027-09-02', 200, 'kg', 'Disponible', GETDATE()),
	('Frijol Canario', 1, 5, '2026-12-02', '2027-08-02', 180, 'kg', 'Disponible', GETDATE()),
	('Leche Evaporada', 2, 2, '2026-12-05', '2027-03-05', 400, 'lata', 'Disponible', GETDATE()),
	('Queso Fresco', 2, 2, '2026-12-10', '2027-01-05', 60, 'kg', 'Disponible', GETDATE()),
	('Yogurt Natural', 2, 2, '2026-12-10', '2027-01-10', 150, 'unidad', 'Disponible', GETDATE()),
	('Papa Amarilla', 3, 1, '2026-12-08', '2027-01-08', 800, 'kg', 'Disponible', GETDATE()),
	('Zanahoria', 3, 1, '2026-12-08', '2027-01-12', 220, 'kg', 'Disponible', GETDATE()),
	('Plátano de Seda', 3, 4, '2026-12-12', '2026-12-30', 310, 'kg', 'Disponible', GETDATE()),
	('Naranja', 3, 4, '2026-12-12', '2027-01-02', 350, 'kg', 'Disponible', GETDATE()),
	('Atún en Conserva', 4, 6, '2026-11-20', '2028-11-20', 240, 'lata', 'Disponible', GETDATE()),
	('Aceite Vegetal', 4, 6, '2026-11-25', '2027-11-25', 120, 'lt', 'Reservado', GETDATE()),
	('Azúcar Rubia', 4, 1, '2026-12-04', '2027-12-04', 280, 'kg', 'Disponible', GETDATE())

select * from OERA.Alimentos
go

--Tabla Organizaciones 
INSERT INTO OERA.Organizaciones
	(Nombre, Distrito, Responsable, Telefono, FechaRegistro)
VALUES
	('Comedor Popular Santa Rosa', 'Cajamarca', 'María Quispe Torres', '(+51)976210001', GETDATE()),
	('Comedor Popular Virgen del Carmen', 'Cajamarca', 'Rosa Chávez Díaz', '(+51)976210002', GETDATE()),
	('Albergue San Martín de Porres', 'Cajamarca', 'Carlos Mendoza Rojas', '(+51)976210003', GETDATE()),
	('Institución Educativa Santa Teresita', 'Cajamarca', 'Luz Marina Vásquez Cueva', '(+51)976210004', GETDATE()),
	('Casa Hogar Niño Jesús', 'Cajamarca', 'Elena Sánchez Paredes', '(+51)976210005', GETDATE()),
	('Comedor Popular Los Baños', 'Baños del Inca', 'Julia Alva Cotrina', '(+51)976210006', GETDATE()),
	('Asilo de Ancianos Virgen de Fátima', 'Baños del Inca', 'Segundo Tello Huamán', '(+51)976210007', GETDATE()),
	('Comedor Popular San Antonio', 'Llacanora', 'Dora Vargas León', '(+51)976210008', GETDATE()),
	('Comedor Popular Nueva Esperanza', 'Jesús', 'Pedro Cabrera Ruiz', '(+51)976210009', GETDATE())

select * from OERA.Organizaciones
go

--Tabla Entregas 
INSERT INTO OERA.Entregas
	(IdAlimento, IdOrganizacion, FechaEntrega, CantidadEntregada, FechaRegistro)
VALUES
	(1, 1, '2026-12-05', 60, GETDATE()),
	(1, 2, '2026-12-05', 50, GETDATE()),
	(1, 3, '2026-12-08', 80, GETDATE()),
	(2, 4, '2026-12-09', 40, GETDATE()),
	(3, 5, '2026-12-09', 30, GETDATE()),
	(4, 1, '2026-12-10', 25, GETDATE()),
	(4, 6, '2026-12-10', 20, GETDATE()),
	(5, 2, '2026-12-11', 20, GETDATE()),
	(6, 3, '2026-12-12', 50, GETDATE()),
	(6, 7, '2026-12-12', 40, GETDATE()),
	(7, 5, '2026-12-14', 10, GETDATE()),
	(8, 4, '2026-12-14', 30, GETDATE()),
	(9, 1, '2026-12-15', 120, GETDATE()),
	(9, 6, '2026-12-15', 90, GETDATE()),
	(10, 2, '2026-12-15', 40, GETDATE()),
	(11, 8, '2026-12-16', 60, GETDATE()),
	(12, 7, '2026-12-16', 70, GETDATE()),
	(13, 3, '2026-12-17', 48, GETDATE()),
	(14, 8, '2026-12-17', 20, GETDATE()),
	(15, 5, '2026-12-17', 35, GETDATE())

select * from OERA.Entregas
go


-- 2. UPDATE
--Cambiar el telefono de una empresa
select RazonSocial, Telefono from OERA.EmpresasDonantes
where RazonSocial = 'Lácteos del Norte S.R.L.'

UPDATE OERA.EmpresasDonantes
SET Telefono = '(+51)976400222'
WHERE RazonSocial = 'Lácteos del Norte S.R.L.'

select RazonSocial, Telefono from OERA.EmpresasDonantes
where RazonSocial = 'Lácteos del Norte S.R.L.'
go

--Cambiar el responsable de una organizacion
select Nombre, Responsable from OERA.Organizaciones
where Nombre = 'Albergue San Martín de Porres'

UPDATE OERA.Organizaciones
SET Responsable = 'Marco Antonio Gil Cruzado'
WHERE Nombre = 'Albergue San Martín de Porres'

select Nombre, Responsable from OERA.Organizaciones
where Nombre = 'Albergue San Martín de Porres'
go

--Incrementar en 30 unidades la cantidad del alimento Arroz
select Nombre, Cantidad from OERA.Alimentos
where Nombre = 'Arroz'

UPDATE OERA.Alimentos
SET Cantidad = Cantidad + 30
WHERE Nombre = 'Arroz'

select Nombre, Cantidad from OERA.Alimentos
where Nombre = 'Arroz'
go


-- 3. DELETE
select o.IdOrganizacion, o.Nombre
from OERA.Organizaciones o
where not exists (select 1 from OERA.Entregas e where e.IdOrganizacion = o.IdOrganizacion)

DELETE o
from OERA.Organizaciones o
where o.Nombre = 'Comedor Popular Nueva Esperanza'
  and not exists (select 1 from OERA.Entregas e where e.IdOrganizacion = o.IdOrganizacion)

select * from OERA.Organizaciones
go

-- 4. INSERT IMPORTACION DESDE OTRA BASE DE DATOS
--Crear tabla Transportistas
if OBJECT_ID('OERA.Transportistas', 'U') is not null
begin
    Drop Table OERA.Transportistas;
    print 'La tabla OERA.Transportistas Eliminada'
end
go

CREATE TABLE OERA.Transportistas (
    IdTransportista int identity(1,1),
    Empresa varchar(40) not null,
    Telefono varchar(24) null,
    FechaRegistro datetime default getdate(),
    constraint PK_transportista primary key (IdTransportista),
    constraint UQ_transportista_empresa UNIQUE (Empresa)
);
print 'Tabla OERA.Transportistas creada exitosamente';
go

--Importar datos desde Northwind
select * from OERA.Transportistas
select * from Northwind.dbo.Shippers

INSERT INTO OERA.Transportistas (Empresa, Telefono, FechaRegistro)
select
	CompanyName as Empresa,
	Phone as Telefono,
	GETDATE() as fecha_registro
from Northwind.dbo.Shippers

select * from OERA.Transportistas
go

--Crear tabla ClientesCorporativos
if OBJECT_ID('OERA.ClientesCorporativos', 'U') is not null
begin
    Drop Table OERA.ClientesCorporativos;
    print 'La tabla OERA.ClientesCorporativos Eliminada'
end
go

CREATE TABLE OERA.ClientesCorporativos (
    IdCliente int identity(1,1),
    CodigoCliente nchar(5) not null,
    Empresa nvarchar(40) not null,
    Contacto nvarchar(30) null,
    Cargo nvarchar(30) null,
    Direccion nvarchar(60) null,
    Ciudad nvarchar(15) null,
    Region nvarchar(15) null,
    CodigoPostal nvarchar(10) null,
    Pais nvarchar(15) not null,
    Telefono nvarchar(24) null,
    FechaRegistro datetime default getdate(),
    constraint PK_clientecorporativo primary key (IdCliente),
    constraint UQ_clientecorporativo_codigo UNIQUE (CodigoCliente)
);
print 'Tabla OERA.ClientesCorporativos creada exitosamente';
go

--Importar datos desde Northwind
select * from OERA.ClientesCorporativos
select * from Northwind.dbo.Customers
where Country in ('USA', 'Mexico', 'Brazil')

INSERT INTO OERA.ClientesCorporativos
	(CodigoCliente, Empresa, Contacto, Cargo, Direccion, Ciudad, Region, CodigoPostal, Pais, Telefono, FechaRegistro)
select
	CustomerID as CodigoCliente,
	CompanyName as Empresa,
	ContactName as Contacto,
	ContactTitle as Cargo,
	Address as Direccion,
	City as Ciudad,
	Region as Region,
	PostalCode as CodigoPostal,
	Country as Pais,
	Phone as Telefono,
	GETDATE() as fecha_registro
from Northwind.dbo.Customers
where Country in ('USA', 'Mexico', 'Brazil')

select * from OERA.ClientesCorporativos
go

--Crear tabla TipoTransporte
if OBJECT_ID('OERA.TipoTransporte', 'U') is not null
begin
    Drop Table OERA.TipoTransporte;
    print 'La tabla OERA.TipoTransporte Eliminada'
end
go

CREATE TABLE OERA.TipoTransporte (
    IdTipoTransporte int identity(1,1),
    Nombre varchar(50) not null,
    Descripcion varchar(max) null,
    FechaRegistro datetime default getdate(),
    constraint PK_tipotransporte primary key (IdTipoTransporte),
    constraint UQ_tipotransporte_nombre UNIQUE (Nombre)
);
print 'Tabla OERA.TipoTransporte creada exitosamente';
go

--Importar datos desde Turismo_OERA.Transporte.Tipo_Transporte
select * from OERA.TipoTransporte
select * from Turismo_OERA.Transporte.Tipo_Transporte

INSERT INTO OERA.TipoTransporte (Nombre, Descripcion, FechaRegistro)
select
	nombre as Nombre,
	descripcion as Descripcion,
	GETDATE() as fecha_registro
from Turismo_OERA.Transporte.Tipo_Transporte

select * from OERA.TipoTransporte
go
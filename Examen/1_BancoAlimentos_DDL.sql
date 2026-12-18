-- Base de datos para el Banco de Alimentos Solidario
-- Parte I: Creacion de la base de datos (DDL)
USE master;
GO

IF DB_ID('BancoAlimentos_OERA') IS NOT NULL 
BEGIN 
    ALTER DATABASE BancoAlimentos_OERA SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE BancoAlimentos_OERA; 
    PRINT 'Base de datos eliminada';
END 
GO 

CREATE DATABASE BancoAlimentos_OERA;
PRINT 'Se ha creado la base de datos';
GO

USE BancoAlimentos_OERA;
GO

IF SCHEMA_ID(N'OERA') IS NULL
BEGIN 
    EXEC (N'CREATE SCHEMA OERA AUTHORIZATION dbo;');
    PRINT 'Se ha creado el esquema de OERA';
END 
ELSE 
BEGIN 
    PRINT 'El esquema OERA ya existe';
END
GO

-- 1. Tabla CategoriaEmpresa
IF OBJECT_ID('OERA.CategoriaEmpresa', 'U') IS NOT NULL
BEGIN 
    DROP TABLE OERA.CategoriaEmpresa;
    PRINT 'Tabla OERA.CategoriaEmpresa eliminada';
END 
GO 

CREATE TABLE OERA.CategoriaEmpresa (
    IdCategoria int identity(1,1),
    NombreCategoria varchar(60) not null,
    Descripcion varchar(max) null,
    FechaRegistro datetime default getdate(),
    constraint PK_categoriaempresa primary key (IdCategoria),
    constraint UQ_nombre_categoriaempresa UNIQUE (NombreCategoria)
);
PRINT 'Tabla OERA.CategoriaEmpresa creada exitosamente';
GO


-- 2. Tabla EmpresasDonantes
IF OBJECT_ID('OERA.EmpresasDonantes', 'U') IS NOT NULL
BEGIN 
    DROP TABLE OERA.EmpresasDonantes;
    PRINT 'Tabla OERA.EmpresasDonantes eliminada';
END 
GO 

CREATE TABLE OERA.EmpresasDonantes (
    IdEmpresa int identity(1,1),
    RazonSocial varchar(120) not null,
    RUC char(11) not null,
    Telefono varchar(20) null,
    Correo varchar(120) null,
    Estado bit not null default 1,
    IdCategoria int not null,
    FechaRegistro datetime default getdate(),
    constraint PK_empresadonante primary key (IdEmpresa),
    constraint UQ_empresa_razonsocial UNIQUE (RazonSocial),
    constraint UQ_empresa_ruc UNIQUE (RUC),
    constraint CHK_empresa_ruc
    CHECK (RUC not like '%[^0-9]%'), 
    constraint CHK_empresa_telefono
    CHECK (LEN(Ltrim(RTRIM(Telefono))) between 12 and 20
    and Telefono not like '%[^0-9+()]%'),
    constraint CHK_empresa_correo
    CHECK (Correo like '%_@_%._%'),
    constraint FK_empresa_categoriaempresa
    foreign key (IdCategoria) references OERA.CategoriaEmpresa (IdCategoria)
);
PRINT 'Tabla OERA.EmpresasDonantes creada exitosamente';
GO


-- 3. Tabla CategoriaAlimento
IF OBJECT_ID('OERA.CategoriaAlimento', 'U') IS NOT NULL
BEGIN 
    DROP TABLE OERA.CategoriaAlimento;
    PRINT 'Tabla OERA.CategoriaAlimento eliminada';
END 
GO 

CREATE TABLE OERA.CategoriaAlimento (
    IdCategoria int identity(1,1),
    NombreCategoria varchar(50) not null,
    FechaRegistro datetime default getdate(),
    constraint PK_categoriaalimento primary key (IdCategoria),
    constraint UQ_nombre_categoriaalimento UNIQUE (NombreCategoria)
);
PRINT 'Tabla OERA.CategoriaAlimento creada exitosamente';
GO


-- 4. Tabla Alimentos
IF OBJECT_ID('OERA.Alimentos', 'U') IS NOT NULL
BEGIN 
    DROP TABLE OERA.Alimentos;
    PRINT 'Tabla OERA.Alimentos eliminada';
END 
GO 

CREATE TABLE OERA.Alimentos (
    IdAlimento int identity(1,1),
    Nombre varchar(100) not null,
    IdCategoria int not null,
    IdEmpresa int not null,
    FechaIngreso date not null default cast(getdate() as date),
    FechaVencimiento date not null,
    Cantidad int not null,
    UnidadMedida varchar(20) not null, --kg, lt, unidad, lata, caja, saco
    Estado varchar(20) not null default 'Disponible',
    FechaRegistro datetime default getdate(),
    constraint PK_alimento primary key (IdAlimento),
    constraint UQ_alimento UNIQUE (Nombre, IdEmpresa, FechaIngreso),
    constraint CHK_alimento_cantidad
    CHECK (Cantidad > 0),
    constraint CHK_alimento_fechas
    CHECK (FechaVencimiento > FechaIngreso),
    constraint CHK_alimento_unidad
    CHECK (UnidadMedida in ('kg', 'lt', 'unidad', 'lata', 'caja', 'saco')),
    constraint CHK_alimento_estado
    CHECK (Estado in ('Disponible', 'Reservado', 'Entregado', 'Vencido')),
    constraint FK_alimento_categoriaalimento
    foreign key (IdCategoria) references OERA.CategoriaAlimento (IdCategoria),
    constraint FK_alimento_empresa
    foreign key (IdEmpresa) references OERA.EmpresasDonantes (IdEmpresa)
);
PRINT 'Tabla OERA.Alimentos creada exitosamente';
GO


-- 5. Tabla Organizaciones
IF OBJECT_ID('OERA.Organizaciones', 'U') IS NOT NULL
BEGIN 
    DROP TABLE OERA.Organizaciones;
    PRINT 'Tabla OERA.Organizaciones eliminada';
END 
GO 

CREATE TABLE OERA.Organizaciones (
    IdOrganizacion int identity(1,1),
    Nombre varchar(120) not null,
    Distrito varchar(60) not null,
    Responsable varchar(100) not null,
    Telefono varchar(20) not null,
    FechaRegistro datetime default getdate(),
    constraint PK_organizacion primary key (IdOrganizacion),
    constraint UQ_organizacion_nombre UNIQUE (Nombre),
    constraint CHK_organizacion_telefono
    CHECK (LEN(Ltrim(RTRIM(Telefono))) between 12 and 20
    and Telefono not like '%[^0-9+()]%')
);
PRINT 'Tabla OERA.Organizaciones creada exitosamente';
GO


-- 6. Tabla Entregas
IF OBJECT_ID('OERA.Entregas', 'U') IS NOT NULL
BEGIN 
    DROP TABLE OERA.Entregas;
    PRINT 'Tabla OERA.Entregas eliminada';
END 
GO 

CREATE TABLE OERA.Entregas (
    IdEntrega int identity(1,1),
    IdAlimento int not null,
    IdOrganizacion int not null,
    FechaEntrega date not null default cast(getdate() as date),
    CantidadEntregada int not null,
    FechaRegistro datetime default getdate(),
    constraint PK_entrega primary key (IdEntrega, IdAlimento, IdOrganizacion),
    constraint UQ_entrega UNIQUE (IdAlimento, IdOrganizacion, FechaEntrega),
    constraint CHK_entrega_cantidad
    CHECK (CantidadEntregada > 0),
    constraint FK_entrega_alimento
    foreign key (IdAlimento) references OERA.Alimentos (IdAlimento),
    constraint FK_entrega_organizacion
    foreign key (IdOrganizacion) references OERA.Organizaciones (IdOrganizacion)
);
PRINT 'Tabla OERA.Entregas creada exitosamente';
GO
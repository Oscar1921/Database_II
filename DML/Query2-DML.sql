--Usando Base de datos Propia
use Turismo_OERA
go

--Insertar datos a la tabla JSVM.Pais
select * from OERA.Pais
select * from TURISMO_JLLB.JLLB.pais

INSERT INTO OERA.Pais
select
	nombrepais,
	codigoiso as codigoiso,
	GETDATE() as fecha_registro
from TURISMO_JLLB.JLLB.pais

--cargar datos tabla nacionalidad
select *from OERA.Nacionalidad
select * from TURISMO_JLLB.JLLB.nacionalidad

INSERT INTO OERA.Nacionalidad
select
	nomnacionalidad as nom_nacionalidad,
	idpais as idpais,
	GETDATE() AS fecha_registro
from TURISMO_JLLB.JLLB.nacionalidad

--cargar datos a Tabla Region
select * from OERA.Region
select * from TURISMO_JLLB.JLLB.Region

INSERT INTO OERA.Region
select 
	nomregion as nomregion,
	codigoubigeo as codigoubigeo,
	idpais as idpais,
	getdate() as fecha_registro
from TURISMO_JLLB.JLLB.Region

--caegar datos a Tabla Subregion
select * from OERA.Subregion
select * from TURISMO_JLLB.JLLB.Subregion

INSERT INTO OERA.Subregion
select 
	nomsubregion as nomsubregion,
	codigo_ubigeo as codigoubigeo,
	idregion as idregion,
	getdate() as fecha_registro
from TURISMO_JLLB.JLLB.Subregion

--cargar datos a tabla ciudad
select * from OERA.Ciudad
select * from TURISMO_JLLB.JLLB.Ciudad

INSERT INTO OERA.Ciudad
select 
	nomciudad as nomciudad,
	codigo_ubigeo as codigo_ubigeo,
	idsubregion as idsubregion,
	getdate() as fecha_registro
from TURISMO_JLLB.JLLB.Ciudad

--cargar datos a tabla direccion

-- 1. Limpiar la tabla destino y reiniciar el contador Identity
DELETE FROM OERA.Direccion;
DBCC CHECKIDENT ('OERA.Direccion', RESEED, 0);
GO

-- 2. Inserción adaptada a Turismo_OERA.OERA.Direccion
INSERT INTO OERA.Direccion (
    idciudad,
    tipo_calle,
    calle,
    numero,
    referencia,
    codigo_postal,
    latitud,
    longitud,
    altitud,
    fecha_registro
)
SELECT
    d.id_ciudad,
    -- Extraer el tipo de vía (Av., Jr., Psje., etc.) de forma segura
    CASE 
        WHEN CHARINDEX(' ', LTRIM(RTRIM(d.calle))) > 0 
        THEN LEFT(LTRIM(RTRIM(d.calle)), CHARINDEX(' ', LTRIM(RTRIM(d.calle))) - 1)
        ELSE 'Av.' 
    END AS tipo_calle,
    -- Extraer el nombre de la calle
    CASE 
        WHEN CHARINDEX(' ', LTRIM(RTRIM(d.calle))) > 0 
        THEN SUBSTRING(LTRIM(RTRIM(d.calle)), CHARINDEX(' ', LTRIM(RTRIM(d.calle))) + 1, LEN(d.calle))
        ELSE LTRIM(RTRIM(d.calle))
    END AS calle,
    ISNULL(NULLIF(LTRIM(RTRIM(d.numero)), ''), 'S/N') AS numero,
    d.referencia,
    -- Cumplir con la restricción CHK_zip (longitud entre 5 y 10 caracteres)
    CASE 
        WHEN LEN(LTRIM(RTRIM(ISNULL(d.codigo_postal, '')))) BETWEEN 5 AND 10 
        THEN LTRIM(RTRIM(d.codigo_postal))
        ELSE '06001' -- Código postal de respaldo válido
    END AS codigo_postal,
    d.latitud,
    d.longitud,
    d.altitud,
    GETDATE() AS fecha_registro
FROM TURISMOPERU_JLLB.jllb.DIRECCION d
WHERE d.id_direccion != 66
  -- Evitar violaciones de clave foránea FK_direccion_ciudad
  AND EXISTS (
      SELECT 1 
      FROM OERA.Ciudad c 
      WHERE c.idciudad = d.id_ciudad
  );
GO

--cargar datos a tabla Cargo
Select * from RRHH.Cargo
Select * from Turismo_JLLB.RRHH.Cargo

INSERT INTO RRHH.Cargo
Select
	nomcargo,
	descripcion,
	salario_base,
	GETDATE() as fecha_registro
from Turismo_JLLB.RRHH.Cargo

--Tabla Tipo Documento
Select * from RRHH.TipoDocumento
Select * from turismoperu_jllb.jllb.tipo_documento

INSERT INTO RRHH.TipoDocumento
Select
	nombredoc,
	abreviatura,
	GETDATE() as fecha_registro
from turismoperu_jllb.jllb.tipo_documento

--Tabla Tipo Transporte
Select * from Transporte.Tipo_Transporte
Select * from turismoperu_jllb.jllb.tipo_transporte

INSERT INTO Transporte.Tipo_Transporte
Select
	nombre,
	descripcion
from turismoperu_jllb.jllb.tipo_transporte

--Tabla Medio_Pago
Select * from Ventas.Medio_Pago
Select * from turismo_jllb.Ventas.Medio_Pago

INSERT INTO Ventas.Medio_Pago
Select
	nombre_medio,
	tipo,
    comision_porcentaje,
    estado_medio,
    GETDATE() as fecha_registro
from turismo_jllb.Ventas.Medio_Pago

--Tabla Tipo Paquete
Select * from Lugar.Tipo_Paquete
Select * from turismoperu_jllb.jllb.tipo_paquete

INSERT INTO lugar.Tipo_Paquete
Select
	nombre,
	descripcion,
	GETDATE() as fecha_registro
from turismoperu_jllb.jllb.tipo_paquete

--Tabla Tipo Habitacion
Select * from Hospedaje.Tipo_Habitacion
Select * from turismoperu_jllb.jllb.tipo_habitacion

INSERT INTO Hospedaje.Tipo_Habitacion
Select
	nombrehabitacion,
	capacidad_personas,
	descripcion,
	GETDATE() as fecha_registro
from turismoperu_jllb.jllb.tipo_habitacion

--Tabla Tipo Alojamiento
Select * from Hospedaje.Tipo_Alojamiento
Select * from turismoperu_jllb.jllb.tipo_alojamiento

INSERT INTO Hospedaje.Tipo_Alojamiento
Select
	Nombre_Tipo,
	descripcion,
    GETDATE() as fecha_registro,
	icono_url

from turismoperu_jllb.jllb.tipo_alojamiento

--Tabla Categoria Proveedor
Select * from Compras.Categoria_Proveedor
Select * from turismoperu_jllb.jllb.categoria_proveedor

INSERT INTO Compras.Categoria_Proveedor
Select
	nombrecategoriaproveedor,
	descripcion
from turismoperu_jllb.jllb.categoria_proveedor

--Tabla Estado Reserva
Select * from Ventas.Estado_Reserva
Select * from turismoperu_jllb.jllb.estado_reserva

INSERT INTO Ventas.Estado_Reserva
Select
	nombre,
	descripcion,
	GETDATE() as fecha_registro
from turismoperu_jllb.jllb.estado_reserva

--Tabla Lugar Turistico
Select * from lugar.Lugar_turistico
Select * from turismoperu_jllb.jllb.lugar_turistico

delete lugar.Lugar_turistico
dbcc checkident ("lugar.Lugar_turistico", reseed, 0)

INSERT INTO lugar.Lugar_turistico
Select
	nombre,
	descripcion,
	precio_entrada,
	horario_apertura,
	horario_cierre,
	calificacion,
	estado,
	GETDATE() as fecha_registro
from turismoperu_jllb.jllb.lugar_turistico

--Tabla Paquete 

ALTER TABLE LUGAR.PAQUETE
ADD descripcion varchar(MAX) null

Select * from lugar.Paquete
Select * from turismoperu_jllb.jllb.paquete

delete lugar.paquete
dbcc checkident ("lugar.paquete", reseed, 0)

INSERT INTO lugar.Paquete
Select
	nombre as nombre_paquete,
	id_tipo_paquete,
	duracion_dias,
	duracion_noches,
	precio_base,
	precio_por_persona_adicional,
	capacidad_minima,
	capacidad_maxima,
	incluye_hospedaje,
	incluye_transporte,
	incluye_alimentacion,
	incluye_alimentacion,
	estado,
	GETDATE() as fecha_registro,
	descripcion
from turismoperu_jllb.jllb.paquete


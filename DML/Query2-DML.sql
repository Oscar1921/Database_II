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

--Tabla Paquete Lugar
Select * from lugar.Paquete_Lugar
Select * from turismoperu_jllb.jllb.paquete_lugar

INSERT INTO lugar.Paquete_Lugar
Select
	id_paquete,
	id_lugarturistico,
	orden_visita,
	tiempo_visita_horas,
	getdate() as fecha_registro
from turismoperu_jllb.jllb.paquete_lugar

--Tabla Direccion Lugar
Select * from lugar.Direccion_LugarTuristico
Select * from turismoperu_jllb.jllb.direccion_lugarturistico

INSERT INTO lugar.Direccion_LugarTuristico
Select
	id_lugarturistico,
	id_direccion,
	tipo_direccion,
	Punto_Referencia as referencia,
	es_principal,
	GETDATE () as fecha_registro
from turismoperu_jllb.jllb.direccion_lugarturistico

--Tabla RRHH Persona
Select * from rrhh.Persona
Select * from Turismo_JLLB.RRHH.Persona
    -- 1. Corregir el typo 'Inacivo' -> 'Inactivo' en RRHH.Persona
    ALTER TABLE RRHH.Persona DROP CONSTRAINT CHK_estado;
    ALTER TABLE RRHH.Persona ADD CONSTRAINT CHK_estado CHECK (estado IN ('Activo', 'Inactivo'));
    GO

    -- 2. Limpiar en orden hijo -> padre (si ya intentaste insertar proveedores)
    DELETE FROM Compras.Proveedor;
    DELETE FROM RRHH.Persona;
    DBCC CHECKIDENT ('RRHH.Persona', RESEED, 0);
    GO

    -- 3. Primer INSERT con columnas explícitas y control de NULL en razon_social
    INSERT INTO RRHH.Persona (
        tipo_persona,
        nombres,
        apaterno,
        amaterno,
        razon_social,
        nombre_comercial,
        idtipodocumento,
        numero_documento,
        telefono,
        email,
        idnacionalidad,
        estado,
        fecha_registro
    )
    SELECT
        tipo_persona,
        nombres,
        apaterno,
        amaterno,
        ISNULL(NULLIF(LTRIM(RTRIM(razon_social)), ''), LTRIM(RTRIM(CONCAT(nombres, ' ', apaterno, ' ', amaterno)))),
        nombre_comercial,
        id_tipo_documento,
        numero_documento,
        CASE 
            WHEN telefono IS NOT NULL 
                 AND LEN(LTRIM(RTRIM(telefono))) >= 9 
                 AND LTRIM(RTRIM(telefono)) NOT LIKE '%[^0-9]%'
            THEN '(+51)' + LTRIM(RTRIM(telefono))
            ELSE NULL
        END AS telefono,
        email,
        id_nacionalidad,
        CASE WHEN estado LIKE 'Inac%' THEN 'Inactivo' ELSE 'Activo' END,
        GETDATE()
    FROM turismoperu_jllb.jllb.persona
    WHERE id_persona < 104
    ORDER BY id_persona;
    GO

    -- 4. Segundo INSERT aplicando el mismo formato de teléfono y evitando documentos duplicados
    INSERT INTO RRHH.Persona (
        tipo_persona,
        nombres,
        apaterno,
        amaterno,
        razon_social,
        nombre_comercial,
        idtipodocumento,
        numero_documento,
        telefono,
        email,
        idnacionalidad,
        estado,
        fecha_registro
    )
    SELECT
        p.tipo_persona,
        p.nombres,
        p.apaterno,
        p.amaterno,
        ISNULL(NULLIF(LTRIM(RTRIM(p.razon_social)), ''), LTRIM(RTRIM(CONCAT(p.nombres, ' ', p.apaterno, ' ', p.amaterno)))),
        p.nombre_comercial,
        p.idtipodocumento,
        p.numero_documento,
        CASE 
            WHEN p.telefono IS NOT NULL 
                 AND LEN(LTRIM(RTRIM(p.telefono))) >= 9 
                 AND LTRIM(RTRIM(p.telefono)) NOT LIKE '%[^0-9]%'
            THEN '(+51)' + LTRIM(RTRIM(p.telefono))
            WHEN p.telefono IS NOT NULL 
                 AND LEN(LTRIM(RTRIM(p.telefono))) BETWEEN 12 AND 20
                 AND LTRIM(RTRIM(p.telefono)) NOT LIKE '%[^0-9+()]%'
            THEN LTRIM(RTRIM(p.telefono))
            ELSE NULL
        END,
        p.email,
        p.idnacionalidad,
        CASE WHEN p.estado LIKE 'Inac%' THEN 'Inactivo' ELSE 'Activo' END,
        GETDATE()
    FROM turismo_jllb.rrhh.persona p
    WHERE NOT EXISTS (
        SELECT 1 
        FROM RRHH.Persona r 
        WHERE r.idtipodocumento = p.idtipodocumento 
          AND r.numero_documento = p.numero_documento
    );
    GO

--Tabla Proveedor
SELECT * FROM Compras.Proveedor
Select * from Turismo_JLLB.Compras.Proveedor

insert into compras.Proveedor
select
	idpersona,
	cod_proveedor,
	fecha_inicio_relacion,
	fecha_fin_relacion,
	sitio_web,
	requiere_contrato,
	estado_proveedor,
    observaciones,
    idcat_proveedor,
	getdate() as fecha_Registro
from turismo_jllb.Compras.Proveedor

--Tabla Direccion_Proveedor

SELECT * FROM Compras.Direccion_Proveedor
Select * from Turismo_JLLB.Compras.Direccion_Proveedor

ALTER TABLE Compras.Direccion_Proveedor 
DROP CONSTRAINT CHK_tipo_direccion_proveedor;

ALTER TABLE Compras.Direccion_Proveedor 
ADD CONSTRAINT CHK_tipo_direccion_proveedor
CHECK (tipo_direccion IN ('Fiscal', 'Envio', 'Fisica', 'Atencion', 'Correspondencia', 'Pago', 'Sucursal', 'Almacen', 'Operativa'));
GO

INSERT INTO Compras.Direccion_Proveedor
SELECT * FROM TURISMO_JLLB.Compras.Direccion_Proveedor;

-- Tabla Hospedaje Alojamiento
SELECT * from Hospedaje.Alojamiento

insert into Hospedaje.Alojamiento
select
	id_tipoalojamiento,
	nombre,
	Telefono,
	Email as correo,
	Categoria_Estrellas,
	GETDATE() as fecha_registro
from TURISMOPERU_JLLB.jllb.alojamiento

--Tabla Direccion_Alojamiento
SELECT * from Hospedaje.Direccion_Alojamiento
Select * from Turismo_JLLB.Hospedaje.Direccion_Alojamiento


INSERT INTO Hospedaje.Direccion_Alojamiento
select
	id_alojamiento,
	id_direccion,
	tipo_direccion,
	Punto_Referencia as referencia,
	es_principal,
	GETDATE() as fecha_registro
from TURISMOPERU_JLLB.jllb.direccion_alojamiento

--Tabla Direccion_Alojamiento
delete hospedaje.habitacion
dbcc checkident ("hospedaje.habitacion",reseed, 0)

SELECT * from Hospedaje.Habitacion
Select * from Turismo_JLLB.Hospedaje.Habitacion

ALTER TABLE Hospedaje.Habitacion 
DROP CONSTRAINT CHK_estadohabitacion;

ALTER TABLE Hospedaje.Habitacion 
ADD CONSTRAINT CHK_estadohabitacion
CHECK (estado IN ('Disponible', 'Ocupado', 'Mantenimiento', 'Fuera Servicio'));
GO

INSERT INTO Hospedaje.Habitacion (
    idpersona,
    idalojamiento,
    numero_habitacion,
    idtipohabitacion,
    precio_noche,
    estado,
    descripcion,
    fecha_registro
)
SELECT
    id_persona,
    id_alojamiento, 
    numero_habitacion,
    id_tipo_habitacion,
    precio_noche,
    CASE LTRIM(RTRIM(estado))
        WHEN 'Fuera_Servicio' THEN 'Fuera Servicio'
        ELSE LTRIM(RTRIM(estado))
    END,
    descripcion,
    GETDATE()
FROM TURISMOPERU_JLLB.jllb.habitacion
WHERE estado <> 'Fuera_Servicio';

--Tabla Proveedor Alojamiento
SELECT * from Hospedaje.Proveedor_Alojamiento
INSERT INTO Hospedaje.Proveedor_Alojamiento
select
	id_persona,
	id_alojamiento,
	GETDATE() as fecha_registro
from TURISMOPERU_JLLB.jllb.Proveedor_Alojamiento

--Tabla vehiculo
SELECT * from Transporte.Vehiculo
Select * from Turismo_JLLB.Transporte.Vehiculo

INSERT INTO Transporte.Vehiculo
SELECT
    id_proveedor,
    placa,
    marca,
    modelo,
    capacidad_pasajeros,
    año_fabricacion,
    precio_por_km,
    NULL AS precio_dia,
    CASE LTRIM(RTRIM(estado))
        WHEN 'En_servicio'      THEN 'En Servicio'
        WHEN 'En_mantenimiento' THEN 'En Mantenimiento'
        WHEN 'Fuera_servicio'   THEN 'Fuera servicio'
        ELSE LTRIM(RTRIM(estado))
    END AS estado_vehiculo,
    GETDATE() AS fecha_registro
FROM TURISMOPERU_JLLB.jllb.vehiculo;

--Tabla Paquete_Hospedaje
SELECT * from Lugar.Paquete_Hospedaje
select * from Turismo_JLLB.Lugar.Paquete_Hospedaje

INSERT INTO Lugar.Paquete_Hospedaje
select
	idpaquete,
    idproveedor,
    noches,
    precio_noche,
    GETDATE() AS fecha_registro
from Turismo_JLLB.Lugar.Paquete_Hospedaje

--Tabla EMPLEADO
SELECT * from rrhh.Empleado
select * from Turismo_JLLB.RRHH.Empleado

ALTER TABLE RRHH.Empleado
ALTER COLUMN fecha_cese DATE NULL;
GO

INSERT INTO RRHH.empleado
select
	*
from TURISMO_JLLB.RRHH.empleado

--Tabla Direccion_Empleado
SELECT * from rrhh.Direccion_Empleado
select * from Turismo_JLLB.RRHH.Direccion_Empleado

INSERT INTO rrhh.Direccion_Empleado
select
	id_persona,
	id_direccion,
	CASE
        WHEN tipo_direccion = 'Entrega' THEN 'Casa'
        WHEN tipo_direccion = 'Facturacion' THEN 'Trabajo'
        ELSE tipo_direccion
    END AS tipo_direccion,
	es_principal,
	'Activo' as estado_direccion,
	GETDATE() as fecha_registro
from TURISMOPERU_JLLB.jllb.Direccion_Empleado

--Tabla ventas.cliente
SELECT * from ventas.Cliente
SELECT * from TURISMO_JLLB.Ventas.Cliente

INSERT INTO Ventas.Cliente 
SELECT
    idpersona,
    fecha_nacimiento,
    genero,
    preferencias_viaje,
    contacto_emergencia,
    telefono_emergencia,
    observaciones,
    puntos_fidelidad,
    GETDATE() AS fecha_registro, 
    nivel_cliente
FROM TURISMO_JLLB.Ventas.Cliente;

--Tabla direccion cliente
SELECT * from ventas.Direccion_Cliente
INSERT INTO ventas.Direccion_Cliente
select
*,
'Activo' as estado_direccion,
GETDATE() as fecha_registro
from TURISMOPERU_JLLB.jllb.direccion_cliente
where id_persona <> 104

--Tabla reserva
delete ventas.Reserva
dbcc checkident ("ventas.Reserva",reseed, 0)

SELECT * from ventas.Reserva
SELECT * from TURISMOPERU_JLLB.jllb.reserva


INSERT INTO Ventas.Reserva
SELECT
    codigo_reserva,
    id_cliente,
    id_paquete,
    id_empleado,
    id_alojamiento,
    id_habitacion,
    fecha_reserva,
    fecha_inicio,
    fecha_fin,
    numero_personas,
    precio_total,
    id_estado_reserva,
    observaciones,
    GETDATE() AS fecha_registro
FROM TURISMOPERU_JLLB.jllb.reserva
WHERE id_habitacion IN (SELECT idhabitacion FROM Hospedaje.Habitacion);

--Tabla Pago
delete ventas.pago
dbcc checkident ("ventas.pago",reseed, 0)

SELECT * from ventas.Pago
SELECT * from TURISMOPERU_JLLB.jllb.pago

INSERT INTO Ventas.Medio_Pago (nombre_medio, tipo, comision_porcentaje, estado_medio, fecha_registro)
SELECT nombre_medio, tipo, comision_porcentaje, estado_medio, GETDATE()
FROM TURISMO_JLLB.Ventas.Medio_Pago; 

INSERT INTO Ventas.Pago
SELECT
    dest.idreserva, 
    p.id_medio_pago,
    p.monto,
    p.fecha_pago,
    p.numero_operacion,
    p.comprobante,
    p.estado,
    GETDATE() AS fecha_registro
FROM TURISMOPERU_JLLB.jllb.pago p
INNER JOIN TURISMOPERU_JLLB.jllb.reserva orig
    ON p.id_reserva = orig.id_reserva
INNER JOIN Turismo_OERA.Ventas.Reserva dest
    ON orig.codigo_reserva = dest.codigo_reserva
WHERE p.id_reserva < 99
  AND p.id_medio_pago IN (SELECT idmediopago FROM Ventas.Medio_Pago)
ORDER BY p.fecha_pago ASC;

--Tabla Reserva_Transporte
SELECT * from Transporte.Reserva_Transporte
INSERT INTO Transporte.Reserva_Transporte
select
*
from TURISMOPERU_JLLB.jllb.Reserva_Transporte
where id_vehiculo not in (2,3)

--Tabla Reserva Habitacion
SELECT * from Hospedaje.Reserva_Habitacion
INSERT INTO Hospedaje.Reserva_Habitacion 
SELECT
    dest.idreserva, -- Toma el ID real que le tocó en Turismo_OERA
    rh.id_habitacion,
    rh.fecha_checkin,
    rh.fecha_checkout,
    rh.precio_noche,
    GETDATE() AS fecha_registro
FROM TURISMOPERU_JLLB.jllb.reserva_habitacion rh
INNER JOIN TURISMOPERU_JLLB.jllb.reserva orig
    ON rh.id_reserva = orig.id_reserva
INNER JOIN Turismo_OERA.Ventas.Reserva dest
    ON orig.codigo_reserva = dest.codigo_reserva
WHERE rh.id_habitacion IN (SELECT idhabitacion FROM Hospedaje.Habitacion);

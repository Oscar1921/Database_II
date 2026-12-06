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


-- Base de datos para el Banco de Alimentos Solidario
-- Parte IV: Funciones integradas 

use BancoAlimentos_OERA
go

--Consulta 1. Cantidad total de alimentos registrados
select
	COUNT(*) as TotalAlimentosRegistrados,
	SUM(Cantidad) as CantidadTotalUnidades
from OERA.Alimentos
go

--Consulta 2. Promedio de alimentos por empresa
--Detalle por empresa
select
	e.RazonSocial,
	COUNT(a.IdAlimento) as AlimentosRegistrados,
	SUM(a.Cantidad) as CantidadTotal,
	AVG(a.Cantidad) as PromedioCantidad
from OERA.EmpresasDonantes e
inner join OERA.Alimentos a
	on e.IdEmpresa = a.IdEmpresa
group by e.RazonSocial
order by AlimentosRegistrados desc

--Promedio general de alimentos registrados por cada empresa
select
	AVG(CAST(t.TotalAlimentos as decimal(10,2))) as PromedioAlimentosPorEmpresa
from (
	select IdEmpresa, COUNT(*) as TotalAlimentos
	from OERA.Alimentos
	group by IdEmpresa
) t
go

--Consulta 3. Mayor cantidad registrada
select
	MAX(Cantidad) as MayorCantidadRegistrada
from OERA.Alimentos

--Alimento que tiene esa mayor cantidad
select
	Nombre,
	Cantidad,
	UnidadMedida
from OERA.Alimentos
where Cantidad = (select MAX(Cantidad) from OERA.Alimentos)
go

--Consulta 4. Fecha mas reciente de ingreso
select
	MAX(FechaIngreso) as FechaIngresoMasReciente
from OERA.Alimentos
go

--Consulta 5. Complemento con MIN: menor cantidad registrada y primera fecha de ingreso
select
	MIN(Cantidad) as MenorCantidadRegistrada,
	MIN(FechaIngreso) as FechaIngresoMasAntigua
from OERA.Alimentos
go
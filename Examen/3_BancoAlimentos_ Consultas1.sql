-- Base de datos para el Banco de Alimentos Solidario
-- Parte III: Consultas

use BancoAlimentos_OERA
go

--Consulta 1. Mostrar todos los alimentos ordenados por categoria y nombre
select
	c.NombreCategoria as Categoria,
	a.Nombre,
	a.Cantidad,
	a.UnidadMedida,
	a.FechaIngreso,
	a.FechaVencimiento,
	a.Estado
from OERA.Alimentos a
inner join OERA.CategoriaAlimento c
	on a.IdCategoria = c.IdCategoria
order by c.NombreCategoria, a.Nombre
go

--Consulta 2. Mostrar unicamente los 5 alimentos con mayor cantidad
select top 5
	a.Nombre,
	c.NombreCategoria as Categoria,
	a.Cantidad,
	a.UnidadMedida
from OERA.Alimentos a
inner join OERA.CategoriaAlimento c
	on a.IdCategoria = c.IdCategoria
order by a.Cantidad desc
go

--Consulta 3. Mostrar los alimentos cuya fecha de vencimiento sea menor a un mes
select
	a.Nombre,
	a.Cantidad,
	a.UnidadMedida,
	a.FechaVencimiento,
	DATEDIFF(day, GETDATE(), a.FechaVencimiento) as DiasParaVencer
from OERA.Alimentos a
where a.FechaVencimiento >= CAST(GETDATE() as date)
  and a.FechaVencimiento < DATEADD(month, 1, CAST(GETDATE() as date))
order by a.FechaVencimiento
go

--Consulta 4. Mostrar las empresas activas
select
	e.IdEmpresa,
	e.RazonSocial,
	e.RUC,
	e.Telefono,
	e.Correo,
	c.NombreCategoria as CategoriaEmpresa
from OERA.EmpresasDonantes e
inner join OERA.CategoriaEmpresa c
	on e.IdCategoria = c.IdCategoria
where e.Estado = 1
order by e.RazonSocial
go

--Consulta 5. Mostrar las organizaciones de Cajamarca
select
	IdOrganizacion,
	Nombre,
	Distrito,
	Responsable,
	Telefono
from OERA.Organizaciones
where Distrito = 'Cajamarca'
order by Nombre
go
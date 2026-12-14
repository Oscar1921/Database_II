use Turismo_OERA;

SELECT idtipodocumento, nombredoc, abreviatura FROM RRHH.TipoDocumento;
SELECT idnacionalidad, nom_nacionalidad FROM OERA.Nacionalidad;
GO

Select * from RRHH.Persona
where apaterno='Rojas'
insert into RRHH.Persona
values ('N', GETDATE(),'Oscar', 'Rojas', 'Arana', 'Oscar Rojas Arana', null, 1, '61235151', '(+51)960062678', 'oera@demo.com', 142 , 'Activo');

SELECT * FROM RRHH.Persona WHERE numero_documento = '61235151';
GO

Select * from Ventas.Cliente
insert into ventas.Cliente
values (104, '2007-01-07', 'Masculino', null, null, null, null, 2, GETDATE(),'Bronce');

Select * from Ventas.Cliente
where idpersona =104

Select * from RRHH.Empleado
SELECT idcargo, nomcargo, salario_base FROM RRHH.Cargo;
GO

INSERT INTO RRHH.Empleado 
VALUES (
    104,  1,   'EMP-0104', '2026-12-14', NULL,'Indeterminado', 'Activo','Completa', 'General', NULL, null,  null, null, GETDATE())
);
GO

SELECT * FROM RRHH.Empleado WHERE idpersona = 104;
GO

Select * from Compras.Proveedor 

-- 1. Consultar las categorías disponibles para elegir un idcat_proveedor válido
SELECT idcat_proveedor, nomcat_proveedor, despcripcion 
FROM Compras.Categoria_Proveedor;
GO

INSERT INTO Compras.Proveedor 
VALUES (
    104, 'PROV-0104',  '2026-12-14', NULL,  null, 1,  'Activo', 'Proveedor registrado desde Persona Natural',  1 , GETDATE()
);
GO

SELECT * FROM Compras.Proveedor WHERE idpersona = 104;
GO

SELECT * FROM OERA.Direccion
INSERT INTO OERA.Direccion 
VALUES (  552,    'Jr.',    'Atahualpa',     '450', 'A dos cuadras de la Plaza',   '06001',  GETDATE(), NULL,  NULL,  NULL                            
);

SELECT * FROM OERA.Direccion WHERE iddireccion = 66;
GO

SELECT * FROM Ventas.Direccion_Cliente
INSERT INTO Ventas.Direccion_Cliente 
VALUES (
    104,1,'Casa',1,'Activo', GETDATE()
);
GO

SELECT*FROM Ventas.Direccion_Cliente WHERE idpersona = 104;
GO
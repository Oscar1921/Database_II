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




INSERT INTO Compras.Direccion_Proveedor 
VALUES (
    104,  1,'Fiscal',  1,  'Activo' , GETDATE()
);
GO

SELECT * FROM Compras.Direccion_Proveedor WHERE idpersona = 104;
GO

INSERT INTO Ventas.Reserva
VALUES (
    'RES-2026-0001',104,  1,   104, 4, 21, '2026-12-20','2026-12-23', '2026-12-25', 2, 650.00,  1, 'Reserva registrada', GETDATE()
);
GO                 

SELECT * 
FROM Ventas.Reserva 
WHERE codigo_reserva = 'RES-2026-0001';
GO




INSERT INTO Transporte.Reserva_Transporte 
VALUES (
    2,5,'2026-12-20','08:30:00','13:00:00','Plaza de Armas de Cajamarca', 'Complejo Arqueológico Cumbemayo',120.00
);
GO

SELECT rt.*, r.codigo_reserva, v.placa, v.marca, v.modelo
FROM Transporte.Reserva_Transporte rt
INNER JOIN Ventas.Reserva r ON rt.idreserva = r.idreserva
INNER JOIN Transporte.Vehiculo v ON rt.idvehiculo = v.idvehiculo
WHERE rt.idreserva = 2  
  AND rt.idvehiculo = 5       
  AND rt.fecha_servicio = '2026-12-20'; 
GO


select*from Hospedaje.Reserva_Habitacion 
INSERT INTO Hospedaje.Reserva_Habitacion 
VALUES (
    67,38,'2026-12-20','2026-12-23',150.00, GETDATE()
);
GO

SELECT rh.*, r.codigo_reserva, a.nombre AS alojamiento, h.numero_habitacion
FROM Hospedaje.Reserva_Habitacion rh
INNER JOIN Ventas.Reserva r ON rh.idreserva = r.idreserva
INNER JOIN Hospedaje.Habitacion h ON rh.idhabitacion = h.idhabitacion
INNER JOIN Hospedaje.Alojamiento a ON h.idalojamiento = a.idalojamiento
WHERE rh.idreserva = 67
  AND rh.idhabitacion = 38;
GO


SELECT * FROM OERA.Direccion WHERE iddireccion = 57;
GO

UPDATE OERA.Direccion
SET 
    idciudad      = COALESCE((SELECT TOP 1 idciudad FROM OERA.Ciudad WHERE nomciudad = 'Cajamarca'), idciudad),
    tipo_calle    = 'Av.',
    calle         = 'Atahualpa',
    numero        = '1050',
    referencia    = 'Ciudad Universitaria - Universidad Nacional de Cajamarca (UNC)',
    codigo_postal = '06001'
WHERE iddireccion = 57;
GO

SELECT d.*, c.nomciudad 
FROM OERA.Direccion d
INNER JOIN OERA.Ciudad c ON d.idciudad = c.idciudad
WHERE d.iddireccion = 57;
GO

USE Turismo_OERA;
GO




UPDATE p
SET 
    p.monto = 1000.00

FROM Ventas.Pago p
INNER JOIN Ventas.Reserva r ON p.idreserva = r.idreserva
WHERE r.codigo_reserva = 'RES-2026-0031';

GO


SELECT p.idpago, r.codigo_reserva, r.precio_total, p.monto AS adelanto_actualizado, p.estado_pago
FROM Ventas.Pago p
INNER JOIN Ventas.Reserva r ON p.idreserva = r.idreserva
WHERE r.codigo_reserva = 'RES-2026-0031';
GO






UPDATE Ventas.Pago
SET monto = 1000.00
WHERE idpago = (SELECT TOP 1 idpago FROM Ventas.Pago ORDER BY idpago ASC);
GO

SELECT TOP 1 
    p.idpago, 
    p.idreserva, 
    r.codigo_reserva, 
    r.precio_total, 
    p.monto AS monto_actualizado, 
    p.estado_pago
FROM Ventas.Pago p
INNER JOIN Ventas.Reserva r ON p.idreserva = r.idreserva
ORDER BY p.idpago ASC;
GO


USE Turismo_OERA;
GO

-- 1. Consultar qué lugar(es) turístico(s) tienen estado 'Temporalmente Cerrado'
SELECT idlugarturistico, nombre, estado, horario_apertura, horario_cierre
FROM Lugar.Lugar_turistico
WHERE estado = 'Temporalmente Cerrado';
GO

-- 2. Eliminar primero sus registros hijos en Lugar.Direccion_LugarTuristico (evita error de FK)
DELETE FROM Lugar.Direccion_LugarTuristico
WHERE idlugarturistico IN (
    SELECT idlugarturistico 
    FROM Lugar.Lugar_turistico 
    WHERE estado = 'Temporalmente Cerrado'
);

-- 3. Eliminar el lugar turístico de la tabla principal
-- (Los vínculos en Lugar.Paquete_Lugar se eliminan solos porque tienen ON DELETE CASCADE)
DELETE FROM Lugar.Lugar_turistico
WHERE estado = 'Temporalmente Cerrado';
GO

-- 4. Verificar que ya no existan lugares con ese estado
SELECT * 
FROM Lugar.Lugar_turistico 
WHERE estado = 'Temporalmente Cerrado';
GO
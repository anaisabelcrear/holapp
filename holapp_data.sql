-- Vamos a insertar datos en las tablas del módulo informativo

INSERT INTO informativo.pasajeros (tipo_documento,num_doc_pas,nombre1_pas,nombre2_pas,apellido1_pas,apellido2_pas,
telefono_pas,correo_pas,contrasena_pas,tipo_perfil,estado_cuenta,puntos_acumulados) 
	VALUES 
	('CC','1061234567','Carlos','Andrés','Pérez','Gómez','3001234567','carlos.perez@gmail.com','hash_contraseña_1','ESTANDAR','ACTIVO',150),
	('TI','1102345678','María','José','López','Díaz','3152345678','maria.lopez@gmail.com','hash_contraseña_2','ESTUDIANTE','ACTIVO',45),
	('CC','25456789','Luz','Marina','Orozco','Ruiz','3103456789','luz.orozco@hotmail.com','hash_contraseña_3','ADULTO_MAYOR','ACTIVO',500),
	('CC','1061987654','Jorge',NULL,'Ramírez','Soto','3204567890','jorge.ramirez@hotmail.com','hash_contraseña_4','DISCAPACIDAD','ACTIVO',0),
	('PEP','987654321','Ana','Lucía','Rojas',NULL,'3015678901','ana.rojas@gmail.com','hash_contraseña_5','ESTANDAR','INACTIVO',0);


INSERT INTO informativo.paraderos (codigo_paradero,nombre_paradero,direccion_paradero,accesible,latitud,longitud) 
	VALUES 
	('PAR-001','Centro Comercial Campanario','Cra 9 # 24AN-21',TRUE,2.457890,-76.598123),
	('PAR-002','Parque Caldas','Calle 4 # 4-50',FALSE,2.441920,-76.606340),
	('PAR-003','Terminal de Transportes','Transversal 9 # 4-130',TRUE,2.451000,-76.595000),
	('PAR-004','Hospital San José','Cra 6 # 10N-142',TRUE,2.450110,-76.599200),
	('PAR-005','Facultad de Salud Unicauca','Carrera 5 # 13N-36',FALSE,2.443500,-76.604100);


INSERT INTO informativo.rutas (codigo_ruta,nombre_ruta,descripcion_ruta,estado_ruta) 
	VALUES 
	('Ruta1','Campanario - Centro','Ruta principal desde Campanario hasta el Parque Caldas','ACTIVA'),
	('Ruta2','Terminal - Universidad','Conecta la terminal con las facultades de Unicauca','ACTIVA'),
	('Ruta3','La Paz - Chirimía','Ruta que conecta el norte y el sur','ACTIVA'),
	('Ruta4','Sur - Centro','Ruta desde los barrios del sur hasta el centro histórico','SUSPENDIDA'),
	('Ruta5','Circular Occidente','Ruta circular por las comunas de occidente','EN_OBRA');


INSERT INTO informativo.itinerarios (id_ruta,id_paradero,orden_paradero,tiempo_estimado_min) 
	VALUES 
	-- Recorrido de la Ruta 1 (Campanario - Centro)
	(1, 1, 1, 0),   -- Inicia en Campanario (Minuto 0)
	(1, 4, 2, 10),  -- Llega al Hospital San José a los 10 minutos
	(1, 2, 3, 25),  -- Llega al Parque Caldas a los 25 minutos
	
	-- Recorrido de la Ruta 2 (Terminal - Unicauca)
	(2, 3, 1, 0),   -- Inicia en la Terminal
	(2, 5, 2, 15);  -- Llega a la facultad de Electrónica de Unicauca a los 15 minutos


INSERT INTO informativo.tarjetas (uid_nfc, num_serial, saldo_tarjeta, estado_tarjeta, id_pasajero) 
	VALUES 
	('04:A1:B2:C3:D4:E5','1000200030004001',15000.00,'ACTIVA',1),
	('04:F1:E2:D3:C4:B5','1000200030004002',4500.00,'ACTIVA',2),
	('04:11:22:33:44:55','1000200030004003',2000.00,'ACTIVA',3),
	('04:99:88:77:66:55','1000200030004004',0.00,'INACTIVA',4),
	('04:AA:BB:CC:DD:EE','1000200030004005',50000.00,'BLOQUEADA',5);


-- Insertamos datos en las tablas del módulo de atención 

INSERT INTO atencion.administradores (tipo_documento,num_doc_admin,nombre1_admin,nombre2_admin,apellido1_admin,apellido2_admin, 
telefono_admin,correo_admin,contrasena_admin,rol_admin,estado_admin) 
	VALUES 
	('CC','100111222','Ana','Isabel','Velasco','Rosero','3009998877','ana.admin@holapp.com','hash_admin_1','SUPER_ADMIN','ACTIVO'),
	('CC','100333444','Andrés',NULL,'Castaño', 'Gil','3108887766','andres.pqrs@holapp.com','hash_admin_2','AGENTE_PQRS','ACTIVO'),
	('CC','100555666','Diana','Paola','Ríos','Salazar','3207776655','diana.flota@holapp.com','hash_admin_3','OPERADOR_FLOTA','ACTIVO'),
	('CC','100777888','Felipe','Antonio','Guzmán', NULL,'3156665544','felipe.finanzas@holapp.com','hash_admin_4','AUDITOR_FINANCIERO','ACTIVO'),
	('CC','100999000','Marta','Lucía','Pineda','Cruz','3015554433','marta.campo@holapp.com','hash_admin_5','SUPERVISOR_CAMPO','INACTIVO');


INSERT INTO atencion.pqrs (num_radicado,tipo_pqrs,descripcion_pqrs,estado_pqrs,respuesta_pqrs,fecha_hora_respuesta,id_pasajero,id_administrador) 
	VALUES 
	('RAD-2026-001','QUEJA','El conductor de la Ruta 1 no paró en el Hospital San José.','RESUELTO','Pedimos disculpas. Hemos notificado al operador de la flota.', CURRENT_TIMESTAMP, 1, 2),
	('RAD-2026-002','PETICIÓN','Solicito el cambio de mi perfil a tarifa de ESTUDIANTE. Adjunto documentos.','EN_PROCESO', NULL, NULL, 2, 2),
	('RAD-2026-003','RECLAMO','Me cobraron dos veces el pasaje al pasar la tarjeta NFC.','PENDIENTE', NULL, NULL, 3, NULL),
	('RAD-2026-004','SUGERENCIA','Sería bueno que la ruta 2 pase más temprano los domingos.','PENDIENTE', NULL, NULL, 4, NULL),
	('RAD-2026-005','PETICIÓN','Quiero que el bus me deje en la puerta de mi casa, fuera del paradero.','RECHAZADO','Por ley, los vehículos de transporte público solo pueden detenerse en paraderos autorizados.', CURRENT_TIMESTAMP, 5, 3);


-- Insertamos datos en las tablas pertenecientes al módulo operativo

INSERT INTO operativo.conductores (tipo_documento,num_doc_conductor,nombre1_cond,nombre2_cond,apellido1_cond,apellido2_cond,num_licencia, 
telefono_cond,correo_cond,contrasena_cond,estado_cond)
	VALUES 
	('CC','1061111222','Pedro','Pablo','Gómez','Torres','1061111222','3101234567','pedro.gomez@holapp.com','hash_bcrypt_1','ACTIVO'),
	('CC','1061333444','Juan','Carlos','Ruiz',NULL,'1061333444','3204567890', 'juan.ruiz@holapp.com','hash_bcrypt_2','ACTIVO'),
	('CC','1061555666','Luis','Alberto','Muñoz','Silva','1061555666','3157891234','luis.munoz@holapp.com', 'hash_bcrypt_3','SUSPENDIDO'),
	('CE','87654321','Miguel','Ángel','Rojas','Díaz','87654321','3181239876','miguel.rojas@holapp.com','hash_bcrypt_4','INACTIVO'),
	('PEP','98765432','Carlos',NULL,'Salamanca','Peña','98765432','3004561234','carlos.salamanca@holapp.com','hash_bcrypt_5','ACTIVO');


INSERT INTO operativo.buses (placa_bus,num_interno_bus,marca_bus,modelo_bus,anio_bus,capacidad_bus,estado_bus,id_lector_nfc)
	VALUES 
	('SKZ123',101,'Chevrolet','NPR',2018,35,'ACTIVO','NFC-POP-101'),
	('TZA456',102,'JMC','CPR',2021,40,'ACTIVO','NFC-POP-102'),
	('UAQ789',103,'Chevrolet','NHR',2023,45,'ACTIVO','NFC-POP-103'),
	('VBN012',104,'Chevrolet','NKR',2015,30,'MANTENIMIENTO',NULL),
	('WCM345',105,'Scania','K320',2025,40,'ACTIVO','NFC-POP-105');


INSERT INTO operativo.viajes (fecha_viaje,hora_salida,hora_llegada,estado_viaje,id_ruta,id_conductor,id_bus,id_administrador) 
	VALUES 
	('2026-08-10','06:00:00','10:30:00','FINALIZADO',1,3,2,1),
	('2026-08-10','08:15:00',NULL,'EN_CURSO',2,1,5,1),
	('2026-08-11','14:00:00',NULL,'PROGRAMADO',3,5,1,2),
	('2026-08-11','18:30:00','22:45:00','FINALIZADO',1,2,4,1),
	('2026-08-12','09:00:00',NULL,'PROGRAMADO',4,4,3,2);


INSERT INTO operativo.incidencias (tipo_incidencia,descripcion_inc,estado_incidencia,fecha_hora_reporte,fecha_hora_resuelto,id_viaje,id_administrador) 
	VALUES 
    ('FALLA_MECANICA','Falla en el aire acondicionado reportada por los pasajeros.','RESUELTO','2026-08-10 07:30:00-05','2026-08-10 11:00:00-05',1,1),
    ('ACCIDENTE','Retraso de 40 minutos por accidente en la vía principal.','PENDIENTE','2026-08-10 09:10:00-05',NULL,2,2),
    ('OTRO','Lluvia extrema en la ruta, se reduce velocidad por precaución.','PENDIENTE','2026-08-10 09:45:00-05',NULL,2,1),
    ('OTRO','Pasajero indispuesto durante el trayecto, se hizo parada de emergencia.','RESUELTO','2026-08-11 20:15:00-05','2026-08-11 20:45:00-05',4,2),
    ('CIERRE_VIAL','Cierre de la Av. Panamericana en el sector de Campanario.', 'PENDIENTE','2026-08-11 10:00:00-05',NULL,5,1);


-- Insertamos datos en las tablas pertenecientes al módulo recaudo

INSERT INTO recaudo.recargas (monto_recarga,medio_recarga,estado_recarga,id_tarjeta)
	VALUES 
	(10000.00,'EFECTIVO','EXITOSO',1),
	(25000.00,'BILLETERA_DIGITAL','EXITOSO',2),
	(50000.00,'TARJETA_CREDITO','RECHAZADO',3),
	(15000.00,'TRANSFERENCIA_BANCARIA','EXITOSO',4),
	(20000.00,'TARJETA_DEBITO','PENDIENTE',5);


INSERT INTO recaudo.pagos (tarifa_cobrada, medio_pago, estado_pago, id_tarjeta, id_viaje) 
	VALUES 
	(3500.00,'TARJETA_NFC','EXITOSO',2,1),
	(2500.00,'TARJETA_NFC','EXITOSO',3,3),
	(3000.00,'QR','EXITOSO',1,2),
	(2500.00,'TARJETA_BANCARIA','RECHAZADO',5,4),
	(3000.00,'TARJETA_NFC','EXITOSO',4,5);
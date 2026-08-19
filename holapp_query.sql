SELECT * FROM informativo.pasajeros;

SELECT * FROM informativo.tarjetas;

SELECT * FROM informativo.rutas;

SELECT * FROM informativo.paraderos;

SELECT * FROM informativo.itinerarios;

SELECT * FROM atencion.administradores;

SELECT * FROM atencion.pqrs;

SELECT * FROM operativo.conductores;

SELECT * FROM operativo.buses;

SELECT * FROM operativo.viajes;

SELECT * FROM operativo.incidencias;

SELECT * FROM recaudo.recargas;

SELECT * FROM recaudo.pagos;

-- Consulta de 2 tablas con la información completa: pasajeros y tarjetas
SELECT * 
FROM informativo.pasajeros
JOIN informativo.tarjetas
ON pasajeros.id_pasajero = tarjetas.id_pasajero;

-- Consulta de 2 tablas con campos seleccionados: pasajeros y tarjetas
SELECT
p.id_pasajero,
p.nombre1_pas,
p.apellido1_pas,
t.id_tarjeta,
t.num_serial
FROM informativo.pasajeros AS p
INNER JOIN informativo.tarjetas AS t
ON p.id_pasajero = t.id_pasajero;

-- Consulta de 2 tablas: rutas e itinerarios
SELECT 
r.id_ruta,
r.nombre_ruta,
i.id_paradero,
i.orden_paradero,
i.tiempo_estimado_min
FROM informativo.rutas AS r
INNER JOIN informativo.itinerarios AS i
ON r.id_ruta = i.id_ruta
ORDER BY r.id_ruta, i.orden_paradero;

-- Consulta de 3 tablas: rutas, paraderos e itinerarios
SELECT 
r.id_ruta,
r.nombre_ruta,
i.orden_paradero,
p.nombre_paradero,
i.tiempo_estimado_min
FROM informativo.rutas AS r
INNER JOIN informativo.itinerarios AS i
ON r.id_ruta = i.id_ruta
INNER JOIN informativo.paraderos AS p
ON i.id_paradero = p.id_paradero
ORDER BY r.id_ruta, i.orden_paradero;

-- Consulta de 4 tablas: viajes, rutas, conductores y buses
SELECT 
v.id_viaje,
v.fecha_viaje,
v.estado_viaje,
r.nombre_ruta,
c.nombre1_cond,
c.apellido1_cond,
b.num_interno_bus,
b.placa_bus
FROM operativo.viajes AS v
INNER JOIN informativo.rutas AS r
ON v.id_ruta = r.id_ruta
INNER JOIN operativo.conductores AS c
ON v.id_conductor = c.id_conductor 
INNER JOIN operativo.buses AS b
ON v.id_bus = b.id_bus;








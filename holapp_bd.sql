-- Creamos los schemas, uno para los dominios y uno para cada módulo del proyecto

CREATE SCHEMA IF NOT EXISTS hola;

CREATE SCHEMA IF NOT EXISTS informativo;

CREATE SCHEMA IF NOT EXISTS atencion;

CREATE SCHEMA IF NOT EXISTS operativo;

CREATE SCHEMA IF NOT EXISTS recaudo;


-- Eliminamos el schema public

DROP SCHEMA public;


-- Creamos los dominios que vamos a usar en el proyecto

CREATE DOMAIN hola.d_tipo_documento AS VARCHAR(10)
CHECK (VALUE IN ('CC','CE','TI','PASAPORTE','PEP'));

CREATE DOMAIN hola.d_telefono AS VARCHAR(10)
CHECK (VALUE ~ '^[0-9]{10}$');

CREATE DOMAIN hola.d_placa AS VARCHAR(6)
CHECK (VALUE ~ '^[A-Z]{3}[0-9]{3}$'); 

CREATE DOMAIN hola.d_monto AS NUMERIC(10,2)
CHECK (VALUE >= 0.00);

-- Definimos un dominio especial para ingresar valores de latitud y longitud de los paraderos, acotados para Colombia

CREATE DOMAIN hola.d_latitud_col AS NUMERIC(8,6)
CHECK (VALUE BETWEEN -4.5000000 AND 14.000000);

CREATE DOMAIN hola.d_longitud_col AS NUMERIC(9,6)
CHECK (VALUE BETWEEN -82.0000000 AND -66.0000000);

-- Creamos enumeraciones que sirven para cuando una columna solo puede tener un conjunto fijo de valores

-- Para el perfil del pasajero
CREATE TYPE hola.tipo_perfil_enum AS ENUM ('ESTANDAR','ESTUDIANTE','ADULTO_MAYOR','DISCAPACIDAD','INFANTIL');

-- Para cuentas de usuarios (Pasajeros, Conductores, Administradores)
CREATE TYPE hola.estado_cuenta_enum AS ENUM ('ACTIVO', 'INACTIVO', 'SUSPENDIDO', 'BLOQUEADO');

-- Para el estado de las rutas
CREATE TYPE hola.estado_ruta_enum AS ENUM ('ACTIVA','SUSPENDIDA','EN_OBRA');

-- Para el tipo de PQRS
CREATE TYPE hola.tipo_pqrs_enum AS ENUM ('PETICIÓN','QUEJA','RECLAMO','SUGERENCIA');

-- Para el trámite de PQRS e Incidencias
CREATE TYPE hola.estado_gestion_enum AS ENUM ('PENDIENTE','EN_PROCESO','RESUELTO','RECHAZADO');

-- Para los roles de Administrador
CREATE TYPE hola.rol_admin_enum AS ENUM ('SUPER_ADMIN','OPERADOR_FLOTA','AGENTE_PQRS','AUDITOR_FINANCIERO','SUPERVISOR_CAMPO');

-- Para el ciclo de vida del Viaje
CREATE TYPE hola.estado_viaje_enum AS ENUM ('PROGRAMADO','EN_CURSO','FINALIZADO','CANCELADO');

-- Para la operación del Bus
CREATE TYPE hola.estado_bus_enum AS ENUM ('ACTIVO','INACTIVO','MANTENIMIENTO');

-- Para el tipo de incidencia
CREATE TYPE hola.tipo_incidencia_enum AS ENUM ('ACCIDENTE','FALLA_MECANICA','ORDEN_PUBLICO','CIERRE_VIAL','OTRO');

-- Para el estado de las transacciones (Recargas y Pagos)
CREATE TYPE hola.estado_transaccion_enum AS ENUM ('PENDIENTE','EXITOSO','RECHAZADO','REVERTIDO');

-- Para el estado de la tarjeta monedero
CREATE TYPE hola.estado_tarjeta_enum AS ENUM ('ACTIVA','INACTIVA','BLOQUEADA','DAÑADA');

-- Para el medio de pago (entidad Pago)
CREATE TYPE hola.medio_pago_enum AS ENUM ('TARJETA_NFC','QR','TARJETA_BANCARIA','EFECTIVO');

-- Para el medio de recarga (entidad Recarga)
CREATE TYPE hola.medio_recarga_enum AS ENUM ('TRANSFERENCIA_BANCARIA','BILLETERA_DIGITAL','TARJETA_DEBITO','TARJETA_CREDITO','EFECTIVO');


-- Crearemos las tablas para las entidades independientes del módulo 1 (informativo)

CREATE TABLE IF NOT EXISTS informativo.pasajeros (
	id_pasajero INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
	tipo_documento hola.d_tipo_documento NOT NULL,
	num_doc_pas VARCHAR(20) UNIQUE NOT NULL,
	nombre1_pas VARCHAR(30) NOT NULL,
	nombre2_pas VARCHAR(30),
	apellido1_pas VARCHAR(50) NOT NULL,
	apellido2_pas VARCHAR(50),
	telefono_pas hola.d_telefono NOT NULL,
	correo_pas VARCHAR(100) UNIQUE NOT NULL,
	contrasena_pas VARCHAR(255) NOT NULL,
	tipo_perfil hola.tipo_perfil_enum NOT NULL DEFAULT 'ESTANDAR',
	estado_cuenta hola.estado_cuenta_enum NOT NULL DEFAULT 'ACTIVO',
	puntos_acumulados INT DEFAULT 0 CHECK (puntos_acumulados >= 0),
	fecha_hora_registro TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS informativo.paraderos (
    id_paradero INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    codigo_paradero VARCHAR(15) NOT NULL UNIQUE,
	nombre_paradero VARCHAR(100) NOT NULL,
	direccion_paradero VARCHAR(150) NOT NULL,
	accesible BOOLEAN DEFAULT FALSE,
    latitud hola.d_latitud_col NOT NULL,
    longitud hola.d_longitud_col NOT NULL
);

CREATE TABLE IF NOT EXISTS informativo.rutas (
    id_ruta INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    codigo_ruta VARCHAR(10) UNIQUE NOT NULL,
    nombre_ruta VARCHAR(100) NOT NULL,
    descripcion_ruta VARCHAR(255),
    estado_ruta hola.estado_ruta_enum DEFAULT 'ACTIVA'        
);


-- Creamos las tablas de las entidades dependientes del módulo 1 (informativo)

CREATE TABLE IF NOT EXISTS informativo.itinerarios (
    id_itinerario INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    orden_paradero INT NOT NULL CHECK (orden_paradero > 0),
    tiempo_estimado_min INT NOT NULL CHECK (tiempo_estimado_min >= 0),
    id_ruta INT NOT NULL,
    id_paradero INT NOT NULL,

	CONSTRAINT uq_itinerarios_ruta_orden
   	UNIQUE (id_ruta, orden_paradero),

    CONSTRAINT fk_itinerario_ruta FOREIGN KEY (id_ruta) REFERENCES informativo.rutas(id_ruta)
    ON UPDATE CASCADE
    ON DELETE CASCADE,

    CONSTRAINT fk_itinerario_paradero FOREIGN KEY (id_paradero) REFERENCES informativo.paraderos(id_paradero)
    ON UPDATE CASCADE
    ON DELETE RESTRICT
);


CREATE TABLE IF NOT EXISTS informativo.tarjetas (
    id_tarjeta INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    uid_nfc VARCHAR(30) UNIQUE NOT NULL,
	num_serial VARCHAR(16) UNIQUE NOT NULL,
    saldo_tarjeta hola.d_monto DEFAULT 0.00,
    estado_tarjeta hola.estado_tarjeta_enum DEFAULT 'INACTIVA',
    fecha_hora_vinculacion TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    id_pasajero INT NOT NULL,

    CONSTRAINT fk_tarjeta_pasajero FOREIGN KEY (id_pasajero) REFERENCES informativo.pasajeros(id_pasajero)
    ON DELETE RESTRICT
);


-- Creamos las tablas correspondientes al módulo 2 (atencion)

CREATE TABLE IF NOT EXISTS atencion.administradores (
    id_administrador INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    tipo_documento hola.d_tipo_documento NOT NULL,
    num_doc_admin VARCHAR(20) UNIQUE NOT NULL,
    nombre1_admin VARCHAR(30) NOT NULL,
    nombre2_admin VARCHAR(30),
    apellido1_admin VARCHAR(50) NOT NULL,
    apellido2_admin VARCHAR(50),
    telefono_admin hola.d_telefono NOT NULL,
    correo_admin VARCHAR(100) UNIQUE NOT NULL,
    contrasena_admin VARCHAR(255) NOT NULL,
    rol_admin hola.rol_admin_enum NOT NULL,
    estado_admin hola.estado_cuenta_enum DEFAULT 'ACTIVO'
);


CREATE TABLE IF NOT EXISTS atencion.pqrs (
    id_pqrs INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    num_radicado VARCHAR(20) UNIQUE NOT NULL,
    tipo_pqrs hola.tipo_pqrs_enum NOT NULL,
    descripcion_pqrs TEXT NOT NULL,
    estado_pqrs hola.estado_gestion_enum DEFAULT 'PENDIENTE',
    respuesta_pqrs TEXT,
	fecha_hora_radicado TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    fecha_hora_respuesta TIMESTAMP WITH TIME ZONE,
	id_pasajero INT NOT NULL,
    id_administrador INT,

     
    CONSTRAINT fk_pqrs_pasajero FOREIGN KEY (id_pasajero) REFERENCES informativo.pasajeros(id_pasajero)
    ON DELETE RESTRICT,

    CONSTRAINT fk_pqrs_administrador FOREIGN KEY (id_administrador) REFERENCES atencion.administradores(id_administrador)
    ON DELETE RESTRICT
);


-- Creamos las tablas independientes correspondientes al módulo 3 (operativo)

CREATE TABLE IF NOT EXISTS operativo.conductores (
    id_conductor INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    tipo_documento hola.d_tipo_documento NOT NULL,
    num_doc_conductor VARCHAR(20) UNIQUE NOT NULL,
    nombre1_cond VARCHAR(30) NOT NULL,
    nombre2_cond VARCHAR(30),
    apellido1_cond VARCHAR(50) NOT NULL,
    apellido2_cond VARCHAR(50),
	num_licencia VARCHAR(15) UNIQUE NOT NULL,
    telefono_cond hola.d_telefono NOT NULL,
    correo_cond VARCHAR(100) UNIQUE NOT NULL,
    contrasena_cond VARCHAR(255) NOT NULL,
    estado_cond hola.estado_cuenta_enum DEFAULT 'ACTIVO' 
);


CREATE TABLE IF NOT EXISTS operativo.buses (
    id_bus INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    placa_bus hola.d_placa UNIQUE NOT NULL,
	num_interno_bus INT UNIQUE NOT NULL,
    marca_bus VARCHAR(50) NOT NULL,
	modelo_bus VARCHAR(50) NOT NULL,
	anio_bus SMALLINT NOT NULL,
	capacidad_bus SMALLINT NOT NULL CHECK (capacidad_bus >0),
    estado_bus hola.estado_bus_enum DEFAULT 'ACTIVO',
	id_lector_nfc VARCHAR(50) UNIQUE 
);


-- Creamos las tablas dependientes del módulo 3 (operativo)

CREATE TABLE IF NOT EXISTS operativo.viajes (
    id_viaje INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    fecha_viaje DATE NOT NULL,
    hora_salida TIME NOT NULL,
    hora_llegada TIME,
    estado_viaje hola.estado_viaje_enum DEFAULT 'PROGRAMADO',
	id_ruta INT NOT NULL,
    id_conductor INT NOT NULL,
    id_bus INT NOT NULL,
	id_administrador INT NOT NULL,

    CONSTRAINT fk_viaje_ruta FOREIGN KEY (id_ruta) REFERENCES informativo.rutas(id_ruta)
        ON DELETE RESTRICT,

    CONSTRAINT fk_viaje_conductor FOREIGN KEY (id_conductor) REFERENCES operativo.conductores(id_conductor)
		ON DELETE RESTRICT,

    CONSTRAINT fk_viaje_bus FOREIGN KEY (id_bus) REFERENCES operativo.buses(id_bus)
        ON DELETE RESTRICT,

	CONSTRAINT fk_viaje_administrador FOREIGN KEY (id_administrador) REFERENCES atencion.administradores (id_administrador)
	ON DELETE RESTRICT
);


CREATE TABLE IF NOT EXISTS operativo.incidencias (
    id_incidencia INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    tipo_incidencia hola.tipo_incidencia_enum NOT NULL,
    descripcion_inc TEXT NOT NULL,
    estado_incidencia hola.estado_gestion_enum DEFAULT 'PENDIENTE',
    fecha_hora_reporte TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
	fecha_hora_resuelto TIMESTAMP WITH TIME ZONE,
    id_viaje INT NOT NULL,
    id_administrador INT,

    CONSTRAINT fk_incidencia_viaje FOREIGN KEY (id_viaje) REFERENCES operativo.viajes(id_viaje)
    ON DELETE RESTRICT,

    CONSTRAINT fk_incidencia_administrador FOREIGN KEY (id_administrador) REFERENCES atencion.administradores(id_administrador)
    ON DELETE RESTRICT
);


-- Creamos las tablas pertenecientes al módulo 4 (recaudo)

CREATE TABLE IF NOT EXISTS recaudo.recargas (
    id_recarga INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    monto_recarga hola.d_monto NOT NULL CHECK (monto_recarga > 0),
    medio_recarga hola.medio_recarga_enum NOT NULL,
    estado_recarga hola.estado_transaccion_enum DEFAULT 'PENDIENTE',
    fecha_hora_recarga TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
	id_tarjeta INT NOT NULL,
   
    CONSTRAINT fk_recarga_tarjeta FOREIGN KEY (id_tarjeta) REFERENCES informativo.tarjetas(id_tarjeta)
	ON DELETE RESTRICT     
);

CREATE TABLE IF NOT EXISTS recaudo.pagos (
    id_pago INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
	tarifa_cobrada hola.d_monto NOT NULL CHECK (tarifa_cobrada > 0),
    medio_pago hola.medio_pago_enum NOT NULL,
    estado_pago hola.estado_transaccion_enum DEFAULT 'PENDIENTE',
    fecha_hora_pago TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
	id_tarjeta INT NOT NULL,
    id_viaje INT NOT NULL, 
	
    CONSTRAINT fk_pago_tarjeta FOREIGN KEY (id_tarjeta) REFERENCES informativo.tarjetas(id_tarjeta)
    ON DELETE RESTRICT,

    CONSTRAINT fk_pago_viaje FOREIGN KEY (id_viaje) REFERENCES operativo.viajes(id_viaje)
    ON DELETE RESTRICT
);

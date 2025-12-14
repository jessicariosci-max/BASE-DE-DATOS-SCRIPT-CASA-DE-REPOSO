-- Crear la base de datos
CREATE DATABASE CasaReposo;
GO
--Usar la base de datos
USE CasaReposo;
GO

-- 1. Habitaciones
CREATE TABLE Habitaciones (
    id_habitacion INT PRIMARY KEY,
    numero_habitacion VARCHAR(10),
    tipo VARCHAR(20) CHECK (tipo IN('INDIVIDUAL','COMPARTIDA')),
    capacidad INT,
    estado VARCHAR(20) CHECK (estado IN('DISPONIBLE','OCUPADA','MANTENIMIENTO'))
);
GO


--2. Actividades
CREATE TABLE Actividades(
	id_actividad INT PRIMARY KEY,
	nombre VARCHAR(50),
	horario DATE
);
GO


-- 3. Dietas
CREATE TABLE Dietas (
	id_dieta INT PRIMARY KEY,
	contenido TEXT,
	horario TEXT,
);
GO

-- 4. Residentes
CREATE TABLE Residentes (
    id_residente INT PRIMARY KEY,
    nombre VARCHAR(100),
    apellido VARCHAR(100),
    fecha_nacimiento DATE,
    sexo VARCHAR(5) CHECK (sexo IN('M','F')),
    estado_salud TEXT,
    id_habitacion INT,
	id_actividad INT,
	id_dieta INT,
    fecha_ingreso DATE,
	
    FOREIGN KEY (id_habitacion) REFERENCES Habitaciones(id_habitacion),
	FOREIGN KEY (id_actividad) REFERENCES Actividades(id_actividad),
	FOREIGN KEY (id_dieta) REFERENCES Dietas(id_dieta)
);
GO

-- 5. Familiares
CREATE TABLE Familiares (
    id_familiar INT PRIMARY KEY,
    nombre VARCHAR(100),
    apellido VARCHAR(100),
    telefono VARCHAR(20),
    direccion VARCHAR(200),
    relacion VARCHAR(50),
    id_residente INT,
    FOREIGN KEY (id_residente) REFERENCES Residentes(id_residente)
);
GO

--6 Cargos

CREATE TABLE Cargos(
	id_cargo INT PRIMARY KEY,
	nombre VARCHAR(50)
);

-- 7. Personal
CREATE TABLE Personal (
    id_personal INT PRIMARY KEY,
    nombre VARCHAR(100),
    apellido VARCHAR(100),
    id_cargo INT,
    telefono VARCHAR(20),
    turno VARCHAR(15) CHECK (turno IN('DIA','NOCHE','MIXTO')),
	FOREIGN KEY (id_cargo) REFERENCES Cargos(id_cargo)

);
GO

-- 8. Medicamentos
CREATE TABLE Medicamentos (
    id_medicamento INT PRIMARY KEY,
    nombre VARCHAR(100),
    descripcion VARCHAR(200),
    dosis VARCHAR(100)
);
GO

-- 9. Tratamientos
CREATE TABLE Tratamientos (
    id_tratamiento INT PRIMARY KEY,
    id_residente INT,
    id_medicamento INT,
    id_medico INT,
    fecha_inicio DATE,
    fecha_fin DATE,
    observaciones TEXT,
    FOREIGN KEY (id_residente) REFERENCES Residentes(id_residente),
    FOREIGN KEY (id_medicamento) REFERENCES Medicamentos(id_medicamento),
    FOREIGN KEY (id_medico) REFERENCES Personal(id_personal)
);
GO

-- 10. Visitas
CREATE TABLE Visitas (
    id_visita INT PRIMARY KEY,
    id_residente INT,
    id_familiar INT,
    fecha_visita DATE,
    observaciones TEXT,
    FOREIGN KEY (id_residente) REFERENCES Residentes(id_residente),
    FOREIGN KEY (id_familiar) REFERENCES Familiares(id_familiar)
);
GO


--11. Proveedores
CREATE TABLE Proveedores(
	id_proveedor INT PRIMARY KEY,
	nombre VARCHAR(50),
	ruc VARCHAR(11),
	numero VARCHAR(11)
);
GO

--12. Insumos
CREATE TABLE Insumos(
	id_insumo INT PRIMARY KEY,
	nombre VARCHAR(50),
	id_proveedor INT,
	fecha_recepcion DATE,
	cantidad INT,
	FOREIGN KEY(id_proveedor) REFERENCES Proveedores(id_proveedor)
);
GO

--13. Pedidos
CREATE TABLE Pedidos(
	id_pedido INT PRIMARY KEY,
	id_proveedor INT,
	id_personal INT,
	fecha_pedido INT,
	FOREIGN KEY (id_proveedor) REFERENCES Proveedores(id_proveedor),
	FOREIGN KEY (id_personal) REFERENCES Personal(id_personal)

);
GO

--14. DetallePedido
CREATE TABLE DetallePedido(
	id_detallepedido INT PRIMARY KEY,
	id_pedido INT,
	id_insumo INT,
	cantidad INT
	FOREIGN KEY (id_pedido) REFERENCES Pedidos(id_pedido),
	FOREIGN KEY (id_insumo) REFERENCES Insumos(id_insumo)
);
GO

--15.
CREATE TABLE citas ( 
    id_citas INT PRIMARY KEY,
    horario DATETIME,
    id_residente  INT,
    id_personal  INT,
    FOREIGN KEY (id_residente) REFERENCES Residentes (id_residente),
    FOREIGN KEY (id_personal) REFERENCES Personal (id_personal)
);


ALTER TABLE citas
ADD id_habitacion INT ;

CREATE TABLE altas (
id_altas INT PRIMARY KEY,
id_residente INT,
fecha DATETIME,
FOREIGN KEY (id_residente) REFERENCES Residentes (id_residente)
)



DROP TABLE altas;






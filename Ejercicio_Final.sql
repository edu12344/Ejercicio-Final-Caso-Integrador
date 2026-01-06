
DROP TABLE IF EXISTS Inventario, Medicamento, Diagnostico, citas, Medico, Paciente, Sala, Especialidad CASCADE;

CREATE TABLE Especialidad (
    id_especialidad SERIAL PRIMARY KEY,
    nombre VARCHAR(80) NOT NULL UNIQUE
);

CREATE TABLE Sala (
    id_sala SERIAL PRIMARY KEY,
    numero_sala VARCHAR(10) NOT NULL UNIQUE,
    capacidad INT,
    tipo VARCHAR(50)
);

CREATE TABLE Medico (
    id_medico SERIAL PRIMARY KEY,
    fk_especialidad INT REFERENCES Especialidad(id_especialidad),
    fk_sala INT REFERENCES Sala(id_sala),
    nombre VARCHAR(100),
    cedula VARCHAR(20) UNIQUE,
    estado VARCHAR(20)
);

CREATE TABLE Paciente (
    id_paciente SERIAL PRIMARY KEY,
    nombre VARCHAR(100),
    fecha_nacimiento DATE,
    tipo_sangre VARCHAR(3)
);

CREATE TABLE citas (
    id_cita SERIAL PRIMARY KEY,
    fk_medico INT REFERENCES Medico(id_medico),
    fk_paciente INT REFERENCES Paciente(id_paciente),
    fecha DATE NOT NULL,
    motivo VARCHAR(255),
    costo INT
);

CREATE TABLE Diagnostico (
    id_diagnostico SERIAL PRIMARY KEY,
    fk_cita INT REFERENCES citas(id_cita),
    observaciones TEXT,
    receta VARCHAR(255)
);

CREATE TABLE Medicamento (
    id_medicamento SERIAL PRIMARY KEY,
    nombre VARCHAR(100),
    formula VARCHAR(100),
    precio_unitario DECIMAL(10,2)
);

CREATE TABLE Inventario (
    id_lote SERIAL PRIMARY KEY,
    fk_medicamento INT REFERENCES Medicamento(id_medicamento),
    cantidad INT,
    fecha_caducidad DATE
);


-- 10 Especialidades
INSERT INTO Especialidad (nombre) VALUES 
('Cardiología'), ('Pediatría'), ('Ginecología'), ('Neurología'), ('Oncología'),
('Dermatología'), ('Oftalmología'), ('Urgencias'), ('Psiquiatría'), ('Traumatología');

-- 10 Salas
INSERT INTO Sala (numero_sala, capacidad, tipo) VALUES 
('S-101', 1, 'Consultorio'), ('S-102', 1, 'Consultorio'), ('S-201', 2, 'Quirófano'),
('S-202', 1, 'Quirófano'), ('S-001', 10, 'Urgencias'), ('S-301', 5, 'Reposo'),
('S-302', 5, 'Reposo'), ('S-103', 1, 'Consultorio'), ('S-104', 1, 'Consultorio'), ('S-105', 1, 'Consultorio');

-- 15 Médicos
INSERT INTO Medico (fk_especialidad, fk_sala, nombre, cedula, estado)
SELECT (random()*9)::int + 1, (random()*9)::int + 1, 'Dr. ' || g, 'CED-' || (100+g), 'ACTIVO' 
FROM generate_series(1,15) g;

-- 25 Pacientes
INSERT INTO Paciente (nombre, fecha_nacimiento, tipo_sangre)
SELECT 'Paciente ' || g, '1980-01-01'::date + (g || ' months')::interval, 'O+' 
FROM generate_series(1,25) g;

-- 30 Citas
INSERT INTO citas (fk_medico, fk_paciente, fecha, motivo, costo)
SELECT (random()*14)::int + 1, (random()*24)::int + 1, CURRENT_DATE - (g || ' days')::interval, 'Consulta General ' || g, (random()*1000)::int + 300 
FROM generate_series(1,30) g;

-- 20 Diagnósticos
INSERT INTO Diagnostico (fk_cita, observaciones, receta)
SELECT g, 'Observaciones clínicas del caso ' || g, 'Tratamiento ' || g 
FROM generate_series(1,20) g;

-- 10 Medicamentos
INSERT INTO Medicamento (nombre, formula, precio_unitario)
SELECT 'Medicamento ' || g, 'Formula-X' || g, (random()*400 + 50)::decimal(10,2)
FROM generate_series(1,10) g;

-- 10 Lotes en Inventario
INSERT INTO Inventario (fk_medicamento, cantidad, fecha_caducidad)
SELECT (random()*9)::int + 1, (random()*100)::int + 10, '2027-12-31' 
FROM generate_series(1,10) g;
-- EJERCICIO 1: Crear la tabla ParaiZooHuesped con las siguientes columnas:

DROP TABLE IF EXISTS ParaiZooHuesped;

CREATE TABLE ParaiZooHuesped (
    id                   INTEGER PRIMARY KEY AUTOINCREMENT,
    tipo_animal          TEXT    NOT NULL,                       -- caballo, conejo, hipopótamo...
    nombre               TEXT    NOT NULL,
    sexo                 TEXT    NOT NULL CHECK (sexo IN ('Macho', 'Hembra')),
    fecha_nacimiento     TEXT,                                   -- formato 'AAAA-MM-DD'
    especie              TEXT    NOT NULL CHECK (especie IN ('Carnívoro', 'Herbívoro')),
    fecha_incorporacion  TEXT    NOT NULL DEFAULT (DATE('now')), -- formato 'AAAA-MM-DD'
    kg_comida_diaria     REAL    CHECK (kg_comida_diaria >= 0),
    jaula                INTEGER NOT NULL,
    peso_llegada         REAL    CHECK (peso_llegada > 0)        -- en kilos
);


-- EJERCICIO 2 - Inserción de Parches

INSERT INTO ParaiZooHuesped
    (tipo_animal, nombre, sexo, fecha_nacimiento, especie,
     fecha_incorporacion, kg_comida_diaria, jaula, peso_llegada)
VALUES
    ('Conejo', 'Parches', 'Macho', '2017-09-20', 'Herbívoro',
     '2019-09-13', 0.25, 24, 1.5);


-- EJERCICIO 3 - Inserción de Spirit y Perla

INSERT INTO ParaiZooHuesped
    (tipo_animal, nombre, sexo, fecha_nacimiento, especie,
     fecha_incorporacion, kg_comida_diaria, jaula, peso_llegada)
VALUES
    ('Caballo', 'Spirit', 'Macho',  '2009-08-07', 'Herbívoro',
     '2019-10-02', 3,   15, 230),
    ('Pava',    'Perla',  'Hembra', '2018-09-21', 'Herbívoro',
     '2019-10-02', 0.5, 23, 42);


-- EJERCICIO 4 - Inserción de Fresa (edad desconocida -> fecha_nacimiento NULL)

INSERT INTO ParaiZooHuesped
    (tipo_animal, nombre, sexo, fecha_nacimiento, especie,
     fecha_incorporacion, kg_comida_diaria, jaula, peso_llegada)
VALUES
    ('Tigre', 'Fresa', 'Hembra', NULL, 'Carnívoro',
     '2019-11-20', 4, 31, 42);


-- EJERCICIO 5 - Inserción de Nilo (edad desconocida -> fecha_nacimiento NULL)

INSERT INTO ParaiZooHuesped
    (tipo_animal, nombre, sexo, fecha_nacimiento, especie,
     fecha_incorporacion, kg_comida_diaria, jaula, peso_llegada)
VALUES
    ('Cocodrilo', 'Nilo', 'Macho', NULL, 'Carnívoro',
     '2019-12-12', 5, 47, 44);

SELECT * FROM ParaiZooHuesped;

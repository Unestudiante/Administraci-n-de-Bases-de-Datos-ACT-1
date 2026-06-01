USE [AkirasBoutiques];
GO

-- 2. Creación de la tabla Sucursales
CREATE TABLE Sucursales (
    Num_Sucursal INT PRIMARY KEY,
    Nombre_Sucursal VARCHAR(100) NOT NULL,
    Encargado VARCHAR(100) NOT NULL,
    Direccion VARCHAR(200) NOT NULL,
    Telefono VARCHAR(20) NOT NULL,
    Ciudad VARCHAR(50) NOT NULL,
    Estado VARCHAR(50) NOT NULL
);
GO

-- 3. Creación de la tabla Empleados
CREATE TABLE Empleados (
    Id_Empleado INT IDENTITY(1,1) PRIMARY KEY,
    Nombre VARCHAR(100) NOT NULL,
    Direccion VARCHAR(200) NOT NULL,
    Telefono VARCHAR(20) NOT NULL,
    Edad INT NOT NULL,
    Num_Sucursal INT NOT NULL,
    Correo VARCHAR(100) NOT NULL,
    Contrasena VARCHAR(50) NOT NULL,
    FOREIGN KEY (Num_Sucursal) REFERENCES Sucursales(Num_Sucursal)
);
GO

-- 4. Inserción de datos de las Sucursales
INSERT INTO Sucursales (Num_Sucursal, Nombre_Sucursal, Encargado, Direccion, Telefono, Ciudad, Estado)
VALUES 
(1, 'Akira’s Boutique: Las Mercedes', 'Sonia Alejandra Fernández Moreno', 'Calle Roble #507 Fracc. Las Mercedes', '444 783 1225', 'San Luis Potosí', 'San Luis Potosí'),
(2, 'Akira’s Boutique: Obraje', 'Fernando Calderón Ayala', 'Calle Dr. Jesús Díaz de León #438 col. Obraje', '449 378 0921', 'Aguascalientes', 'Aguascalientes'),
(3, 'Akira’s Boutique: Galerías Mazatlán', 'Daniela Fernanda Díaz Ordaz', 'Av. de la Marina #6204, Marina, local 35', '669 293 2059', 'Mazatlán', 'Sinaloa'),
(4, 'Akira’s Boutique: Zapopan', 'Mario Alberto Jiménez Salcido', 'Av. Manuel J. Clouthier 525 col. Benito Juárez', '333 784 1230', 'Zapopan', 'Jalisco'),
(5, 'Akira´s Boutique: Melchor', 'Yesenia Guadalupe Campos Rojo', 'Av. Melchor Ocampo #2528 Zona Centro', '614 390 6721', 'Chihuahua', 'Chihuahua'),
(6, 'Akira’s Boutique: Constitución', 'Tamara Alejandra Bernal Ramos', 'Calle Constitución #106 Zona Centro', '618 196 2954', 'Durango', 'Durango'),
(7, 'Akira’s Boutique: Centro', 'Samuel Enrique Barrios Enciso', 'Av. Hidalgo #338 Zacatecas Centro', '492 930 1250', 'Zacatecas', 'Zacatecas');
GO

-- 5. Inserción de datos de Empleados (42 registros, incluyendo encargados)
INSERT INTO Empleados (Nombre, Direccion, Telefono, Edad, Num_Sucursal, Correo, Contrasena)
VALUES
-- Sucursal 1 
('Sonia Alejandra Fernández Moreno', 'Calle Roble #507', '4447831225', 32, 1, 'sonia.fernandez@akiras.com', 'Pass123!'),
('Luis Miguel Torres', 'Av. Central #101', '4441234567', 25, 1, 'luis.torres@akiras.com', 'Emp001!'),
('Ana Karen Rosas', 'Privada Luna #22', '4447654321', 28, 1, 'ana.rosas@akiras.com', 'Emp002!'),
('Carlos Mendoza', 'Calle Sol #333', '4449876543', 22, 1, 'carlos.mendoza@akiras.com', 'Emp003!'),
('Diana Patricia Ruiz', 'Blvd. Estrella #44', '4441112233', 29, 1, 'diana.ruiz@akiras.com', 'Emp004!'),
('Roberto Gómez', 'Calle Nube #55', '4443334455', 26, 1, 'roberto.gomez@akiras.com', 'Emp005!'),

-- Sucursal 2 
('Fernando Calderón Ayala', 'Calle Dr. Jesús Díaz de León #438', '4493780921', 35, 2, 'fernando.calderon@akiras.com', 'Pass123!'),
('María José López', 'Av. Madero #202', '4491234567', 24, 2, 'maria.lopez@akiras.com', 'Emp006!'),
('Pedro Infante', 'Calle Victoria #303', '4497654321', 30, 2, 'pedro.infante@akiras.com', 'Emp007!'),
('Sofía Vergara', 'Blvd. Colosio #404', '4499876543', 27, 2, 'sofia.vergara@akiras.com', 'Emp008!'),
('Jorge Negrete', 'Calle Alameda #505', '4491112233', 31, 2, 'jorge.negrete@akiras.com', 'Emp009!'),
('Lucía Méndez', 'Av. Universidad #606', '4493334455', 23, 2, 'lucia.mendez@akiras.com', 'Emp010!'),

-- Sucursal 3 
('Daniela Fernanda Díaz Ordaz', 'Av. de la Marina #6204', '6692932059', 31, 3, 'daniela.diaz@akiras.com', 'Pass123!'),
('Raúl Araiza', 'Malecon #101', '6691234567', 28, 3, 'raul.araiza@akiras.com', 'Emp011!'),
('Verónica Castro', 'Zona Dorada #202', '6697654321', 26, 3, 'veronica.castro@akiras.com', 'Emp012!'),
('Eugenio Derbez', 'Centro #303', '6699876543', 34, 3, 'eugenio.derbez@akiras.com', 'Emp013!'),
('Thalía Sodi', 'Playa Sur #404', '6691112233', 25, 3, 'thalia.sodi@akiras.com', 'Emp014!'),
('Diego Luna', 'Olas Altas #505', '6693334455', 29, 3, 'diego.luna@akiras.com', 'Emp015!'),

-- Sucursal 4 
('Mario Alberto Jiménez Salcido', 'Av. Manuel J. Clouthier 525', '3337841230', 33, 4, 'mario.jimenez@akiras.com', 'Pass123!'),
('Salma Hayek', 'Providencia #11', '3331234567', 27, 4, 'salma.hayek@akiras.com', 'Emp016!'),
('Gael García', 'Chapultepec #22', '3337654321', 30, 4, 'gael.garcia@akiras.com', 'Emp017!'),
('Kate del Castillo', 'Andares #33', '3339876543', 29, 4, 'kate.castillo@akiras.com', 'Emp018!'),
('Vicente Fernández', 'Tlaquepaque #44', '3331112233', 32, 4, 'vicente.fernandez@akiras.com', 'Emp019!'),
('Danna Paola', 'Puerta de Hierro #55', '3333334455', 22, 4, 'danna.paola@akiras.com', 'Emp020!'),

-- Sucursal 5 
('Yesenia Guadalupe Campos Rojo', 'Av. Melchor Ocampo #2528', '6143906721', 30, 5, 'yesenia.campos@akiras.com', 'Pass123!'),
('Omar Chaparro', 'Periférico #123', '6141234567', 31, 5, 'omar.chaparro@akiras.com', 'Emp021!'),
('Aracely Arámbula', 'Centro #456', '6147654321', 28, 5, 'aracely.arambula@akiras.com', 'Emp022!'),
('Consuelo Duval', 'Juárez #789', '6149876543', 35, 5, 'consuelo.duval@akiras.com', 'Emp023!'),
('Adrián Uribe', 'Zarco #101', '6141112233', 29, 5, 'adrian.uribe@akiras.com', 'Emp024!'),
('Belinda Peregrín', 'Cantera #202', '6143334455', 24, 5, 'belinda.peregrin@akiras.com', 'Emp025!'),

-- Sucursal 6 
('Tamara Alejandra Bernal Ramos', 'Calle Constitución #106', '6181962954', 29, 6, 'tamara.bernal@akiras.com', 'Pass123!'),
('Jaime Camil', '20 de Noviembre #111', '6181234567', 33, 6, 'jaime.camil@akiras.com', 'Emp026!'),
('Ludwika Paleta', 'Felipe Pescador #222', '6187654321', 27, 6, 'ludwika.paleta@akiras.com', 'Emp027!'),
('Alfonso Herrera', 'Barrio del Calvario #333', '6189876543', 26, 6, 'alfonso.herrera@akiras.com', 'Emp028!'),
('Maite Perroni', 'Las Moreras #444', '6181112233', 25, 6, 'maite.perroni@akiras.com', 'Emp029!'),
('Christian Chávez', 'Analco #555', '6183334455', 28, 6, 'christian.chavez@akiras.com', 'Emp030!'),

-- Sucursal 7 
('Samuel Enrique Barrios Enciso', 'Av. Hidalgo #338', '4929301250', 34, 7, 'samuel.barrios@akiras.com', 'Pass123!'),
('Anahí Puente', 'Bufa #10', '4921234567', 26, 7, 'anahi.puente@akiras.com', 'Emp031!'),
('Dulce María', 'Mina #20', '4927654321', 27, 7, 'dulce.maria@akiras.com', 'Emp032!'),
('Christopher Uckermann', 'Catedral #30', '4929876543', 29, 7, 'christopher.uck@akiras.com', 'Emp033!'),
('Angelique Boyer', 'Teleférico #40', '4921112233', 25, 7, 'angelique.boyer@akiras.com', 'Emp034!'),
('Sebastián Rulli', 'Plaza de Armas #50', '4923334455', 32, 7, 'sebastian.rulli@akiras.com', 'Emp035!');
GO
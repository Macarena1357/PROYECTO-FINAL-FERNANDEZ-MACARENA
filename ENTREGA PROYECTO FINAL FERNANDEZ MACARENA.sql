CREATE SCHEMA Hotel;
USE Hotel;

CREATE TABLE huesped (
  id_huesped INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
  nombre VARCHAR(50) NOT NULL,
  apellido VARCHAR(50) NOT NULL,
  telefono VARCHAR(50),
  email VARCHAR(50) NOT NULL,
  nacionalidad VARCHAR(50),
  pasaporte VARCHAR(50) NOT NULL
);

INSERT INTO huesped (nombre, apellido, telefono, email, nacionalidad, pasaporte) VALUES
('Kippy', 'Ellar', '362-612-3257', 'kellar0@lulu.com', 'Czech Republic', 'CCRTIT2TBTL'),
('Cherilyn', 'Carson', '412-704-6345', 'ccarson1@mit.edu', 'China', 'GENODEF1GLU'),
('Tristan', 'Rowly', '548-767-7655', 'trowly2@chronoengine.com', 'Bulgaria', 'GENODEF1M07'),
('Winny', 'Ivain', '155-980-9506', 'wivain3@so-net.ne.jp', 'Vietnam', 'MELIDEH1XXX'),
('Teddie', 'Lochet', '311-179-1079', 'tlochet4@cbc.ca', 'Mayotte', 'RZTIAT22268'),
('Corine', 'Cran', '222-218-4005', 'ccran5@techcrunch.com', 'China', 'SVRNUS33'),
('Dennis', 'Flecknell', '470-693-9673', 'dflecknell6@chron.com', 'Uruguay', 'ICRAITRRFZ0'),
('Aundrea', 'Goscar', '581-166-8665', 'agoscar7@nyu.edu', 'Thailand', 'GENODEF1LRU'),
('Yolande', 'Spadari', '783-789-6217', 'yspadari8@ft.com', 'China', 'SPWTAT21XXX'),
('Malachi', 'Bousler', '710-658-5331', 'mbousler9@msn.com', 'Sweden', 'CEPANL2AXXX'),
('Arthur', 'Sweett', '564-682-4512', 'asweetta@rediff.com', 'Venezuela', 'BAPPIT21193'),
('Russell', 'Beneteau', '827-790-1037', 'rbeneteaub@wsj.com', 'Denmark', 'CITIUS33'),
('Juan', 'Perez', '899-112-9843', 'juanperez@gmail.com', 'Denmark', 'FGTIKS04'),
('Gina', 'Hames', '116-925-8620', 'ghames0@accuweather.com', 'Ghana', 'BAPPIT21243'),
('Muire', 'Hempshall', '769-930-1479', 'mhempshall2@amazon.com', 'Argentina', 'ICRAITRRKT0'),
('Darrelle', 'Gaythor', '263-697-5834', 'dgaythor3@senate.gov', 'Argentina', 'SBININBB684'),
('Denna', 'Weeden', '373-160-8160', 'dweeden4@youku.com', 'Switzerland', 'PARXEE22XXX'),
('Anallise', 'Sreenan', '672-859-9759', 'asreenan1@ocn.ne.jp', 'Colombia', 'FTSBDEFAXXX'),
('Ana', 'Lopez', '333-096-6821', 'alopez@gmail.com', 'Argentina', 'OSLCMGUT198'),
('Sonia', 'Fernandez', '675-435-0989', 'sfernandez@hotmail.com', 'Colombia', 'LSMCUTHG908'),
('Paola', 'Perez', '908-536-7495', 'paolaperez@gmail.com', 'Cuba', 'KDMCBHTE908'),
('Celeste', 'Paez', '435-123-0987', 'celestep@gmail.com', 'Venezuela', 'ELSMCNHY376'),
('Aldo', 'Vazquez', '786-453-7384', 'aldov@gmail.com', 'Uruguay', 'EMWJOLAS098'),
('Silvina', 'Quinteros', '354-097-3647', 'squinteros@gmail.com', 'Bolivia', 'ASMNTUJG543'),
('Facundo', 'Llinas', '987-345-1867', 'fllinas@hotmail.com', 'Peru', 'AMCKLOTR657');

CREATE TABLE amenidad(
  id_amenidad INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
  nombre VARCHAR(50) NOT NULL,
  descripcion VARCHAR(50) NOT NULL
);

INSERT INTO amenidad (nombre, descripcion) VALUES 
('Simple', 'sin_amenidad'),
('Spa', 'jacuzzi_en_habitacion'),
('Piscina', 'piscina_privada'),
('Gym', 'acceso_gimnasio_vip');

CREATE TABLE habitacion(
  id_habitacion INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
  id_amenidad INT NOT NULL,
  numero INT NOT NULL,
  piso INT NOT NULL,
  capacidad INT NOT NULL,
  tipo VARCHAR(50) NOT NULL,
  precio_por_noche DECIMAL(10,2) NOT NULL,
  FOREIGN KEY (id_amenidad) REFERENCES amenidad(id_amenidad)
);

INSERT INTO habitacion (id_amenidad, numero, piso, capacidad, tipo, precio_por_noche) VALUES
(1, 101, 1, 2, 'Doble_simple', 100000.00),
(1, 102, 1, 1, 'Individual_simple', 70000.00),
(1, 103, 1, 3, 'Triple_simple', 150000.00),
(1, 104, 1, 4, 'Cuadruple_simple', 200000.00),
(1, 105, 1, 5, 'Quintuple_simple', 300000.00),
(2, 201, 2, 2, 'Doble_premium', 200000.00),
(2, 202, 2, 1, 'Individual_premium', 140000.00),
(2, 203, 2, 3, 'Triple_premium', 300000.00),
(2, 204, 2, 4, 'Cuadruple_premium', 400000.00),
(2, 205, 2, 5, 'Quintuple_premium', 600000.00),
(3, 301, 3, 2, 'Doble_suite', 250000.00),
(3, 302, 3, 1, 'Individual_suite', 190000.00),
(3, 303, 3, 3, 'Triple_suite', 350000.00),
(3, 304, 3, 4, 'Cuadruple_suite', 450000.00),
(3, 305, 3, 5, 'Quintuple_suite', 650000.00),
(4, 401, 4, 2, 'Doble_vip', 300000.00),
(4, 402, 4, 1, 'Individual_vip', 240000.00),
(4, 403, 4, 3, 'Triple_vip', 400000.00),
(4, 404, 4, 4, 'Cuadruple_vip', 500000.00),
(4, 405, 4, 5, 'Quintuple_vip', 700000.00);

CREATE TABLE regimen(
id_regimen INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
nombre VARCHAR(50) NOT NULL
);

INSERT INTO regimen (nombre) VALUES 
('all_inclusive'),
('media_pension'),
('desayuno'),
('solo_hospedaje');

CREATE TABLE reserva(
id_reserva INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
id_huesped INT NOT NULL,
id_habitacion INT NOT NULL,
id_regimen INT NOT NULL,
fecha_ingreso DATE NOT NULL,
fecha_egreso DATE NOT NULL,
numero_de_huespedes INT NOT NULL,
estado VARCHAR(50) NOT NULL,
plataforma VARCHAR (50) NOT NULL,
FOREIGN KEY (id_huesped) REFERENCES huesped(id_huesped),
FOREIGN KEY (id_habitacion) REFERENCES habitacion(id_habitacion),
FOREIGN KEY (id_regimen) REFERENCES regimen(id_regimen)
);

INSERT INTO reserva (id_huesped, id_habitacion, id_regimen, fecha_ingreso, fecha_egreso, numero_de_huespedes, estado, plataforma) VALUES 
(11, 4, 1, '2025-09-30', '2025-10-13', 4, 'check_in', 'booking'),
(2, 20, 4, '2025-10-31', '2025-11-11', 5, 'confirmada', 'pagina web'),
(10, 1, 4, '2025-11-30', '2025-12-10', 2, 'confirmada', 'pagina web'),
(18, 5, 3, '2026-01-31', '2026-02-20', 5, 'pendiente', 'hoteles.com'),
(5, 18, 1, '2026-01-05', '2026-01-25', 3, 'pendiente', 'booking'),
(15, 7, 2, '2025-09-05', '2025-09-25', 1, 'finalizado', 'hoteles.com'),
(1, 2, 2, '2025-12-05', '2025-12-14', 1, 'confirmada', 'pagina web'),
(8, 15, 3, '2025-12-17', '2025-12-27', 5, 'confirmada', 'booking'),
(3, 8, 3, '2026-05-05', '2026-05-25', 3, 'pendiente', 'pagina web'),
(6, 3, 4, '2025-12-01', '2025-12-11', 3, 'pendiente', 'booking'),
(4, 11, 2, '2025-10-20', '2025-11-05', 2, 'confirmada', 'hoteles.com'),
(9, 6, 1, '2025-09-30', '2025-10-10', 2, 'check_in', 'trivago'),
(12, 9, 4, '2026-01-23', '2026-02-13', 4, 'confirmada', 'booking'),
(13, 10, 3, '2025-12-24', '2025-12-30', 5, 'confirmada', 'trivago'),
(7, 12, 3, '2025-12-05', '2025-12-24', 1, 'pendiente', 'pagina web'),
(14, 17, 2, '2026-02-02', '2026-02-10', 1, 'confirmada', 'booking'),
(16, 14, 1, '2025-11-05', '2025-11-14', 4, 'confirmada', 'hoteles.com'),
(17, 13, 4, '2026-01-02', '2026-01-20', 3, 'pendiente', 'booking'),
(18, 1, 3, '2025-12-15', '2025-12-30', 2, 'confirmada', 'trivago'),
(19, 5, 1, '2025-12-01', '2025-12-15', 5, 'confirmada', 'despegar.com'),
(20, 10, 1, '2026-01-01', '2026-01-18', 5, 'pendiente', 'despegar.com'),
(21, 8, 2, '2026-02-03', '2026-02-16', 3, 'confirmada', 'despegar.com'),
(22, 9, 3, '2025-12-15', '2025-12-30', 4, 'confirmada', 'trivago'),
(23, 2, 1, '2026-01-01', '2026-01-30', 1, 'pendiente', 'trivago'),
(24, 15, 1, '2026-01-10', '2026-01-30', 5, 'confirmada', 'almundo.com'),
(25, 7, 4, '2025-11-01', '2025-11-12', 1, 'finalizado', 'almundo.com');

CREATE TABLE pago(
id_pago INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
id_reserva INT NOT NULL,
metodo_de_pago VARCHAR(50) NOT NULL,
fecha_de_pago DATE NOT NULL,
monto DECIMAL (10,2) NOT NULL,
transaccion INT NOT NULL,
FOREIGN KEY (id_reserva) REFERENCES reserva(id_reserva)
);

INSERT INTO pago (id_reserva, metodo_de_pago, fecha_de_pago, monto, transaccion) VALUES 
(10, 'efectivo', '2025-09-30', 2800000.00, 1000023),
(7, 'tarjeta_de_credito', '2025-09-21', 8400000.00, 1000037),
(5, 'tarjeta_de_debito', '2025-09-20', 1100000.00, 1000029),
(4, 'tarjeta_de_credito', '2025-09-30', 6300000.00, 1000032),
(16, 'efectivo', '2025-10-05', 8400000.00, 1000030),
(12, 'tarjeta_de_debito', '2025-09-30', 2940000.00, 1000044),
(2, 'efectivo', '2025-12-05', 700000.00, 1000035),
(8, 'tarjeta_de_credito', '2025-09-01', 7150000.00, 1000043),
(15, 'tarjeta_de_credito', '2025-09-21', 3300000.00, 1000040),
(17, 'tarjeta_de_debito', '2025-10-02', 1650000.00, 1000042),
(3, 'tarjeta_de_credito', '2025-10-01', 3400000.00, 1000028),
(13, 'tarjeta_de_credito', '2025-09-05', 2200000.00, 1000035),
(14, 'efectivo', '2026-01-23', 8800000.00, 1000047),
(18, 'tarjeta_de_credito', '2025-10-05', 4200000.00, 1000050),
(11, 'tarjeta_de_credito', '2025-10-06', 3040000.00, 1000051),
(6, 'tarjeta_de_credito', '2025-09-30', 2160000.00, 1000041),
(1, 'tarjeta_de_debito', '2025-09-03', 4500000.00, 1000049),
(9, 'tarjeta_de_credito', '2025-09-11', 6650000.00, 1000048),
(25, 'efectivo', '2025-11-01', 1680000.00, 1000055),
(19, 'tarjeta_de_credito', '2025-11-01', 4500000.00, 1000060),
(20, 'tarjeta_de_debito', '2025-11-02', 10800000.00, 1000061),
(22, 'tarjeta_de_credito', '2025-10-10', 6000000.00, 1000062),
(21, 'tarjeta_de_credito', '2025-09-09', 3900000.00, 1000064),
(24, 'tarjeta_de_credito', '2025-10-30', 19500000.00, 1000065),
(23, 'tarjeta_de_credito', '2025-11-01', 2100000.00, 1000066);

CREATE TABLE hotel(
id_hotel INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
nombre VARCHAR(50) NOT NULL,
direccion VARCHAR(50) NOT NULL,
telefono VARCHAR(50) NOT NULL,
mail VARCHAR (50) NOT NULL
);

INSERT INTO hotel (nombre, direccion, telefono, mail) VALUES
('frida hotel', 'corrientes_1111', '111-9363-0327', 'fridahotel@hotel.com');

CREATE TABLE empleado(
id_empleado INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
nombre VARCHAR(50) NOT NULL,
apellido VARCHAR(50) NOT NULL,
telefono VARCHAR(50) NOT NULL,
modalidad VARCHAR (50) NOT NULL
);

INSERT INTO empleado (nombre, apellido, telefono, modalidad) VALUES
('Gayelord', 'Bullman', '266-309-5857', 'cama_adentro'),
('Curcio', 'Bussey', '616-955-0855', 'cama_adentro'),
('Stephana', 'Harmston', '356-555-0694', 'franquero'),
('Bob', 'Climo', '660-304-0087', 'cama_adentro'),
('Elonore', 'Jury', '884-920-8871', 'cama_adentro'),
('Alexa', 'Mildmott', '348-865-2361', 'cama_adentro'),
('Fonsie', 'Bebbell', '804-581-5289', 'franquero'),
('Leesa', 'Tolotti', '337-210-4604', 'cama_adentro'),
('Una', 'Jenman', '898-653-3044', 'cama_adentro'),
('Lucille', 'Lambourne', '231-438-6714', 'cama_adentro');

CREATE TABLE turno(
id_turno INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
id_empleado INT NOT NULL,
horario VARCHAR(50) NOT NULL,
FOREIGN KEY (id_empleado) REFERENCES empleado(id_empleado)
);

INSERT INTO turno (id_empleado, horario) VALUES
(8, 'mañana'),
(9, 'tarde'),
(1, 'noche'),
(10, 'mañana'),
(5, 'tarde'),
(6, 'noche'),
(2, 'mañana'),
(3, 'tarde'),
(4, 'mañana'),
(7, 'noche');

CREATE TABLE traslado(
id_traslado INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
id_reserva INT NOT NULL,
tipo_de_traslado VARCHAR(50) NOT NULL,
horario TIME NOT NULL,
desde VARCHAR(50) NOT NULL,
FOREIGN KEY (id_reserva) REFERENCES reserva(id_reserva)
);

INSERT INTO traslado (id_reserva, tipo_de_traslado, horario, desde) VALUES
(18, 'limusina', '13:00', 'aeroparque'),
(3, 'van', '14:35', 'ezeiza'),
(7, 'minibus', '18:05', 'ezeiza'),
(11, 'minibus', '19:06', 'ezeiza'),
(14, 'van', '20:00', 'ezeiza'),
(4, 'minibus', '23:00', 'ezeiza'),
(8, 'van', '00:30', 'ezeiza'),
(12, 'limusina', '14:20', 'ezeiza'),
(15, 'auto_privado', '17:15', 'aeroparque'),
(1, 'auto_privado', '19:00', 'ezeiza'),
(5, 'van', '20:10', 'ezeiza'),
(9, 'auto_privado', '19:15', 'aeroparque'),
(13, 'van', '23:00', 'ezeiza'),
(16, 'limusina', '08:00', 'ezeiza'),
(2, 'van', '07:30', 'ezeiza'),
(6, 'van', '05:00', 'ezeiza'),
(10, 'minibus', '03:30', 'aeroparque'),
(17, 'van', '01:00', 'ezeiza'),
(19, 'van', '17:30', 'ezeiza'),
(21, 'auto_privado', '21:45', 'aeroparque'),
(22, 'limusina', '20:30', 'ezeiza'),
(20, 'auto_privado', '05:30', 'ezeiza'),
(23, 'limusina', '18:30', 'aeroparque'),
(25, 'van', '20:00', 'ezeiza'),
(24, 'van', '08:00', 'aeroparque');

CREATE VIEW vista_huespedes_reservas AS
SELECT 
  h.id_huesped,
  CONCAT(h.nombre, ' ', h.apellido) AS huesped,
  r.id_reserva,
  hab.numero AS nro_habitacion,
  hab.tipo AS tipo_habitacion,
  r.fecha_ingreso,
  r.fecha_egreso,
  r.estado
FROM reserva r
JOIN huesped h ON r.id_huesped = h.id_huesped
JOIN habitacion hab ON r.id_habitacion = hab.id_habitacion;

CREATE VIEW vista_pagos_detalle AS
SELECT 
  p.id_pago,
  CONCAT(h.nombre, ' ', h.apellido) AS huesped,
  p.metodo_de_pago,
  p.fecha_de_pago,
  p.monto,
  p.transaccion,
  r.id_reserva,
  r.estado
FROM pago p
JOIN reserva r ON p.id_reserva = r.id_reserva
JOIN huesped h ON r.id_huesped = h.id_huesped;

CREATE VIEW vista_empleados_turnos AS
SELECT 
  e.id_empleado,
  CONCAT(e.nombre, ' ', e.apellido) AS empleado,
  e.telefono,
  e.modalidad,
  t.horario AS turno
FROM empleado e
JOIN turno t ON e.id_empleado = t.id_empleado;

DELIMITER //

CREATE FUNCTION nombre_completo_huesped(
    p_nombre VARCHAR(50), 
    p_apellido VARCHAR(50)
)
RETURNS VARCHAR(100)
DETERMINISTIC
BEGIN
    RETURN CONCAT(p_nombre, ' ', p_apellido);
END //

DELIMITER;

DELIMITER //

CREATE FUNCTION total_pago_reserva(p_id_reserva INT)
RETURNS DECIMAL(10,2)
DETERMINISTIC
BEGIN
    DECLARE total DECIMAL(10,2);
    SELECT IFNULL(SUM(monto),0) INTO total
    FROM pago
    WHERE id_reserva = p_id_reserva;
    RETURN total;
END //

DELIMITER //

CREATE PROCEDURE reservas_por_estado(IN p_estado VARCHAR(50))
BEGIN
    SELECT r.id_reserva,
                 h.nombre AS huesped,
                 r.fecha_ingreso,
                 r.fecha_egreso,
                 r.estado
    FROM reserva r
    JOIN huesped h ON r.id_huesped = h.id_huesped
    WHERE r.estado = p_estado;
END//

CREATE PROCEDURE total_por_metodo(IN p_metodo VARCHAR(50))
BEGIN
    SELECT metodo_de_pago AS metodo,
                 SUM(monto) AS total_facturado
    FROM pago
    WHERE metodo_de_pago = p_metodo
    GROUP BY metodo_de_pago;
END//

CREATE TRIGGER actualizar_estado_pago
AFTER INSERT ON pago
FOR EACH ROW
BEGIN
    UPDATE reserva
    SET estado = 'confirmada'
    WHERE id_reserva = NEW.id_reserva
      AND estado = 'pendiente';
END//

CREATE TRIGGER validar_monto_pago
BEFORE INSERT ON pago
FOR EACH ROW
BEGIN
    IF NEW.monto <= 0 THEN
    SIGNAL SQLSTATE '45000' 
        SET MESSAGE_TEXT = 'El monto del pago debe ser mayor a cero';
END IF;
END//

DELIMITER ;

DROP USER IF EXISTS 'Fridahotel_gerente'@'localhost';
DROP USER IF EXISTS 'Fridahotel_junior1'@'localhost';
DROP USER IF EXISTS 'Fridahotel_junior2'@'localhost';

CREATE USER 'Fridahotel_gerente'@'localhost' IDENTIFIED BY 'Gerente';
GRANT ALL PRIVILEGES ON Hotel.* TO 'Fridahotel_gerente'@'localhost';
FLUSH PRIVILEGES;

CREATE USER 'Fridahotel_junior1'@'localhost' IDENTIFIED BY 'Junior1';
GRANT SELECT, INSERT ON Hotel.* TO 'Fridahotel_junior1'@'localhost';
FLUSH PRIVILEGES;

CREATE USER 'Fridahotel_junior2'@'localhost' IDENTIFIED BY 'Junior2';
GRANT SELECT, INSERT ON Hotel.* TO 'Fridahotel_junior2'@'localhost';
FLUSH PRIVILEGES;

START TRANSACTION;

SAVEPOINT TCL_huesped;

INSERT INTO huesped (nombre, apellido, telefono, email, nacionalidad, pasaporte)
VALUES ('Patricia', 'Pérez', '123456', 'juan@gmail.com', 'Argentina', 'X12345');

ROLLBACK TO TCL_huesped;

COMMIT;







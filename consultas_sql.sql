SET search_path TO tourism,public;

-- 1 Insertacion de un nuevo propietario
SELECT  * FROM owners;
INSERT INTO owners (owner_id, first_name, last_name, company_name, email,  phone, tax_id, address_line1, address_line2, city, state, country, postal_code, created_at, updated_at) VALUES
( '21',  ' Angel', 'Hierro', 'Canales-Trejo', 'fjohnson@gmail.com', '908-386-3794x0265', 'wM-23511615', 'Paseo de Edelmiro Pinedo 9', NULL,'Ourense', 'Coahuila de Zaragoza', 'Panama',                             
  '13164-7525', '2026-04-15 01:23:25.356206', '2026-04-15 01:23:25.356206' ); 

 --2 Crear alojamiento vinculado
 SELECT  * FROM accommodations;
 INSERT INTO accommodations (accommodation_id, owner_id, accommodation_type_id, location_id, name, description, max_guests, bedroom_count, bathroom_count, base_price_per_night, currency_code, check_in_time, check_out_time, is_active, created_at, updated_at) VALUES
 ('22', ' 9 ', '7', '19', 'Rustic Lodge Ville', 'Asimismo mes principios peso joven.', '4','2', '4', '354.37', 'USD', '12:00:00', '10:00:00', 'True', '2026-04-15 01:23:25.356206', '2026-04-15 01:23:25.356206');

 -- 3 Registrar huésped y reserva
  SELECT  * FROM guests;
INSERT INTO guests (
    first_name, 
    last_name, 
    email, 
    phone, 
    date_of_birth, 
    nationality, 
    passport_number, 
    emergency_contact_name, 
    emergency_contact_phone, 
    created_at, 
    updated_at
) VALUES (
    'Juan',
    'Pérez', 
    'juan.perez@hotmail.com', 
    '+503 7000 0000', 
    '1990-05-15', 
    'El Salvador', 
    'A12345678', 
    'María Pérez', 
    '+503 7000 0001', 
    CURRENT_TIMESTAMP, 
    CURRENT_TIMESTAMP
) RETURNING guest_id; 
-- Devolverá el ID generado para usarlo en la reserva

-- 4 Insertar una nueva reserva asociada al huésped
INSERT INTO bookings (
    guest_id, 
    accommodation_id, 
    room_id, 
    booking_status_id, 
    check_in_date, 
    check_out_date, 
    adult_count, 
    child_count, 
    total_nights, 
    subtotal_amount, 
    tax_amount, 
    discount_amount, 
    total_amount, 
    special_requests, 
    booking_reference, 
    booked_at, 
    created_at, 
    updated_at
) VALUES (
    105,                    
    15,                    
    4,                      
    1,                      
    '2026-07-01',           
    '2026-07-05',           
    2,                      
    1,                      
    DEFAULT,                      
    400.00,                 
    40.00,                  
    0.00,                   
    440.00,                 
    'Vista al mar por favor', 
    'BK-NUEVA123',          
    CURRENT_TIMESTAMP,      
    CURRENT_TIMESTAMP,      
    CURRENT_TIMESTAMP       
);

--5 Registrar pago
 SELECT  * FROM payments;
INSERT INTO payments (
    booking_id,
    payment_date,
    amount,
    payment_method,
    payment_status,
    transaction_reference,
    notes,
    created_at
) VALUES (
    92,                           
    CURRENT_TIMESTAMP,            
    440.00,                       
    'CreditCard',                 
    'Completed',                  
    'TXN-987654321-ABC',          
    'Pago completo en recepción', 
    CURRENT_TIMESTAMP             
) 
-- 6 Filtrar activos
 SELECT  * FROM booking_statuses;
SELECT *
FROM bookings
WHERE booking_status_id = 3; 
-- 3 corresponde a 'CheckedIn'

-- 7 Filtrar por nacionalidad
SELECT  * FROM guests;
SELECT 
    guest_id,
    first_name, 
    last_name, 
    nationality, 
    passport_number
FROM 
    guests
WHERE 
    nationality = 'El Salvador';

-- 8 Uso de BETWEEN
SELECT 
    booking_id,
    booking_reference,
    guest_id,
    check_in_date,
    check_out_date,
    total_amount
FROM 
    bookings
WHERE 
    check_in_date BETWEEN '2025-06-01' AND '2025-06-30'
ORDER BY 
    check_in_date ASC;

-- 9 Modificar precio--
	SELECT  * FROM PAYMENTS;
UPDATE bookings
SET total_amount = 450.00  -- Coloca aquí el nuevo precio
WHERE booking_id = 1;     -- ID de la reserva que vas a modificar

-- 10Actualizar estado --
SELECT  * FROM BOOKINGS;
UPDATE bookings
SET 
    booking_status_id = 3,           
    updated_at = CURRENT_TIMESTAMP   
WHERE 
    booking_id = 15;                 

	
-- 11 DELETE WHERE --
  SELECT  * FROM reviews
DELETE FROM reviews
WHERE guest_id = 60;

-- 12 INNER JOIN



WITH nuevo_huesped AS (
    -- Primero insertamos el huésped
    INSERT INTO guests (
        first_name, last_name, email, phone, date_of_birth, nationality, created_at, updated_at
    ) VALUES (
        'Carlos', 'Mendoza', 'carlos.mendoza@example.com', '+503 7555 1234', '1992-04-12', 'El Salvador', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
    )
    RETURNING guest_id -- Aquí capturamos el ID autogenerado del huésped
)
-- Inmediatamente insertamos la reserva usando ese ID capturado
INSERT INTO bookings (
    guest_id, accommodation_id, room_id, booking_status_id, check_in_date, check_out_date, 
    adult_count, child_count, total_nights, subtotal_amount, tax_amount, discount_amount, 
    total_amount, booking_reference, booked_at, created_at, updated_at
)
SELECT 
    guest_id,     
    12,           
    4,            
    2,            
    '2026-09-10', 
    '2026-09-15', 
    2,            
    1,            
    DEFAULT,            
    500.00,       
    60.00,       
    0.00,         
    560.00,       
    'BK-ENCADENADO1', 
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM nuevo_huesped; -- ID de la primera parte
--INNER JOIN--
SELECT 
    b.booking_id,
    b.booking_reference,
    g.first_name,
    g.last_name,
    g.nationality,
    b.check_in_date,
    b.total_amount
FROM 
    bookings b
INNER JOIN 
    guests g ON b.guest_id = g.guest_id
WHERE 
    b.booking_reference = 'BK-ENCADENADO1';

--13 NNER JOIN múltiple--
	
SELECT 
    b.booking_id,
    b.booking_reference,
    -- Información del Huésped
    g.first_name || ' ' || g.last_name AS nombre_completo,
    g.nationality AS nacionalidad,
    g.email,
    -- Información del Alojamiento y Habitación
    a.accommodation_id AS hospedaje, 
    r.room_id AS habitacion,       
    -- Detalles de la Reserva
    b.check_in_date AS fecha_entrada,
    b.check_out_date AS fecha_salida,
    b.total_nights AS noches_totales,
    bs.status_name AS estado_reserva,
    -- Información Financiera (Reserva y Pago)
    b.total_amount AS precio_total_reserva,
    p.amount AS monto_pagado,
    p.payment_method AS metodo_pago,
    p.payment_status AS estado_pago
FROM 
    bookings b
INNER JOIN guests g 
    ON b.guest_id = g.guest_id
INNER JOIN booking_statuses bs 
    ON b.booking_status_id = bs.booking_status_id
INNER JOIN accommodations a 
    ON b.accommodation_id = a.accommodation_id
INNER JOIN rooms r 
    ON b.room_id = r.room_id
INNER JOIN payments p 
    ON b.booking_id = p.booking_id
ORDER BY 
    b.check_in_date DESC;


-- 14 JOIN combinado--

SELECT 
    b.booking_id,
    b.booking_reference,
    g.first_name || ' ' || g.last_name AS huesped,
    b.total_amount AS precio_total_reserva,
    -- Datos del Pago
    p.payment_id,
    p.amount AS monto_pagado,
    p.payment_method AS metodo_pago,
    p.payment_status AS estado_pago,
    p.payment_date AS fecha_pago
FROM 
    bookings b
INNER JOIN payments p 
    ON b.booking_id = p.booking_id
INNER JOIN guests g 
    ON b.guest_id = g.guest_id
ORDER BY 
    b.booking_id ASC;

--15 Incluye nulls--
SELECT 
    b.booking_id,
    b.booking_reference,
    g.first_name || ' ' || g.last_name AS huesped,
    b.total_amount AS precio_total_reserva,
    -- Datos del Pago
    p.payment_id,
    p.amount AS monto_pagado,
    p.payment_method AS metodo_pago,
    p.payment_status AS estado_pago,
    p.payment_date AS fecha_pago
FROM 
    bookings b
INNER JOIN payments p 
    ON b.booking_id = p.booking_id
INNER JOIN guests g 
    ON b.guest_id = g.guest_id
ORDER BY 
    b.booking_id ASC;

-- 16 Filtrar null--

SELECT 
    g.guest_id,
    g.first_name || ' ' || g.last_name AS huesped,
    g.email,
    g.phone
FROM 
    guests g
-- Traemos todos los huéspedes, tengan o no reservas
LEFT JOIN bookings b 
    ON g.guest_id = b.guest_id
-- Filtramos para dejar SOLO los huéspedes donde la reserva NO existe (es NULL)
WHERE 
    b.booking_id IS NULL
ORDER BY 
    g.guest_id ASC;

-- 17 Total ingresos--	

SELECT 
    SUM(amount) AS total_ingresos
FROM 
    payments
WHERE 
    payment_status = 'Completed';

-- 18 Promedio rating	AVG --

SELECT 
    AVG(rating) AS promedio_general
FROM 
    reviews;

-- 19 Top alojamientos COUNT + LIMIT--

SELECT 
    accommodation_id, 
    COUNT(booking_id) AS total_reservas
FROM 
    bookings
GROUP BY 
    accommodation_id
ORDER BY 
    total_reservas DESC 
LIMIT 10;

--	19 Más de 3 reservas	GROUP BY + HAVING --

SELECT 
    g.guest_id,
    g.first_name || ' ' || g.last_name AS nombre_huesped,
    COUNT(b.booking_id) AS total_reservas
FROM 
    bookings b
INNER JOIN 
    guests g ON b.guest_id = g.guest_id
GROUP BY 
    g.guest_id, 
    g.first_name, 
    g.last_name
HAVING 
    COUNT(b.booking_id) > 3
ORDER BY 
    total_reservas DESC;

-- 20 Subconsulta	Alojamiento más caro --
SELECT 
    booking_id,
    booking_reference,
    guest_id,
    accommodation_id,
    room_id,
    total_amount
FROM 
    bookings
WHERE 
    total_amount = (SELECT MAX(total_amount) FROM bookings);


CREATE DATABASE IF NOT EXISTS flight;
USE flight;

DROP TABLE IF EXISTS transactions;
DROP TABLE IF EXISTS bookings;
DROP TABLE IF EXISTS flights;
DROP TABLE IF EXISTS userinfo;

CREATE TABLE userinfo (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    role VARCHAR(20) NOT NULL DEFAULT 'customer'
);

CREATE TABLE flights (
    fid INT AUTO_INCREMENT PRIMARY KEY,
    fname VARCHAR(100) NOT NULL,
    depart VARCHAR(100) NOT NULL,
    dest VARCHAR(100) NOT NULL,
    ddate DATE NOT NULL,
    dtime TIME NOT NULL,
    seats INT NOT NULL DEFAULT 60,
    price DECIMAL(10, 2) NOT NULL DEFAULT 0.00
);

CREATE TABLE bookings (
    bid INT AUTO_INCREMENT PRIMARY KEY,
    fid INT NULL,
    flight_label VARCHAR(150) NOT NULL,
    username VARCHAR(100) NOT NULL,
    passenger_name VARCHAR(100) NOT NULL,
    seats_booked INT NOT NULL,
    total_price DECIMAL(10, 2) NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'CONFIRMED',
    booked_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_bookings_flight FOREIGN KEY (fid) REFERENCES flights(fid) ON DELETE SET NULL,
    CONSTRAINT fk_bookings_user FOREIGN KEY (username) REFERENCES userinfo(username) ON DELETE CASCADE
);

CREATE TABLE transactions (
    tid INT AUTO_INCREMENT PRIMARY KEY,
    bid INT NOT NULL,
    username VARCHAR(100) NOT NULL,
    tx_type VARCHAR(20) NOT NULL,
    amount DECIMAL(10, 2) NOT NULL,
    payment_method VARCHAR(30) NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'SUCCESS',
    tx_ref VARCHAR(40) NOT NULL UNIQUE,
    tx_time TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_tx_booking FOREIGN KEY (bid) REFERENCES bookings(bid) ON DELETE CASCADE,
    CONSTRAINT fk_tx_user FOREIGN KEY (username) REFERENCES userinfo(username) ON DELETE CASCADE
);

-- Demo accounts:
-- Admin:    admin@flight.com / admin123
-- Customer: user@flight.com  / user123
-- Stored as SHA-256 hex hashes (computed by DBService.hashPassword).
INSERT INTO userinfo (username, password, role) VALUES
  ('admin@flight.com', '240be518fabd2724ddb6f04eeb1da5967448d7e831c08c8fa822809f74c720a9', 'admin'),
  ('user@flight.com',  'e606e38b0d8c19b24cf0ee3808183162ea7cd63ff7912dbb22b5e803286b4446', 'customer');

-- Sample flights
INSERT INTO flights (fname, depart, dest, ddate, dtime, seats, price) VALUES
  ('IndiGo 6E-101',   'Delhi',     'Mumbai',    '2027-01-10', '09:30:00', 60, 4500.00),
  ('Air India AI-202','Mumbai',    'Bengaluru', '2027-01-12', '14:15:00', 50, 5200.00),
  ('Vistara UK-303',  'Delhi',     'Bengaluru', '2027-01-15', '07:45:00', 45, 6100.00),
  ('Akasa QP-404',    'Bengaluru', 'Kolkata',   '2027-01-18', '18:20:00', 40, 4900.00);

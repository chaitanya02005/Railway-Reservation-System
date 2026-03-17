CREATE DATABASE e_rail;
USE e_rail;

CREATE TABLE Users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    user_name VARCHAR(100),
    email VARCHAR(100) UNIQUE,
    password VARCHAR(100),
    phone VARCHAR(15)
);

CREATE TABLE Trains (
    train_id INT AUTO_INCREMENT PRIMARY KEY,
    train_name VARCHAR(100),
    source VARCHAR(100),
    destination VARCHAR(100),
    departure_time TIME,
    arrival_time TIME,
    total_seats INT
);

CREATE TABLE Reservations (
    reservation_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    train_id INT,
    reservation_date DATE,
    seats_reserved INT,
    total_amount DECIMAL(10,2),
    status VARCHAR(50),
    FOREIGN KEY (user_id) REFERENCES Users(user_id),
    FOREIGN KEY (train_id) REFERENCES Trains(train_id)
);

CREATE TABLE Payments (
    payment_id INT AUTO_INCREMENT PRIMARY KEY,
    reservation_id INT,
    payment_date DATE,
    amount DECIMAL(10,2),
    payment_status VARCHAR(50),
    FOREIGN KEY (reservation_id) REFERENCES Reservations(reservation_id)
);

INSERT INTO Users (user_name, email, password, phone) VALUES
('Alice Johnson', 'alice.johnson@gmail.com', 'alice@123', '9876543210'),
('Bob Smith', 'bob.smith@gmail.com', 'bob@123', '9123456780'),
('Charlie Brown', 'charlie.brown@yahoo.com', 'charlie@123', '9345678901'),
('Diana Prince', 'diana.prince@gmail.com', 'diana@123', '9234567890'),
('Ethan Hunt', 'ethan.hunt@mi.com', 'ethan@123', '9456123780'),
('Fiona Clark', 'fiona.clark@outlook.com', 'fiona@123', '9786523410'),
('George Miller', 'george.miller@gmail.com', 'george@123', '9871234567'),
('Hannah Adams', 'hannah.adams@gmail.com', 'hannah@123', '9898989898'),
('Ian Wright', 'ian.wright@hotmail.com', 'ian@123', '9012345678'),
('Julia Roberts', 'julia.roberts@gmail.com', 'julia@123', '9654321098'),
('Kevin Lee', 'kevin.lee@gmail.com', 'kevin@123', '9988776655'),
('Laura King', 'laura.king@yahoo.com', 'laura@123', '9112233445'),
('Michael Scott', 'michael.scott@dundermifflin.com', 'michael@123', '9345671234'),
('Nancy Drew', 'nancy.drew@gmail.com', 'nancy@123', '9991112222'),
('Oscar Isaac', 'oscar.isaac@gmail.com', 'oscar@123', '9333444555'),
('Pam Beesly', 'pam.beesly@gmail.com', 'pam@123', '9556677889'),
('Quentin Blake', 'quentin.blake@gmail.com', 'quentin@123', '9223334444'),
('Rachel Green', 'rachel.green@friends.com', 'rachel@123', '9110098765'),
('Steve Rogers', 'steve.rogers@avengers.com', 'steve@123', '9443322110'),
('Tina Fey', 'tina.fey@gmail.com', 'tina@123', '9776655443');

INSERT INTO Trains (train_name, source, destination, departure_time, arrival_time, total_seats) VALUES
('Intercity Express', 'Delhi', 'Mumbai', '08:00:00', '20:00:00', 300),
('Shatabdi Express', 'Chennai', 'Bangalore', '07:30:00', '13:00:00', 200),
('Rajdhani Express', 'Kolkata', 'Delhi', '10:00:00', '22:00:00', 250),
('Duronto Express', 'Mumbai', 'Hyderabad', '18:00:00', '06:00:00', 280),
('Garib Rath', 'Lucknow', 'Jaipur', '05:45:00', '17:00:00', 320),
('Jan Shatabdi', 'Ahmedabad', 'Surat', '06:00:00', '09:00:00', 180),
('Goa Express', 'Pune', 'Goa', '20:00:00', '06:30:00', 260),
('Kerala Express', 'Delhi', 'Thiruvananthapuram', '11:00:00', '18:00:00', 350),
('Punjab Mail', 'Amritsar', 'Mumbai', '14:00:00', '05:00:00', 300),
('Howrah Express', 'Howrah', 'Secunderabad', '16:00:00', '06:00:00', 280),
('Bhopal Express', 'Bhopal', 'Delhi', '22:00:00', '08:00:00', 200),
('Utkal Express', 'Puri', 'Haridwar', '08:30:00', '23:30:00', 240),
('Jodhpur Express', 'Jodhpur', 'Chennai', '19:00:00', '13:00:00', 260),
('Mandovi Express', 'Mumbai', 'Madgaon', '07:00:00', '17:00:00', 220),
('Nanda Devi Express', 'Kolkata', 'Dehradun', '06:00:00', '18:00:00', 230),
('Ajmer Express', 'Ajmer', 'Hyderabad', '10:30:00', '23:00:00', 270),
('Sambalpur Express', 'Sambalpur', 'Howrah', '12:30:00', '22:30:00', 190),
('Chambal Express', 'Agra', 'Gwalior', '14:45:00', '17:15:00', 150),
('Sealdah Express', 'Sealdah', 'Patna', '09:30:00', '17:30:00', 200),
('Himalayan Queen', 'Delhi', 'Kalka', '05:00:00', '11:00:00', 180);

INSERT INTO Reservations (user_id, train_id, reservation_date, seats_reserved, total_amount, status) VALUES
(1, 1, '2025-05-10', 2, 1800.00, 'Confirmed'),
(2, 2, '2025-05-11', 1, 850.00, 'Confirmed'),
(3, 3, '2025-05-12', 3, 2600.00, 'Pending'),
(4, 4, '2025-05-12', 1, 1250.00, 'Cancelled'),
(5, 5, '2025-05-13', 2, 1700.00, 'Confirmed'),
(6, 6, '2025-05-13', 1, 600.00, 'Confirmed'),
(7, 7, '2025-05-14', 4, 3000.00, 'Confirmed'),
(8, 8, '2025-05-15', 1, 2100.00, 'Confirmed'),
(9, 9, '2025-05-15', 2, 1900.00, 'Confirmed'),
(10, 10, '2025-05-15', 3, 2400.00, 'Pending'),
(11, 11, '2025-05-16', 1, 1100.00, 'Confirmed'),
(12, 12, '2025-05-16', 2, 1700.00, 'Confirmed'),
(13, 13, '2025-05-17', 1, 1350.00, 'Confirmed'),
(14, 14, '2025-05-17', 2, 1650.00, 'Confirmed'),
(15, 15, '2025-05-18', 3, 2100.00, 'Confirmed'),
(16, 16, '2025-05-18', 2, 1450.00, 'Cancelled'),
(17, 17, '2025-05-18', 1, 950.00, 'Confirmed'),
(18, 18, '2025-05-19', 2, 1200.00, 'Confirmed'),
(19, 19, '2025-05-19', 1, 900.00, 'Confirmed'),
(20, 20, '2025-05-20', 3, 1950.00, 'Confirmed');

INSERT INTO Payments (reservation_id, payment_date, amount, payment_status) VALUES
(1, '2025-05-10', 1800.00, 'Paid'),
(2, '2025-05-11', 850.00, 'Paid'),
(3, '2025-05-12', 2600.00, 'Pending'),
(4, '2025-05-12', 1250.00, 'Refunded'),
(5, '2025-05-13', 1700.00, 'Paid'),
(6, '2025-05-13', 600.00, 'Paid'),
(7, '2025-05-14', 3000.00, 'Paid'),
(8, '2025-05-15', 2100.00, 'Paid'),
(9, '2025-05-15', 1900.00, 'Paid'),
(10, '2025-05-15', 2400.00, 'Pending'),
(11, '2025-05-16', 1100.00, 'Paid'),
(12, '2025-05-16', 1700.00, 'Paid'),
(13, '2025-05-17', 1350.00, 'Paid'),
(14, '2025-05-17', 1650.00, 'Paid'),
(15, '2025-05-18', 2100.00, 'Paid'),
(16, '2025-05-18', 1450.00, 'Refunded'),
(17, '2025-05-18', 950.00, 'Paid'),
(18, '2025-05-19', 1200.00, 'Paid'),
(19, '2025-05-19', 900.00, 'Paid'),
(20, '2025-05-20', 1950.00, 'Paid');


ALTER TABLE Reservations 
ADD COLUMN travel_class VARCHAR(50),
ADD COLUMN quota VARCHAR(50);





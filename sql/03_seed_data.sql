-- Airline Reservation System — 3) Sample data (5 rows per table, fictional)

-- 3.1 Base tables first
INSERT INTO Customer (Customer_ID, Name, Email, Phone) VALUES
(101, 'أحمد العلي', 'ahmad.ali@mail.com', '0501234567'),
(102, 'سارة خالد', 'sara.kh@mail.com', '0559876543'),
(103, 'فهد المنصور', 'fahad.m@mail.com', '0561112233'),
(104, 'نورة سعود', 'noura.s@mail.com', '0594445566'),
(105, 'علياء جمال', 'alya.j@mail.com', '0537778899');

INSERT INTO Airport (Airport_ID, Name, Location) VALUES
('JED', 'مطار الملك عبدالعزيز الدولي', 'جدة'),
('RUH', 'مطار الملك خالد الدولي', 'الرياض'),
('DXB', 'مطار دبي الدولي', 'دبي'),
('CAI', 'مطار القاهرة الدولي', 'القاهرة'),
('KWI', 'مطار الكويت الدولي', 'الكويت');

INSERT INTO Airplane (Airplane_ID, Model, Total_seat) VALUES
(1, 'Boeing 737', 180),
(2, 'Airbus A320', 150),
(3, 'Boeing 777', 350),
(4, 'Airbus A380', 550),
(5, 'Embraer 190', 100);

-- 3.2 Related tables
INSERT INTO Route (Route_ID, Start_airport_ID, End_airport_ID, Intermediate_airports) VALUES
(100, 'JED', 'RUH', NULL),
(200, 'RUH', 'DXB', NULL),
(300, 'JED', 'CAI', NULL),
(400, 'DXB', 'KWI', NULL),
(500, 'KWI', 'JED', NULL);

INSERT INTO Flight (Flight_ID, Flight_number, Airplane_ID, Date, Status) VALUES
(1, 'SV100', 1, '2025-12-01', 'Scheduled'),
(2, 'SV205', 2, '2025-12-15', 'Scheduled'),
(3, 'SV330', 3, '2025-11-25', 'Completed'),
(4, 'GF401', 1, '2025-12-10', 'Scheduled'),
(5, 'EK990', 4, '2025-12-28', 'Cancelled');

INSERT INTO Flight_schedule (Schedule_ID, Flight_ID, Departure_time, Arrival_time) VALUES
(10, 1, '09:00:00', '11:00:00'),
(20, 2, '14:30:00', '17:30:00'),
(30, 3, '20:00:00', '22:00:00'),
(40, 4, '10:00:00', '11:30:00'),
(50, 5, '01:00:00', '04:00:00');

INSERT INTO Seat (Seat_ID, Flight_ID, Seat_number, Class) VALUES
(1001, 1, 'A1', 'First'),
(1002, 1, 'B15', 'Economy'),
(1003, 1, 'C10', 'Economy'),
(2001, 2, 'A2', 'Business'),
(3001, 3, 'D1', 'First');

INSERT INTO Reservation (Reservation_ID, Customer_ID, Reservation_date, Status) VALUES
(5001, 101, '2025-11-15', 'Confirmed'),
(5002, 102, '2025-11-20', 'Confirmed'),
(5003, 103, '2025-11-22', 'Pending'),
(5004, 104, '2025-12-01', 'Confirmed'),
(5005, 105, '2025-12-05', 'Cancelled');

INSERT INTO Seat_assignment (ID, Reservation_ID, Seat_ID) VALUES
(1, 5001, 1001),
(2, 5002, 1002),
(3, 5004, 2001),
(4, 5005, 3001),
(5, 5003, 1003);

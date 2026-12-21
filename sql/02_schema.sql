-- Airline Reservation System — 2) Tables (9 tables)

-- 2.1 Base tables (no foreign keys)
CREATE TABLE Customer (
    Customer_ID INT PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE,
    Phone VARCHAR(15) NOT NULL
);

CREATE TABLE Airport (
    Airport_ID VARCHAR(3) PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    Location VARCHAR(100)
);

CREATE TABLE Airplane (
    Airplane_ID INT PRIMARY KEY,
    Model VARCHAR(50) NOT NULL,
    Total_seat INT NOT NULL,
    CHECK (Total_seat > 0)
);

-- 2.2 Related tables (with foreign keys)
CREATE TABLE Route (
    Route_ID INT PRIMARY KEY,
    Start_airport_ID VARCHAR(3),
    FOREIGN KEY (Start_airport_ID) REFERENCES Airport(Airport_ID),
    End_airport_ID VARCHAR(3),
    FOREIGN KEY (End_airport_ID) REFERENCES Airport(Airport_ID),
    Intermediate_airports VARCHAR(255)
);

CREATE TABLE Flight (
    Flight_ID INT PRIMARY KEY,
    Flight_number VARCHAR(10) NOT NULL UNIQUE,
    Airplane_ID INT,
    FOREIGN KEY (Airplane_ID) REFERENCES Airplane(Airplane_ID),
    Date DATE NOT NULL,
    Status VARCHAR(20)
);

CREATE TABLE Flight_schedule (
    Schedule_ID INT PRIMARY KEY,
    Flight_ID INT,
    FOREIGN KEY (Flight_ID) REFERENCES Flight(Flight_ID),
    Departure_time TIME NOT NULL,
    Arrival_time TIME NOT NULL
);

CREATE TABLE Seat (
    Seat_ID INT PRIMARY KEY,
    Flight_ID INT,
    FOREIGN KEY (Flight_ID) REFERENCES Flight(Flight_ID),
    Seat_number VARCHAR(5) NOT NULL,
    Class VARCHAR(20) NOT NULL
);

CREATE TABLE Reservation (
    Reservation_ID INT PRIMARY KEY,
    Customer_ID INT,
    FOREIGN KEY (Customer_ID) REFERENCES Customer(Customer_ID),
    Reservation_date DATE NOT NULL,
    Status VARCHAR(20) NOT NULL
);

CREATE TABLE Seat_assignment (
    ID INT PRIMARY KEY,
    Reservation_ID INT,
    FOREIGN KEY (Reservation_ID) REFERENCES Reservation(Reservation_ID),
    Seat_ID INT,
    FOREIGN KEY (Seat_ID) REFERENCES Seat(Seat_ID)
);

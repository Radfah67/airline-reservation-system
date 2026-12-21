-- Airline Reservation System — 4) Analytical queries

-- 4.1 GROUP BY: number of reservations per status
SELECT
    Status,
    COUNT(Reservation_ID) AS Total_Reservations
FROM Reservation
GROUP BY Status;

-- 4.2 BETWEEN: flights scheduled between two dates
SELECT
    Flight_number,
    Date,
    Status
FROM Flight
WHERE Date BETWEEN '2025-12-01' AND '2025-12-20'
ORDER BY Date;

-- 4.3 LIKE: customers whose name starts with "أ" or "ا"
SELECT
    Customer_ID,
    Name,
    Email
FROM Customer
WHERE Name LIKE 'أ%' OR Name LIKE 'ا%';

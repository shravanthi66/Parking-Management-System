-- PARKING MANAGEMENT SYSTEM
-- Database Design - Fall 2026
-- Wright State University

-- SECTION 1: Database Creation
-- Create and select the parking database
CREATE DATABASE ParkingManagement;
USE ParkingManagement;

-- SECTION 2:Table Creation
-- Create Customer table to store customer details
CREATE TABLE Customer (
    CustomerID INT PRIMARY KEY,
    FirstName VARCHAR(30) NOT NULL,
    LastName VARCHAR(30) NOT NULL,
    Phone VARCHAR(15),
    Email VARCHAR(50)
);

DESCRIBE Customer;

-- Create Parking_Lot table to store parking lot details
CREATE TABLE Parking_Lot (
    LotID INT PRIMARY KEY,
    LotName VARCHAR(50) NOT NULL,
    Location VARCHAR(100),
    Capacity INT CHECK (Capacity > 0)
);
DESCRIBE Parking_Lot;

-- Create Vehicle table to store vehicle information
CREATE TABLE Vehicle (
    VehicleID INT PRIMARY KEY,
    CustomerID INT NOT NULL,
    LicensePlate VARCHAR(15) NOT NULL UNIQUE,
    Make VARCHAR(30),
    Model VARCHAR(30),
    VehicleType VARCHAR(20),

    FOREIGN KEY (CustomerID)
    REFERENCES Customer(CustomerID)
);
DESCRIBE Vehicle;

-- Create Parking_Space table to manage parking spaces
CREATE TABLE Parking_Space (
    SpaceID INT PRIMARY KEY,
    LotID INT NOT NULL,
    SpaceNumber VARCHAR(10) NOT NULL,
    SpaceType VARCHAR(20),
    Status VARCHAR(20),

    FOREIGN KEY (LotID)
    REFERENCES Parking_Lot(LotID)
);
DESCRIBE Parking_Space;

-- Create Parking_Session table to track parking activities
CREATE TABLE Parking_Session (
    SessionID INT PRIMARY KEY,
    VehicleID INT NOT NULL,
    SpaceID INT NOT NULL,
    EntryTime TIMESTAMP NOT NULL,
    ExitTime TIMESTAMP,
    ParkingFee DECIMAL(8,2) CHECK (ParkingFee >= 0),

    FOREIGN KEY (VehicleID)
    REFERENCES Vehicle(VehicleID),

    FOREIGN KEY (SpaceID)
    REFERENCES Parking_Space(SpaceID)
);
DESCRIBE Parking_Session;

-- Create Payment table to store payment details
CREATE TABLE Payment (
    PaymentID INT PRIMARY KEY,
    SessionID INT NOT NULL UNIQUE,
    PaymentDate DATE,
    Amount DECIMAL(8,2) CHECK (Amount >= 0),
    PaymentMethod VARCHAR(20),
    PaymentStatus VARCHAR(20),

    FOREIGN KEY (SessionID)
    REFERENCES Parking_Session(SessionID)
);
DESCRIBE Payment;

-- SECTION 3: Sample Data and Displaying Table Records
-- Insert sample customer records & Display all table records
INSERT INTO Customer
(CustomerID, FirstName, LastName, Phone, Email)
VALUES
(101, 'John', 'Smith', '9375551001', 'john.smith@gmail.com'),
(102, 'Mary', 'Johnson', '9375551002', 'mary.johnson@gmail.com'),
(103, 'David', 'Brown', '9375551003', 'david.brown@gmail.com'),
(104, 'Lisa', 'Davis', '9375551004', 'lisa.davis@gmail.com'),
(105, 'James', 'Wilson', '9375551005', 'james.wilson@gmail.com');

SELECT * FROM Customer;

-- Insert sample parking lot records & Display all table records
INSERT INTO Parking_Lot
(LotID, LotName, Location, Capacity)
VALUES
(1, 'Main Lot', 'Building A', 50),
(2, 'North Lot', 'Building B', 40),
(3, 'South Lot', 'Building C', 30);

SELECT * FROM Parking_Lot;
-- Insert sample vehicle records

-- INSERT INTO Vehicle & Display all table records
(VehicleID, CustomerID, LicensePlate, Make, Model, VehicleType)
VALUES
(201, 101, 'ABC123', 'Honda', 'Accord', 'Car'),
(202, 102, 'XYZ456', 'Toyota', 'RAV4', 'SUV'),
(203, 103, 'LMN789', 'Ford', 'F-150', 'Truck'),
(204, 104, 'QRS321', 'Tesla', 'Model 3', 'Car'),
(205, 105, 'JKL654', 'Honda', 'CR-V', 'SUV'),
(206, 101, 'DEF987', 'Toyota', 'Camry', 'Car');

SELECT * FROM Vehicle;
-- Insert sample parking space records & Display all table records
INSERT INTO Parking_Space
(SpaceID, LotID, SpaceNumber, SpaceType, Status)
VALUES
(301, 1, 'A01', 'Regular', 'Available'),
(302, 1, 'A02', 'EV', 'Available'),
(303, 1, 'A03', 'Accessible', 'Available'),
(304, 2, 'B01', 'Regular', 'Available'),
(305, 2, 'B02', 'Regular', 'Available'),
(306, 3, 'C01', 'EV', 'Available');

SELECT * FROM Parking_Space;

-- Insert sample parking session records & Display all table records
INSERT INTO Parking_Session
(SessionID, VehicleID, SpaceID, EntryTime, ExitTime, ParkingFee)
VALUES
(501, 201, 301, '2026-11-20 09:00:00', '2026-11-20 12:00:00', 6.00),
(502, 202, 304, '2026-11-21 10:15:00', '2026-11-21 14:45:00', 9.00),
(503, 203, 305, '2026-11-22 08:00:00', '2026-11-22 16:00:00', 16.00),
(504, 204, 302, '2026-11-23 11:30:00', '2026-11-23 13:00:00', 3.00),
(505, 205, 306, '2026-11-24 09:45:00', '2026-11-24 12:45:00', 6.00),
(506, 201, 303, '2026-11-25 15:00:00', '2026-11-25 17:30:00', 5.00),
(507, 206, 301, '2026-11-30 09:00:00', NULL, NULL);

-- Update the status of parking space 301 to Occupied.
UPDATE Parking_Space
SET Status = 'Occupied'
WHERE SpaceID = 301;

SELECT * FROM Parking_Session;

SELECT * FROM Parking_Space;
-- Insert sample payment records & Display all table records
INSERT INTO Payment 
(PaymentID, SessionID, PaymentDate, Amount, PaymentMethod, PaymentStatus)
VALUES
(601, 501, '2026-11-20', 6.00, 'Credit Card', 'Paid'),
(602, 502, '2026-11-21', 9.00, 'Debit Card', 'Paid'),
(603, 503, '2026-11-22', 16.00, 'Credit Card', 'Paid'),
(604, 504, '2026-11-23', 3.00, 'Mobile Payment', 'Paid'),
(605, 505, '2026-11-24', 6.00, 'Cash', 'Paid'),
(606, 506, '2026-11-25', 5.00, 'Credit Card', 'Paid');

SELECT * FROM Payment;

-- SECTION 4:SQL Queries
-- 1.Display all parking spaces that are currently available.
SELECT SpaceID, SpaceNumber, SpaceType, Status
From Parking_Space
Where Status = 'Available';

-- 2.Display customers along with the vehicles they own.
SELECT C.CustomerID, C.FirstName,C.LastName,V.Make,V.Model,V.LicensePlate
FROM Customer C
JOIN Vehicle V
on C.CustomerID = V.CustomerID;

-- 3.Display parking spaces along with their corresponding parking lots.
SELECT L.LotName, S.SpaceNumber, S.SpaceType, S.Status
From Parking_Lot L
Join Parking_Space S
ON L.LotID = S.LotID;

-- 4.Find the parking session that is currently active.
SELECT SessionID,VehicleID,SpaceID,EntryTime
From Parking_Session
Where ExitTime IS NULL;

-- 5. Calculate the total revenue collected from completed payments.
SELECT SUM(Amount) AS TotalRevenue
From Payment
WHERE PaymentStatus = 'Paid';

-- 6.Count the number of parking spaces in each parking lot.
SELECT L.LotName, Count(S.SpaceID) AS NumberOfSpaces
FROM Parking_Lot L
JOIN Parking_Space S
ON L.LotID=S.LotID
GROUP BY L.LotID, L.LotName;

-- 7.Find customers who own more than one vehicle.
SELECT C.CustomerID, C.FirstName, C.LastName,
Count(V.VehicleID) AS NumberOfVehicles
From Customer C
JOIN Vehicle V
ON C.CustomerID = V.CustomerID
GROUP BY C.CustomerID, C.FirstName,C.LastName
Having Count(V.VehicleID) > 1;

-- 8.Find customers whose vehicles have used the parking facility.
SELECT FirstName, LastName
FROM Customer
Where CustomerID IN
( 
    SELECT V.CustomerID
    From Vehicle V
    JOIN Parking_Session P
    ON V.VehicleID = P.VehicleID
);

-- 9.Calculate the average parking fee for completed parking sessions.
SELECT AVG(ParkingFee) AS AverageParkingFee
From Parking_Session
WHERE ParkingFee IS NOT NULL;

-- 10.Display completed parking sessions from highest to lowest parking fee.
SELECT SessionID, VehicleID, ParkingFee
From Parking_Session
Where ParkingFee IS NOT NULL
ORDER BY ParkingFee DESC;

-- 11.Find Revenue by Payment Method
SELECT PaymentMethod, SUM(Amount) AS TotalAmount
FROM Payment
GROUP BY PaymentMethod;

-- 12.Display Customer Parking History
SELECT C.FirstName, C.LastName,V.Make,V.Model,P.SessionID,P.EntryTime,P.ExitTime,P.ParkingFee
FROM Customer C
JOIN Vehicle V
ON C.CustomerID = V.CustomerID
JOIN Parking_Session P
ON V.VehicleID = P.VehicleID
ORDER BY C.CustomerID,P.EntryTime;

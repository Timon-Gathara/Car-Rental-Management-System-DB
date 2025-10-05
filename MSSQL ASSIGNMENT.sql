CREATE DATABASE Car_Rental_ManagementDB;

--CREATING CAR TABLE;
CREATE TABLE Car (car_id INT IDENTITY(1,1) PRIMARY KEY, car_model VARCHAR (255),
Manufacturer VARCHAR(255), Year INT, Color VARCHAR(50), 
Rental_rate VARCHAR(50), Availability VARCHAR (50));

INSERT INTO Car (car_model, Manufacturer, Year, Color, Rental_rate, Availability)
VALUES ('Mercedes', 'Benz','2025', 'Grey', '5000 per day', 'Available' ),
('Gulf', 'Volkswagen','2022', 'Blue','2000 per day', 'Available' ),
('Fielder', 'Toyota','2021', 'White','2500 per day', 'Available' ),
('Harrier', 'Toyota', '2020', 'Bage', '4000 per day', 'Available' ),
('Noah','Nissan', '2023', 'Green', '2000 per day', 'Available' );

SELECT *FROM Car;
TRUNCATE TABLE Car;

DROP TABLE Car;


--CREATING CUSTOMER TABLE;
CREATE TABLE Customer (Customer_id INT IDENTITY(1,1) PRIMARY KEY, First_name VARCHAR (255),
Last_name VARCHAR(255), Email VARCHAR(255) UNIQUE, Phone_number VARCHAR(50), 
Address VARCHAR(255));

INSERT INTO Customer(First_name, Last_name, Email, Phone_number, Address)
VALUES ('Mark', 'Mwangi','mark@gmail.com', '+2548829273', 'Nyeri' ),
('Joy', 'Kuria','joy@gmail.com', '+2548827683', 'Kisumu' ),
('James', 'Mohui','mohiu@gmail.com', '+25497889273', 'Kisii' ),
('Henry', 'Rotich','henry@gmail.com', '+2548809739', 'Mombasa' ),
('Ruth', 'Gathara','Ruth@gmail.com', '+2548822345', 'Nairobi' );

SELECT *FROM Customer;
DROP TABLE Customer;

--CREATING BOOKING TABLE;
CREATE TABLE Booking (Booking_id INT IDENTITY(1,1) PRIMARY KEY, car_id INT,
Customer_id INT, Rental_start_date DATE, Rental_end_date DATE, Total_Amount FLOAT,
FOREIGN KEY (car_id) REFERENCES Car (car_id) ON DELETE CASCADE ON UPDATE CASCADE,
FOREIGN KEY (Customer_id) REFERENCES Customer (Customer_id) ON DELETE CASCADE ON UPDATE CASCADE);

INSERT INTO Booking(car_id, Customer_id, Rental_start_date, Rental_end_date , Total_Amount)
VALUES
('1', '1','2025-05-01', '2025-05-30', '150000' ),
('2', '3','2025-05-10', '2025-05-20', '25000' ),
('3', '2', '2025-05-01', '2025-05-16', '30000' ),
('4', '5','2025-05-20', '2025-05-26', '12000' ),
('5', '4','2025-05-01', '2025-05-30', '120000' );

SELECT *FROM Booking;
DROP TABLE Booking;
TRUNCATE TABLE Booking;

--CREATING PAYMENT TABLE;
CREATE TABLE Payment (Payment_id INT IDENTITY(1,1) PRIMARY KEY,Booking_id INT,
Payment_date DATE, Amount FLOAT, Payment_method VARCHAR(50)
FOREIGN KEY (Booking_id) REFERENCES Booking (Booking_id) ON DELETE CASCADE ON UPDATE CASCADE);

INSERT INTO Payment (Booking_id, Payment_date, Amount, Payment_method)
VALUES
('1', '2025-05-01', '150000', 'Bank transfer'),
('2', '2025-05-10', '25000', 'Mobile transfer'),
('3', '2025-05-01', '30000', 'Cash transfer'),
('4', '2025-05-20', '12000', 'Bank transfer'),
('5', '2025-05-01', '120000', 'Bank transfer');


SELECT *FROM Payment;
DROP TABLE Payment;



--CREATING INSURANCE TABLE;
CREATE TABLE Insurance (Insurance_id INT IDENTITY(1,1) PRIMARY KEY, car_id INT,
Insurance_provider VARCHAR(255), Policy_no INT, Start_date DATE, 
End_date DATE
FOREIGN KEY (car_id) REFERENCES Car (car_id) ON DELETE CASCADE ON UPDATE CASCADE);

INSERT INTO Insurance(car_id, Insurance_provider, Policy_no, Start_date, End_date)
VALUES
('1', 'Madson', '012','2025-01-01','2026-01-01'),
('2', 'Fiderity', '016', '2025-01-01','2026-01-01'),
('3', 'Equity', '032', '2025-01-01','2026-01-01'),
('4', 'Oldmutual', '045', '2025-01-01','2026-01-01'),
('5', 'Taifa', '062', '2025-01-01','2026-01-01');

TRUNCATE TABLE Insurance;
SELECT *FROM Insurance;
DROP TABLE Insurance;

--CREATING LOCATION TABLE;
CREATE TABLE Location (Location_id INT IDENTITY(1,1) PRIMARY KEY, car_id INT,
Location_name VARCHAR(255), Address VARCHAR(255),Contact_no VARCHAR(255)
FOREIGN KEY (car_id) REFERENCES Car (car_id) ON DELETE CASCADE ON UPDATE CASCADE);
INSERT INTO Location(car_id, Location_name, Address, Contact_no)
VALUES
('1', 'Meru','Meru town','+265474884'),
('2', 'Nairobi', 'CBD' , '+254858595'),
('3', 'Eldoret' ,'Town', '+254859686'),
('4', 'Nyeri','Gakere','+2548568588'),
('5', 'Nakuru', 'CBD', '+2547373374');

SELECT *FROM Location;

DROP TABLE Location;

--CREATING RESERVATION TABLE;
CREATE TABLE Reservation (Reservation_id INT IDENTITY(1,1) PRIMARY KEY, car_id INT,
Customer_ID INT, Reservatiom_date DATE, Pickup_date DATE,
Return_date DATE
FOREIGN KEY (car_id) REFERENCES Car (car_id) ON DELETE CASCADE ON UPDATE CASCADE,
FOREIGN KEY (Customer_id) REFERENCES Customer (Customer_id) ON DELETE CASCADE ON UPDATE CASCADE);

INSERT INTO Reservation(car_id, Customer_ID, Reservatiom_date, Pickup_date, Return_date)
VALUES
('1', '1', '2025-05-01', '2025-05-02', '2025-05-30'),
('2', '2', '2025-05-10', '2025-05-10', '2025-05-20'),
('3', '3', '2025-05-01', '2025-05-02', '2025-05-16'),
('4', '4', '2025-05-20', '2025-05-20', '2025-05-26'),
('5', '5', '2025-05-01', '2025-05-02', '2025-05-30');

SELECT *FROM Reservation;
DROP TABLE Reservation;

--CREATING MAINTENANCE TABLE;
CREATE TABLE Maintenance (Maintenance_id INT IDENTITY(1,1) PRIMARY KEY, car_id INT,
Maintenace_date DATE,Description VARCHAR(255), 
Cost FLOAT 
FOREIGN KEY (car_id) REFERENCES Car (car_id) ON DELETE CASCADE ON UPDATE CASCADE);

INSERT INTO Maintenance(car_id, Maintenace_date, Description,Cost)
VALUES
('1', '2025-04-01', 'Full service', '20000'),
('2', '2025-02-01', 'Full service', '2100'),
('3', '2025-01-06', 'Full service', '50000'),
('4', '2025-05-01', 'Full service', '15000'),
('5', '2025-03-01', 'Full service', '10000');


DROP TABLE Maintenance;

SELECT *FROM Car;
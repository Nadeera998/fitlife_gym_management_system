
CREATE DATABASE GymDB1;
GO

USE GymDB1;
GO


CREATE TABLE Login (
    id INT PRIMARY KEY IDENTITY(1,1),
    username VARCHAR(50) NOT NULL UNIQUE,
    password VARCHAR(50) NOT NULL,
    userType VARCHAR(20) NOT NULL -- 'admin' or 'member'
);
GO


CREATE TABLE Program (
    Id VARCHAR(10) PRIMARY KEY,
    Name VARCHAR(30) NOT NULL,
    CostPerSession INT NOT NULL,
    Description VARCHAR(100),
    Trainer VARCHAR(30)
);
GO


CREATE TABLE Staff (
    Id INT PRIMARY KEY IDENTITY(1,1),
    Name VARCHAR(50) NOT NULL,
    Gender VARCHAR(10),
    Role VARCHAR(30) NOT NULL,
    Contact VARCHAR(20),
    Email VARCHAR(50),
    Salary DECIMAL(10,2)
);
GO


CREATE TABLE Booking (
    BookingID VARCHAR(10) PRIMARY KEY,
    FullName VARCHAR(100) NOT NULL,
    ContactNumber VARCHAR(20),
    MembershipType VARCHAR(20),
    Program VARCHAR(50),
    StartDate DATE,
    NumberOfSessions INT,
    TotalCost DECIMAL(10,2)
);
GO


INSERT INTO Login (username, password, userType) 
VALUES ('admin', 'admin123', 'admin');
GO


INSERT INTO Login (username, password, userType) 
VALUES 
    ('amal', 'amal123', 'member'),
    ('nimal', 'nimal123', 'member'),
    ('bimal', 'bimal123', 'member');
GO


INSERT INTO Program (Id, Name, CostPerSession, Description, Trainer) 
VALUES 
    ('P001', 'Yoga', 1000, 'Relaxation and flexibility training', 'Nimal'),
    ('P002', 'Weight Training', 1000, 'Build muscle and strength', 'Shehan'),
    ('P003', 'Cardio', 800, 'Cardiovascular fitness exercises', 'Ahinsa'),
    ('P004', 'CrossFit', 1200, 'High-intensity functional training', 'Kalana'),
    ('P005', 'Pilates', 900, 'Core strength and flexibility', 'Suresh');
GO


INSERT INTO Staff (Name, Gender, Role, Contact, Email, Salary) 
VALUES 
    ('Nimali', 'Female', 'Trainer', '0771234567', 'sarah@fitlife.com', 70000),
    ('Shehan', 'Male', 'Trainer', '0772345678', 'mike@fitlife.com', 70000),
    ('Ahinsa', 'Female', 'Trainer', '0773456789', 'lisa@fitlife.com', 70000),
    ('Kalana', 'Male', 'Reception', '0774567890', 'david@fitlife.com', 40000),
    ('Sureshi', 'Female', 'Nutritionist', '0775678901', 'anna@fitlife.com', 60000);
GO


SELECT * FROM Login;

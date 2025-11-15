CREATE DATABASE HospitalDB;
USE HospitalDB;


CREATE TABLE Patients (
    PatientID INT IDENTITY(1,1) PRIMARY KEY,
    Name VARCHAR(100),
    Age INT,
    Address VARCHAR(200) NULL,
    Phone VARCHAR(15) NULL
);


CREATE TABLE Doctors (
    DoctorID INT IDENTITY(1,1) PRIMARY KEY,
    Name VARCHAR(100),
    Specialization VARCHAR(100),
    Phone VARCHAR(15) NULL
);


CREATE TABLE Appointments (
    AppointmentID INT IDENTITY(1,1) PRIMARY KEY,
    PatientID INT,
    DoctorID INT,
    AppointmentDate DATE,
    Remarks VARCHAR(200) NULL,
    FOREIGN KEY (PatientID) REFERENCES Patients(PatientID),
    FOREIGN KEY (DoctorID) REFERENCES Doctors(DoctorID)
);


INSERT INTO Patients (Name, Age, Address, Phone)
VALUES 
('Rohan Singh', 25, 'Jaipur', '9876543210'),
('Priya Mehta', 30, NULL, '9988776655'),  
('Amit Kumar', 40, 'Delhi', NULL);         


INSERT INTO Doctors (Name, Specialization, Phone)
VALUES
('Dr. Sharma', 'Cardiologist', '9811112233'),
('Dr. Verma', 'Orthopedic', NULL),         
('Dr. Ritu', 'Dermatologist', '9777778888');


INSERT INTO Appointments (PatientID, DoctorID, AppointmentDate, Remarks)
VALUES
(1, 1, '2025-02-10', 'Routine checkup'),
(2, 3, '2025-02-11', NULL),                
(3, 2, '2025-02-12', 'Follow-up required');


UPDATE Patients
SET Phone = '9000001111'
WHERE PatientID = 3;


UPDATE Doctors
SET Specialization = 'General Physician'
WHERE DoctorID = 2;


DELETE FROM Appointments
WHERE AppointmentID = 2;


SELECT * FROM Patients;
SELECT * FROM Doctors;
SELECT * FROM Appointments;



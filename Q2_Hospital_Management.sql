
CREATE TABLE aakrisha_Department (
    deptId INT PRIMARY KEY IDENTITY(1,1),
    deptName VARCHAR(100)
);

CREATE TABLE aakrisha_Doctor (
    doctorId INT PRIMARY KEY IDENTITY(1,1),
    name VARCHAR(100),
    phone VARCHAR(20),
    email VARCHAR(100),
    deptId INT,
    FOREIGN KEY (deptId) REFERENCES aakrisha_Department(deptId)
);

CREATE TABLE aakrisha_Specialist (
    specId INT PRIMARY KEY IDENTITY(1,1),
    field VARCHAR(100)
);

CREATE TABLE aakrisha_DoctorSpecialist (
    doctorId INT,
    specId INT,
    PRIMARY KEY (doctorId, specId),
    FOREIGN KEY (doctorId) REFERENCES aakrisha_Doctor(doctorId),
    FOREIGN KEY (specId) REFERENCES aakrisha_Specialist(specId)
);

CREATE TABLE aakrisha_Nurse (
    nurseId INT PRIMARY KEY IDENTITY(1,1),
    name VARCHAR(100),
    phone VARCHAR(20),
    deptId INT,
    FOREIGN KEY (deptId) REFERENCES aakrisha_Department(deptId)
);

CREATE TABLE aakrisha_Patient (
    patientId INT PRIMARY KEY IDENTITY(1,1),
    name VARCHAR(100),
    age INT,
    gender VARCHAR(20),
    phone VARCHAR(20),
    address VARCHAR(200)
);

CREATE TABLE aakrisha_Treatment (
    patientId INT,
    doctorId INT,
    PRIMARY KEY (patientId, doctorId),
    FOREIGN KEY (patientId) REFERENCES aakrisha_Patient(patientId),
    FOREIGN KEY (doctorId) REFERENCES aakrisha_Doctor(doctorId)
);

CREATE TABLE aakrisha_Appointment (
    appId INT PRIMARY KEY IDENTITY(1,1),
    date DATE,
    time TIME,
    patientId INT,
    doctorId INT,
    FOREIGN KEY (patientId) REFERENCES aakrisha_Patient(patientId),
    FOREIGN KEY (doctorId) REFERENCES aakrisha_Doctor(doctorId)
);

CREATE TABLE aakrisha_Room (
    roomId INT PRIMARY KEY IDENTITY(1,1),
    roomNo VARCHAR(20)
);

CREATE TABLE aakrisha_Ward (
    wardId INT PRIMARY KEY IDENTITY(1,1),
    wardName VARCHAR(100)
);

CREATE TABLE aakrisha_Admission (
    admissionId INT PRIMARY KEY IDENTITY(1,1),
    admissionDate DATE,
    dischargeDate DATE,
    patientId INT,
    roomId INT NULL,
    wardId INT NULL,
    FOREIGN KEY (patientId) REFERENCES aakrisha_Patient(patientId),
    FOREIGN KEY (roomId) REFERENCES aakrisha_Room(roomId),
    FOREIGN KEY (wardId) REFERENCES aakrisha_Ward(wardId),
    CHECK (
        (roomId IS NOT NULL AND wardId IS NULL)
        OR
        (roomId IS NULL AND wardId IS NOT NULL)
    )
);

CREATE TABLE aakrisha_Prescription (
    prescId INT PRIMARY KEY IDENTITY(1,1),
    date DATE,
    notes VARCHAR(255),
    patientId INT,
    doctorId INT,
    FOREIGN KEY (patientId) REFERENCES aakrisha_Patient(patientId),
    FOREIGN KEY (doctorId) REFERENCES aakrisha_Doctor(doctorId)
);

CREATE TABLE aakrisha_LabTest (
    testId INT PRIMARY KEY IDENTITY(1,1),
    testName VARCHAR(100),
    result VARCHAR(255),
    testDate DATE,
    patientId INT,
    FOREIGN KEY (patientId) REFERENCES aakrisha_Patient(patientId)
);

CREATE TABLE aakrisha_Bill (
    billId INT PRIMARY KEY IDENTITY(1,1),
    amount DECIMAL(10,2),
    billDate DATE,
    patientId INT,
    FOREIGN KEY (patientId) REFERENCES aakrisha_Patient(patientId)
);

CREATE DATABASE IF NOT EXISTS MediCartDB;
USE MediCartDB;

CREATE TABLE Customer (
    CustomerID INT AUTO_INCREMENT PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Email VARCHAR(100) NOT NULL UNIQUE,
    Address VARCHAR(200)
);

CREATE TABLE Medicine (
    MedicineID INT AUTO_INCREMENT PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    RequiresPrescription BOOLEAN NOT NULL DEFAULT FALSE,
    Price DECIMAL(10, 2) NOT NULL CHECK (Price >= 0),
    ExpiryDate DATE NOT NULL,
    WarehouseID INT
);

CREATE TABLE Warehous (
    WarehouseID INT AUTO_INCREMENT PRIMARY KEY,
    WarehouseName VARCHAR(100) NOT NULL,
    City VARCHAR(50) NOT NULL
);

CREATE TABLE Stock (
    StockID INT AUTO_INCREMENT PRIMARY KEY,
    MedicineID INT NOT NULL,
    WarehouseID INT NOT NULL,
    QuantityAvailable INT NOT NULL CHECK (QuantityAvailable >= 0),
    CONSTRAINT fk_stock_medicine FOREIGN KEY (MedicineID) REFERENCES Medicine(MedicineID),
    CONSTRAINT fk_stock_warehous FOREIGN KEY (WarehouseID) REFERENCES Warehous(WarehouseID)
);

CREATE TABLE Prescription (
    PrescriptionID INT AUTO_INCREMENT PRIMARY KEY,
    CustomerID INT NOT NULL,
    DocumentPath VARCHAR(200) NOT NULL,
    VerifiedBy INT,
    VerifiedOn DATETIME,
    Status VARCHAR(20) NOT NULL DEFAULT 'Pending',
    CONSTRAINT fk_prescription_customer FOREIGN KEY (CustomerID) REFERENCES Customer(CustomerID)
);

CREATE TABLE `Order` (
    OrderID INT AUTO_INCREMENT PRIMARY KEY,
    CustomerID INT NOT NULL,
    OrderDate DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PrescriptionID INT,
    Status VARCHAR(20) NOT NULL DEFAULT 'Placed',
    TotalAmount DECIMAL(10, 2) NOT NULL,
    CONSTRAINT fk_order_customer FOREIGN KEY (CustomerID) REFERENCES Customer(CustomerID),
    CONSTRAINT fk_order_prescription FOREIGN KEY (PrescriptionID) REFERENCES Prescription(PrescriptionID)
);

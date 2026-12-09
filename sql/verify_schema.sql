USE MediCartDB;

INSERT INTO Customer (FirstName, LastName, Email, Address) VALUES ('Kiran', 'Rao', 'kiran.rao@gmail.com', '12 Residency Rd, Bengaluru');
INSERT INTO Customer (FirstName, LastName, Email, Address) VALUES ('Kiran', 'Rao', 'aarav.nair@gmail.com', '12 Residency Rd, Bengaluru');

INSERT INTO Medicine (Name, RequiresPrescription, Price, ExpiryDate, WarehouseID) VALUES ('Zincovit Tablet', FALSE, 105.00, '2027-12-31', 1);
INSERT INTO Medicine (Name, RequiresPrescription, Price, ExpiryDate, WarehouseID) VALUES ('Bad Price Med', FALSE, -15.00, '2027-12-31', 1);

INSERT INTO Stock (MedicineID, WarehouseID, QuantityAvailable) VALUES (1, 3, 50);
INSERT INTO Stock (MedicineID, WarehouseID, QuantityAvailable) VALUES (1, 3, -5);

INSERT INTO Medicine (Name, Price, ExpiryDate, WarehouseID) VALUES ('Vitamin C 500mg', 75.00, '2028-02-15', 2);
INSERT INTO Medicine (Name, RequiresPrescription, Price, ExpiryDate, WarehouseID) VALUES ('Vitamin C Invalid', NULL, 75.00, '2028-02-15', 2);

INSERT INTO Prescription (CustomerID, DocumentPath) VALUES (1, 'uploads/rx_verify_01.pdf');
INSERT INTO Prescription (CustomerID, DocumentPath, Status) VALUES (1, 'uploads/rx_verify_02.pdf', NULL);

INSERT INTO `Order` (CustomerID, PrescriptionID, TotalAmount) VALUES (1, 1, 320.00);
INSERT INTO `Order` (CustomerID, PrescriptionID, Status, TotalAmount) VALUES (1, 1, NULL, 320.00);

INSERT INTO Stock (MedicineID, WarehouseID, QuantityAvailable) VALUES (2, 2, 30);
INSERT INTO Stock (MedicineID, WarehouseID, QuantityAvailable) VALUES (99999, 2, 30);

INSERT INTO Stock (MedicineID, WarehouseID, QuantityAvailable) VALUES (2, 4, 25);
INSERT INTO Stock (MedicineID, WarehouseID, QuantityAvailable) VALUES (2, 99999, 25);

INSERT INTO Prescription (CustomerID, DocumentPath) VALUES (2, 'uploads/rx_verify_03.pdf');
INSERT INTO Prescription (CustomerID, DocumentPath) VALUES (99999, 'uploads/rx_verify_04.pdf');

INSERT INTO `Order` (CustomerID, PrescriptionID, TotalAmount) VALUES (2, 2, 195.00);
INSERT INTO `Order` (CustomerID, PrescriptionID, TotalAmount) VALUES (99999, 2, 195.00);

INSERT INTO `Order` (CustomerID, PrescriptionID, TotalAmount) VALUES (3, 3, 410.00);
INSERT INTO `Order` (CustomerID, PrescriptionID, TotalAmount) VALUES (3, 99999, 410.00);

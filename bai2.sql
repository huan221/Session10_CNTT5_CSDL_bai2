DROP TABLE IF EXISTS Patients;

CREATE TABLE Patients (
    Patient_ID INT AUTO_INCREMENT PRIMARY KEY,
    Full_Name VARCHAR(100),
    Phone VARCHAR(15),
    Age INT,
    Address VARCHAR(255)
);

DELIMITER //

DROP PROCEDURE IF EXISTS SeedPatients //

CREATE PROCEDURE SeedPatients()
BEGIN
    DECLARE i INT DEFAULT 1;

    WHILE i <= 500000 DO
        INSERT INTO Patients (Full_Name, Phone, Age, Address)
        VALUES (
            CONCAT('Patient ', i),
            CONCAT('09', LPAD(i, 8, '0')),
            FLOOR(RAND() * 100),
            'Ho Chi Minh City'
        );

        SET i = i + 1;
    END WHILE;
END //

DELIMITER ;

CALL SeedPatients();

SET profiling = 1;

SELECT * 
FROM Patients
WHERE Phone = '0900000123';

SHOW PROFILES;

EXPLAIN SELECT * 
FROM Patients
WHERE Phone = '0900000123';

CREATE INDEX idx_phone ON Patients(Phone);

SET profiling = 1;

SELECT * 
FROM Patients
WHERE Phone = '0900000123';

SHOW PROFILES;

EXPLAIN SELECT * 
FROM Patients
WHERE Phone = '0900000123';

DELIMITER //

DROP PROCEDURE IF EXISTS InsertTest //

CREATE PROCEDURE InsertTest()
BEGIN
    DECLARE i INT DEFAULT 1;

    WHILE i <= 1000 DO
        INSERT INTO Patients (Full_Name, Phone, Age, Address)
        VALUES (
            CONCAT('New Patient ', i),
            CONCAT('08', LPAD(i, 8, '0')),
            FLOOR(RAND() * 100),
            'Ha Noi'
        );

        SET i = i + 1;
    END WHILE;
END //

DELIMITER ;

DROP INDEX idx_phone ON Patients;

SET profiling = 1;

CALL InsertTest();

SHOW PROFILES;

CREATE INDEX idx_phone ON Patients(Phone);

SET profiling = 1;

CALL InsertTest();

SHOW PROFILES;

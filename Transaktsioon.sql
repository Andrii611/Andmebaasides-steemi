CREATE DATABASE transaktsioonIKT;
USE transaktsioonIKT;

CREATE TABLE tblProduct (
ProductId INT PRIMARY KEY,
Name VARCHAR(50),
UnitPrice INT,
QtyAvailable INT);

INSERT INTO tblProduct (ProductId, Name, UnitPrice, QtyAvailable)
VALUES (1, 'Laptops', 2340, 100),
(2, 'Desktops', 3467, 20);

Begin transaction
update tblProduct set QtyAvailable = 200 where ProductId = 1

select * from tblProduct

CREATE TABLE tblPhysicalAddress (
AddressId INT,
EmployeeNumber INT,
HouseNumber VARCHAR(10),
StreetAddress VARCHAR(100),
City VARCHAR(50),
PostalCode VARCHAR(20));

INSERT INTO tblPhysicalAddress
VALUES (1, 101, '#10', 'King Street', 'LONDOON', 'CR27DW');

DROP TABLE tblPhysicalAddress
DROP TABLE tblMailingAddress


CREATE TABLE tblMailingAddress (
AddressId INT,
EmployeeNumber INT,
HouseNumber VARCHAR(10),
StreetAddress VARCHAR(100),
City VARCHAR(50),
PostalCode VARCHAR(20));

INSERT INTO tblMailingAddress
VALUES (1, 101, '#10', 'King Street', 'LONDOON', 'CR27DW');


ALTER PROCEDURE spUpdateAddress
AS
BEGIN
BEGIN TRY
BEGIN TRANSACTION
UPDATE tblMailingAddress
SET City = 'LONDON1'
WHERE AddressId = 1 AND EmployeeNumber = 101
UPDATE tblPhysicalAddress
SET City = 'LONDON LONDON'
WHERE AddressId = 1 AND EmployeeNumber = 101
COMMIT TRANSACTION
END TRY
BEGIN CATCH
ROLLBACK TRANSACTION
END CATCH
END

EXEC spUpdateAddress

select * from tblPhysicalAddress
select * from tblMailingAddress


CREATE TABLE tblArveldusarve (
KontoId INT NOT NULL PRIMARY KEY,
KliendiNumber INT,
Omanik NVARCHAR(30),
Saldo DECIMAL(10,2) CHECK (Saldo >= 0));

INSERT INTO tblArveldusarve
VALUES (1, 201, N'Mari Maasikas', 500.00);

CREATE TABLE tblHoiusarve (
KontoId INT NOT NULL PRIMARY KEY,
KliendiNumber INT,
Omanik NVARCHAR(30),
Saldo DECIMAL(10,2) CHECK (Saldo >= 0));

INSERT INTO tblHoiusarve
VALUES (1, 201, N'Mari Maasikas', 1000.00);

select * from tblArveldusarve
select * from tblHoiusarve

CREATE PROCEDURE spUlekanne
AS
BEGIN
BEGIN TRY
BEGIN TRANSACTION
  UPDATE tblHoiusarve
  SET Saldo = Saldo + 200
  WHERE KliendiNumber = 201

  UPDATE tblArveldusarve
  SET Saldo = Saldo - 200
  WHERE KliendiNumber = 201
     COMMIT TRANSACTION
  END TRY
  BEGIN CATCH
     ROLLBACK TRANSACTION
  END CATCH
END


EXEC spUlekanne;


SELECT * FROM tblArveldusarve;
SELECT * FROM tblHoiusarve;

ALTER PROCEDURE spUlekanne
AS
BEGIN
BEGIN TRY
BEGIN TRANSACTION
   UPDATE tblHoiusarve
   SET Saldo = Saldo + 1000
   WHERE KliendiNumber = 201

   UPDATE tblArveldusarve
   SET Saldo = Saldo - 1000
   WHERE KliendiNumber = 201
      COMMIT TRANSACTION
   END TRY
   BEGIN CATCH
      ROLLBACK TRANSACTION
   END CATCH
END

EXEC spUlekanne;

SELECT * FROM tblArveldusarve;
SELECT * FROM tblHoiusarve;

UPDATE tblHoiusarve
SET Saldo = Saldo + 1000
WHERE KliendiNumber = 201

UPDATE tblArveldusarve
SET Saldo = Saldo - 1000
WHERE KliendiNumber = 201

SELECT * FROM tblArveldusarve;
SELECT * FROM tblHoiusarve;

ALTER PROCEDURE spUlekanne
  @Summa DECIMAL(10,2)
AS
BEGIN
BEGIN TRY
BEGIN TRANSACTION
   UPDATE tblHoiusarve
   SET Saldo = Saldo + @Summa
   WHERE KliendiNumber = 201

   UPDATE tblArveldusarve
   SET Saldo = Saldo - @Summa
   WHERE KliendiNumber = 201
      COMMIT TRANSACTION
   END TRY
   BEGIN CATCH
      ROLLBACK TRANSACTION
   END CATCH
END

EXEC spUlekanne @Summa = 50;'


CREATE DATABASE IF NOT EXISTS Transaktsioonid;
USE Transaktsioonid;

-- OSA 1

CREATE TABLE tblMailingAddress (
    AddressId INT PRIMARY KEY,
    EmployeeNumber INT,
    HouseNumber VARCHAR(50),
    StreetAddress VARCHAR(50),
    City VARCHAR(10),
    PostalCode VARCHAR(50)
) ENGINE=InnoDB;

CREATE TABLE tblPhysicalAddress (
    AddressId INT PRIMARY KEY,
    EmployeeNumber INT,
    HouseNumber VARCHAR(50),
    StreetAddress VARCHAR(50),
    City VARCHAR(10),
    PostalCode VARCHAR(50)
) ENGINE=InnoDB;

INSERT INTO tblMailingAddress VALUES
(1, 101, '#10', 'King Street', 'Londoon', 'CR27DW');

INSERT INTO tblPhysicalAddress VALUES
(1, 101, '#10', 'King Street', 'Londoon', 'CR27DW');

SELECT * FROM tblMailingAddress;
SELECT * FROM tblPhysicalAddress;

DELIMITER //

CREATE PROCEDURE spUpdateAddress()
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
    END;

    START TRANSACTION;

    UPDATE tblMailingAddress
    SET City = 'LONDON'
    WHERE EmployeeNumber = 101;

    UPDATE tblPhysicalAddress
    SET City = 'LONDON'
    WHERE EmployeeNumber = 101;

    COMMIT;
END //

DELIMITER ;

CALL spUpdateAddress();

SELECT * FROM tblMailingAddress;
SELECT * FROM tblPhysicalAddress;

DROP PROCEDURE IF EXISTS spUpdateAddress;

DELIMITER //

CREATE PROCEDURE spUpdateAddress()
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
    END;

    START TRANSACTION;

    UPDATE tblMailingAddress
    SET City = 'LONDON12'
    WHERE EmployeeNumber = 101;

    UPDATE tblPhysicalAddress
    SET City = 'LONDON LONDON'
    WHERE EmployeeNumber = 101;

    COMMIT;
END //

DELIMITER ;

CALL spUpdateAddress();

SELECT * FROM tblMailingAddress;
SELECT * FROM tblPhysicalAddress;


-- OSA 2

CREATE TABLE tblArveldusarve (
    KontoId INT PRIMARY KEY,
    KliendiNr INT,
    Omanik VARCHAR(30),
    Saldo DECIMAL(10,2),
    CHECK (Saldo >= 0)
) ENGINE=InnoDB;

CREATE TABLE tblHoiusarve (
    KontoId INT PRIMARY KEY,
    KliendiNr INT,
    Omanik VARCHAR(30),
    Saldo DECIMAL(10,2),
    CHECK (Saldo >= 0)
) ENGINE=InnoDB;

INSERT INTO tblArveldusarve VALUES
(1, 201, 'Mari Maasikas', 500.00);

INSERT INTO tblHoiusarve VALUES
(1, 201, 'Mari Maasikas', 1000.00);

SELECT * FROM tblArveldusarve;
SELECT * FROM tblHoiusarve;

DELIMITER //

CREATE PROCEDURE spUlekanne()
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
    END;

    START TRANSACTION;

    UPDATE tblHoiusarve
    SET Saldo = Saldo + 200
    WHERE KliendiNr = 201;

    UPDATE tblArveldusarve
    SET Saldo = Saldo - 200
    WHERE KliendiNr = 201;

    COMMIT;
END //

DELIMITER ;

CALL spUlekanne();

SELECT * FROM tblArveldusarve;
SELECT * FROM tblHoiusarve;

DROP PROCEDURE IF EXISTS spUlekanne;

DELIMITER //

CREATE PROCEDURE spUlekanne()
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
    END;

    START TRANSACTION;

    UPDATE tblHoiusarve
    SET Saldo = Saldo + 1000
    WHERE KliendiNr = 201;

    UPDATE tblArveldusarve
    SET Saldo = Saldo - 1000
    WHERE KliendiNr = 201;

    COMMIT;
END //

DELIMITER ;

CALL spUlekanne();

SELECT * FROM tblArveldusarve;
SELECT * FROM tblHoiusarve;

UPDATE tblHoiusarve
SET Saldo = Saldo + 1000
WHERE KliendiNr = 201;

UPDATE tblArveldusarve
SET Saldo = Saldo - 1000
WHERE KliendiNr = 201;

SELECT * FROM tblArveldusarve;
SELECT * FROM tblHoiusarve;

DROP PROCEDURE IF EXISTS spUlekanne;

DELIMITER //

CREATE PROCEDURE spUlekanne(IN pSumma DECIMAL(10,2))
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
    END;

    START TRANSACTION;

    UPDATE tblHoiusarve
    SET Saldo = Saldo + pSumma
    WHERE KliendiNr = 201;

    UPDATE tblArveldusarve
    SET Saldo = Saldo - pSumma
    WHERE KliendiNr = 201;

    COMMIT;
END //

DELIMITER ;

CALL spUlekanne(50);

SELECT * FROM tblArveldusarve;
SELECT * FROM tblHoiusarve;


-- OSA 3

CREATE TABLE tblLadu (
    LaduId INT PRIMARY KEY,
    Toode VARCHAR(20),
    Kogus INT CHECK (Kogus >= 0),
    Hind DECIMAL(10,2)
) ENGINE=InnoDB;

CREATE TABLE tblTellimus (
    TellimusId INT PRIMARY KEY,
    Toode VARCHAR(20),
    Kogus INT CHECK (Kogus >= 0),
    Hind DECIMAL(10,2)
) ENGINE=InnoDB;

INSERT INTO tblLadu VALUES
(1, 'Arvuti', 10, 800),
(2, 'Hiir', 20, 15),
(3, 'Klaviatuur', 15, 30);

INSERT INTO tblTellimus VALUES
(1, 'Arvuti', 1, 800),
(2, 'Hiir', 2, 15),
(3, 'Klaviatuur', 1, 30);

SELECT * FROM tblLadu;
SELECT * FROM tblTellimus;

DELIMITER //

CREATE PROCEDURE spLisaTellimus(IN pKogus INT)
BEGIN
    DECLARE vViga TEXT;

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        GET DIAGNOSTICS CONDITION 1 vViga = MESSAGE_TEXT;
        ROLLBACK;
        SELECT vViga AS Viga;
    END;

    START TRANSACTION;

    UPDATE tblTellimus
    SET Kogus = Kogus + pKogus
    WHERE TellimusId = 1;

    UPDATE tblLadu
    SET Kogus = Kogus - pKogus
    WHERE LaduId = 1;

    COMMIT;

    SELECT 'Tellimus õnnestus!' AS Tulemus;
END //

DELIMITER ;

-- Edukas käivitamine

CALL spLisaTellimus(2);

SELECT * FROM tblLadu;
SELECT * FROM tblTellimus;

-- Ebaõnnestunud käivitamine

CALL spLisaTellimus(100);

SELECT * FROM tblLadu;
SELECT * FROM tblTellimus;


SELECT * FROM tblArveldusarve;
SELECT * FROM tblHoiusarve;

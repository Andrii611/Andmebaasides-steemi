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

EXEC spUlekanne @Summa = 50;

SELECT * FROM tblArveldusarve;
SELECT * FROM tblHoiusarve;

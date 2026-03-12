--CREATE DATABASE SailClubNormal

--Boat tables
--DROP TABLE IF EXISTS BoatTypes;
CREATE TABLE BoatTypes(
	TheBoatType_Id int PRIMARY KEY,
	TheBoatType_Name varchar(20));

INSERT INTO BoatTypes
VALUES (1, 'TERA'),
(2, 'FEVA'),
(3, 'LASERJOLLE'),
(4, 'EUROPAJOLLE'),
(5, 'SNIPEJOLLE'),
(6, 'WAYFARER'),
(7, 'LYNÆS');

--SELECT * FROM BoatTypes;

--DROP TABLE IF EXISTS Models;
CREATE TABLE Models(
	Model_Id int PRIMARY KEY,
	Model_Draft int NOT NULL,
	Model_Width int NOT NULL,
	Model_Length int NOT NULL,
	Model_YearOfConstruction int NOT NULL);

INSERT INTO Models
VALUES (1, 32, 23, 33, 1982),
(2, 30, 20, 30, 2000);

--DROP TABLE IF EXISTS Boats;
CREATE TABLE Boats(
	Boat_Id int NOT NULL,
	Boat_SailNumber varchar(7) NOT NULL PRIMARY KEY,
	Boat_Model_Id int NOT NULL,
	Boat_EngineInfo varchar(50),
	Boat_TheBoatType_Id int
	FOREIGN KEY (Boat_Model_Id) REFERENCES Models (Model_Id),
	FOREIGN KEY (Boat_TheBoatType_Id) REFERENCES BoatTypes (TheBoatType_Id)
	);

INSERT INTO Boats
VALUES (1, '16-1111', 1, 'Good', 1),
(2, '16-2222', 2, 'Good', 2),
(3, '16-3333', 2, 'Good', 3);

SELECT * FROM Boats;
SELECT * FROM Models;

SELECT * FROM Boats b
INNER JOIN Models m
ON b.Boat_Model_Id = m.Model_Id
ORDER BY b.Boat_Id;

--Member tables
--DROP TABLE IF EXISTS MemberTypes;
CREATE TABLE MemberTypes(
	TheMemberType_Id int PRIMARY KEY,
	TheMemberType_Name nvarchar(10));


INSERT INTO MemberTypes
VALUES (1, 'Junior'),
(2, 'Adult'),
(3, 'Senior');

--DROP TABLE IF EXISTS MemberRoles;
CREATE TABLE MemberRoles(
	TheMemberRole_Id int PRIMARY KEY,
	TheMemberRole_Name nvarchar(10));

INSERT INTO MemberRoles
VALUES (1, 'Admin'),
(2, 'Member'),
(3, 'Chairman');

--DROP TABLE IF EXISTS Members;
CREATE TABLE Members(
	Member_Id int,
	Member_FirstName nvarchar(20),
	Member_SurName nvarchar(20),
	Member_PhoneNumber nvarchar(8) PRIMARY KEY,
	Member_Address nvarchar(30),
	Member_City nvarchar(20),
	Member_Mail nvarchar(30),
	Member_TheMemberType_Id int,
	Member_TheMemberRole_Id int,
	FOREIGN KEY (Member_TheMemberType_Id) REFERENCES MemberTypes (TheMemberType_Id),
	FOREIGN KEY (Member_TheMemberRole_Id) REFERENCES MemberRoles (TheMemberRole_Id)
	);

INSERT INTO Members
VALUES (1, 'Poul', 'Hansen', '10101010', 'Gade 123', 'København', 'Mail01@gmail.dk', 1, 1),
(2, 'Per', 'Hansen', '20202020', 'Gade 123', 'København', 'Mail02@gmail.dk', 2, 2);

SELECT * FROM Members;
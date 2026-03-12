--CREATE DATABASE SailClub2026

--Boat tables
--DROP TABLE IF EXISTS BoatTypes;
CREATE TABLE BoatTypes(
	TheBoatType_Id int PRIMARY KEY,
	TheBoatType_Name varchar(20));

--SELECT * FROM BoatTypes;

--DROP TABLE IF EXISTS Models;
CREATE TABLE Models(
	Model_Id int PRIMARY KEY,
	Model_Draft int NOT NULL,
	Model_Width int NOT NULL,
	Model_Length int NOT NULL,
	Model_YearOfConstruction int NOT NULL);



--DROP TABLE IF EXISTS Boats;
CREATE TABLE Boats(
	Boat_Id int NOT NULL,
	Boat_SailNumber nvarchar(7) NOT NULL PRIMARY KEY,
	Boat_Model_Id int NOT NULL,
	Boat_EngineInfo nvarchar(50),
	Boat_TheBoatType_Id int
	FOREIGN KEY (Boat_Model_Id) REFERENCES Models (Model_Id),
	FOREIGN KEY (Boat_TheBoatType_Id) REFERENCES BoatTypes (TheBoatType_Id)
	);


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




SELECT * FROM MemberTypes;

--DROP TABLE IF EXISTS MemberRoles;
CREATE TABLE MemberRoles(
	TheMemberRole_Id int PRIMARY KEY,
	TheMemberRole_Name nvarchar(10));


SELECT * FROM MemberRoles;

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



SELECT * FROM Members;

--Booking tables
--DROP TABLE IF EXISTS Bookings;
CREATE TABLE Bookings(
	Booking_Id int,
	Booking_StartDate date,
	Booking_EndDate date,
	Booking_Destionation nvarchar(20),
	Booking_Member_PhoneNumber nvarchar(8),
	Booking_Boat_SailNumber nvarchar(7),
	FOREIGN KEY (Booking_Member_PhoneNumber) REFERENCES Members (Member_PhoneNumber) ON UPDATE CASCADE,
	FOREIGN KEY (Booking_Boat_SailNumber) REFERENCES Boats (Boat_SailNumber)
	);

SELECT * FROM Bookings;
SELECT * FROM Members;
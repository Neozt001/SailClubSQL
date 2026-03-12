-- 1.
UPDATE Members
SET Member_Mail = 'newmail01@mail.com',
Member_PhoneNumber = '30303030'
WHERE Member_Id = 1;

UPDATE Bookings
SET Booking_Member_PhoneNumber = '30303030'
WHERE Booking_Id = 1;

-- 2.
DELETE FROM Bookings 
WHERE Booking_Id = 1;

-- 3. 
SELECT * FROM Members;

-- 4. 
SELECT *
FROM Bookings, Members, Boats
WHERE Booking_Member_PhoneNumber = Member_PhoneNumber AND Booking_Boat_SailNumber = Boat_SailNumber;

-- 6.
SELECT Member_FirstName
FROM Members
SELECT Member_SurName
FROM Members
SELECT Member_PhoneNumber
FROM Members

--7.
SELECT COUNT(Booking_Boat_SailNumber ) AS 'Number of bookings'
FROM Bookings
GROUP BY Booking_Boat_SailNumber;

--8.
SELECT Count(*) AS 'Active bookings'
FROM Bookings
WHERE CURRENT_TIMESTAMP between Booking_StartDate AND Booking_EndDate;

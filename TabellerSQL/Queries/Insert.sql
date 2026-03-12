INSERT INTO BoatTypes
VALUES (1, 'TERA'),
(2, 'FEVA'),
(3, 'LASERJOLLE'),
(4, 'EUROPAJOLLE'),
(5, 'SNIPEJOLLE'),
(6, 'WAYFARER'),
(7, 'LYNÆS');

INSERT INTO Models
VALUES (1, 32, 23, 33, 1982),
(2, 30, 20, 30, 2000);

INSERT INTO Boats
VALUES (1, '16-1111', 1, 'Good', 1),
(2, '16-2222', 2, 'Good', 2),
(3, '16-3333', 2, 'Good', 3);

INSERT INTO MemberTypes
VALUES (1, 'Junior'),
(2, 'Adult'),
(3, 'Senior');

INSERT INTO MemberRoles
VALUES (1, 'Admin'),
(2, 'Member'),
(3, 'Chairman');

INSERT INTO Members
VALUES (1, 'Poul', 'Hansen', '10101010', 'Gade 123', 'København', 'Mail01@gmail.dk', 1, 1),
(2, 'Per', 'Hansen', '20202020', 'Gade 123', 'København', 'Mail02@gmail.dk', 2, 2);

INSERT INTO Bookings
VALUES (1, '2020-01-01', '2020-02-02', 'Destination A', '10101010', '16-1111');
INSERT INTO Bookings 
VALUES (2, '2020-01-01', '2020-02-02', 'Destination A', '10101010', '16-1111');
INSERT INTO Bookings 
VALUES (3, GETDATE(), '2020-02-02', 'Destination A', '10101010', '16-1111');
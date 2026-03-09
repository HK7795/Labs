CREATE TABLE Guests(
	GuestID SERIAL PRIMARY KEY NOT NULL UNIQUE,
	Firstname VARCHAR(50) NOT NULL,
	Lastname VARCHAR(50) NOT NULL,
	MobNo NUMERIC NOT NULL,
	EmailID VARCHAR(50)
);

CREATE TABLE Rooms (
    RoomID INT PRIMARY KEY UNIQUE,
    RoomType VARCHAR(50) NOT NULL,
    PricePerNight INT,
    Capacity INT,
    AvailabilityStatus BOOLEAN
);

CREATE TABLE Reservations (
    ReservationID INT PRIMARY KEY,
    GuestID INT,
    RoomID INT,
    CheckInDate DATE NOT NULL,
    CheckOutDate DATE NOT NULL,
    CONSTRAINT FK_Guest FOREIGN KEY (GuestID) REFERENCES Guests(GuestID),
    CONSTRAINT FK_Room FOREIGN KEY (RoomID) REFERENCES Rooms(RoomID)
);
INSERT INTO Guests(GuestID, Firstname, Lastname, MobNo, EmailID) VALUES( 001, 'H', 'K', 123456789, 'hk@gogel.com');
INSERT INTO Guests(GuestID, Firstname, Lastname, MobNo, EmailID) VALUES( 002, 'A', 'B', 2345678901, 'ab@gogel.com'),( 003, 'C', 'D', 3456789012, 'cd@gogel.com'),( 004, 'E', 'F', 4567890123, 'ef@gogel.com'),( 005, 'G', 'H', 5678901234, 'gh@gogel.com');


INSERT INTO Rooms(RoomID, RoomType, PricePerNight, Capacity, AvailabilityStatus) VALUES(010, '2 BEDS', 10, 2, TRUE);
INSERT INTO Rooms(RoomID, RoomType, PricePerNight, Capacity, AvailabilityStatus) VALUES(011, '1 BED', 120, 2, TRUE),(012, '5 BEDS', 110, 5, FALSE),(013, '1 BED', 150, 1, TRUE),(014, '3 BEDS', 170, 3, FALSE);

INSERT INTO Reservations(ReservationID, GuestID, RoomID, CheckInDate, CheckOutDate) VALUES( 100, '2025-01-12', '2025-01-22');
INSERT INTO Reservations(ReservationID, GuestID, RoomID, CheckInDate, CheckOutDate) VALUES( 101, 002, 011, '2025-01-12', '2025-01-22'),( 111, 003, 010, '2025-01-12', '2025-01-22'),( 115, 004, 012, '2025-01-12', '2025-01-22'),( 118, 005, 013, '2025-01-12', '2025-01-22');




SELECT * FROM Guests;
SELECT * FROM Rooms;
SELECT * FROM Reservations;
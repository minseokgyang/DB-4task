CREATE TABLE PetOwners(
	ownerID INT auto_increment primary key,
    name VARCHAR(100) NOT NULL,
    contact VARCHAR(255)
);

CREATE TABLE Pets(
	petID INT auto_increment primary key,
    ownerID INT NOT NULL,
    name VARCHAR(3) NOT NULL,
    species VARCHAR(10),
    breed VARCHAR(10),
    foreign key(ownerID) references PetOwners(ownerID)
);

CREATE TABLE Rooms(
	roomID INT auto_increment primary key,
    roomNumber INT,
    roomType VARCHAR(10),
    pricePerNight INT
);

CREATE TABLE Reservations (
    reservationID INT AUTO_INCREMENT PRIMARY KEY,
    petID INT NOT NULL,
    roomID INT NOT NULL,
    startDate DATE NOT NULL,
    endDate DATE NOT NULL,
    FOREIGN KEY (petID) REFERENCES Pets(petID),
    FOREIGN KEY (roomID) REFERENCES Rooms(roomID)
);

CREATE TABLE Services (
    serviceID INT AUTO_INCREMENT PRIMARY KEY,
    reservationID INT NOT NULL,
    serviceName VARCHAR(100),
    servicePrice DECIMAL(10,2),
    FOREIGN KEY (reservationID) REFERENCES Reservations(reservationID)
);
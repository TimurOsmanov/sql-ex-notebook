DROP TABLE IF EXISTS Pass_in_trip;
DROP TABLE IF EXISTS Trip;
DROP TABLE IF EXISTS Passenger;
DROP TABLE IF EXISTS Company;


CREATE TABLE Company (
    ID_comp INTEGER PRIMARY KEY,
    name TEXT NOT NULL
);

CREATE TABLE Passenger (
    ID_psg INTEGER PRIMARY KEY,
    name TEXT NOT NULL
);

CREATE TABLE Trip (
    trip_no INTEGER PRIMARY KEY,
    ID_comp INTEGER NOT NULL,
    plane TEXT NOT NULL,
    town_from TEXT NOT NULL,
    town_to TEXT NOT NULL,
    time_out TEXT NOT NULL,
    time_in TEXT NOT NULL,
    FOREIGN KEY (ID_comp) REFERENCES Company(ID_comp)
);

CREATE TABLE Pass_in_trip (
    trip_no INTEGER NOT NULL,
    date TEXT NOT NULL,
    ID_psg INTEGER NOT NULL,
    place TEXT NOT NULL,
    PRIMARY KEY (trip_no, date, ID_psg),
    FOREIGN KEY (trip_no) REFERENCES Trip(trip_no),
    FOREIGN KEY (ID_psg) REFERENCES Passenger(ID_psg)
);

-- Company
INSERT INTO Company VALUES(1, 'Don_avia');
INSERT INTO Company VALUES(2, 'Aeroflot');
INSERT INTO Company VALUES(3, 'Dale_avia');
INSERT INTO Company VALUES(4, 'air_France');
INSERT INTO Company VALUES(5, 'British_AW');

-- Passenger
INSERT INTO Passenger VALUES(1, 'Bruce Willis');
INSERT INTO Passenger VALUES(2, 'George Clooney');
INSERT INTO Passenger VALUES(3, 'Kevin Costner');
INSERT INTO Passenger VALUES(4, 'Donald Sutherland');
INSERT INTO Passenger VALUES(5, 'Jennifer Lopez');
INSERT INTO Passenger VALUES(6, 'Ray Liotta');
INSERT INTO Passenger VALUES(7, 'Samuel L. Jackson');
INSERT INTO Passenger VALUES(8, 'Nikole Kidman');
INSERT INTO Passenger VALUES(9, 'Alan Rickman');
INSERT INTO Passenger VALUES(10, 'Kurt Russell');
INSERT INTO Passenger VALUES(11, 'Harrison Ford');
INSERT INTO Passenger VALUES(12, 'Russell Crowe');
INSERT INTO Passenger VALUES(13, 'Steve Martin');
INSERT INTO Passenger VALUES(14, 'Michael Caine');
INSERT INTO Passenger VALUES(15, 'Angelina Jolie');
INSERT INTO Passenger VALUES(16, 'Mel Gibson');
INSERT INTO Passenger VALUES(17, 'Michael Douglas');
INSERT INTO Passenger VALUES(18, 'John Travolta');
INSERT INTO Passenger VALUES(19, 'Sylvester Stallone');
INSERT INTO Passenger VALUES(20, 'Tommy Lee Jones');
INSERT INTO Passenger VALUES(21, 'Catherine Zeta-Jones');
INSERT INTO Passenger VALUES(22, 'Antonio Banderas');
INSERT INTO Passenger VALUES(23, 'Kim Basinger');
INSERT INTO Passenger VALUES(24, 'Sam Neill');
INSERT INTO Passenger VALUES(25, 'Gary Oldman');
INSERT INTO Passenger VALUES(26, 'Clint Eastwood');
INSERT INTO Passenger VALUES(27, 'Brad Pitt');
INSERT INTO Passenger VALUES(28, 'Johnny Depp');
INSERT INTO Passenger VALUES(29, 'Pierce Brosnan');
INSERT INTO Passenger VALUES(30, 'Sean Connery');
INSERT INTO Passenger VALUES(31, 'Bruce Willis');
INSERT INTO Passenger VALUES(37, 'Mullah Omar');

-- Trip
INSERT INTO Trip VALUES(1100, 4, 'Boeing', 'Rostov', 'Paris', '1900-01-01 14:30:00', '1900-01-01 17:50:00');
INSERT INTO Trip VALUES(1101, 4, 'Boeing', 'Paris', 'Rostov', '1900-01-01 08:12:00', '1900-01-01 11:45:00');
INSERT INTO Trip VALUES(1123, 3, 'TU-154', 'Rostov', 'Vladivostok', '1900-01-01 16:20:00', '1900-01-01 03:40:00');
INSERT INTO Trip VALUES(1124, 3, 'TU-154', 'Vladivostok', 'Rostov', '1900-01-01 09:00:00', '1900-01-01 19:50:00');
INSERT INTO Trip VALUES(1145, 2, 'IL-86', 'Moscow', 'Rostov', '1900-01-01 09:35:00', '1900-01-01 11:23:00');
INSERT INTO Trip VALUES(1146, 2, 'IL-86', 'Rostov', 'Moscow', '1900-01-01 17:55:00', '1900-01-01 20:01:00');
INSERT INTO Trip VALUES(1181, 1, 'TU-134', 'Rostov', 'Moscow', '1900-01-01 06:12:00', '1900-01-01 08:01:00');
INSERT INTO Trip VALUES(1182, 1, 'TU-134', 'Moscow', 'Rostov', '1900-01-01 12:35:00', '1900-01-01 14:30:00');
INSERT INTO Trip VALUES(1187, 1, 'TU-134', 'Rostov', 'Moscow', '1900-01-01 15:42:00', '1900-01-01 17:39:00');
INSERT INTO Trip VALUES(1188, 1, 'TU-134', 'Moscow', 'Rostov', '1900-01-01 22:50:00', '1900-01-01 00:48:00');
INSERT INTO Trip VALUES(1195, 1, 'TU-154', 'Rostov', 'Moscow', '1900-01-01 23:30:00', '1900-01-01 01:11:00');
INSERT INTO Trip VALUES(1196, 1, 'TU-154', 'Moscow', 'Rostov', '1900-01-01 04:00:00', '1900-01-01 05:45:00');
INSERT INTO Trip VALUES(7771, 5, 'Boeing', 'London', 'Singapore', '1900-01-01 01:00:00', '1900-01-01 11:00:00');
INSERT INTO Trip VALUES(7772, 5, 'Boeing', 'Singapore', 'London', '1900-01-01 12:00:00', '1900-01-01 02:00:00');
INSERT INTO Trip VALUES(7773, 5, 'Boeing', 'London', 'Singapore', '1900-01-01 03:00:00', '1900-01-01 13:00:00');
INSERT INTO Trip VALUES(7774, 5, 'Boeing', 'Singapore', 'London', '1900-01-01 14:00:00', '1900-01-01 06:00:00');
INSERT INTO Trip VALUES(7775, 5, 'Boeing', 'London', 'Singapore', '1900-01-01 09:00:00', '1900-01-01 20:00:00');
INSERT INTO Trip VALUES(7776, 5, 'Boeing', 'Singapore', 'London', '1900-01-01 18:00:00', '1900-01-01 08:00:00');
INSERT INTO Trip VALUES(7777, 5, 'Boeing', 'London', 'Singapore', '1900-01-01 18:00:00', '1900-01-01 06:00:00');
INSERT INTO Trip VALUES(7778, 5, 'Boeing', 'Singapore', 'London', '1900-01-01 22:00:00', '1900-01-01 12:00:00');
INSERT INTO Trip VALUES(8881, 5, 'Boeing', 'London', 'Paris', '1900-01-01 03:00:00', '1900-01-01 04:00:00');
INSERT INTO Trip VALUES(8882, 5, 'Boeing', 'Paris', 'London', '1900-01-01 22:00:00', '1900-01-01 23:00:00');

-- Pass_in_trip
INSERT INTO Pass_in_trip VALUES(1100, '2003-04-29', 1, '1a');
INSERT INTO Pass_in_trip VALUES(1123, '2003-04-05', 3, '2a');
INSERT INTO Pass_in_trip VALUES(1123, '2003-04-08', 1, '4c');
INSERT INTO Pass_in_trip VALUES(1123, '2003-04-08', 6, '4b');
INSERT INTO Pass_in_trip VALUES(1124, '2003-04-02', 2, '2d');
INSERT INTO Pass_in_trip VALUES(1145, '2003-04-05', 3, '2c');
INSERT INTO Pass_in_trip VALUES(1181, '2003-04-01', 1, '1a');
INSERT INTO Pass_in_trip VALUES(1181, '2003-04-01', 6, '1b');
INSERT INTO Pass_in_trip VALUES(1181, '2003-04-01', 8, '3c');
INSERT INTO Pass_in_trip VALUES(1181, '2003-04-13', 5, '1b');
INSERT INTO Pass_in_trip VALUES(1182, '2003-04-13', 5, '4b');
INSERT INTO Pass_in_trip VALUES(1187, '2003-04-14', 8, '3a');
INSERT INTO Pass_in_trip VALUES(1188, '2003-04-01', 8, '3a');
INSERT INTO Pass_in_trip VALUES(1182, '2003-04-13', 9, '6d');
INSERT INTO Pass_in_trip VALUES(1145, '2003-04-25', 5, '1d');
INSERT INTO Pass_in_trip VALUES(1187, '2003-04-14', 10, '3d');
INSERT INTO Pass_in_trip VALUES(8882, '2005-11-06', 37, '1a');
INSERT INTO Pass_in_trip VALUES(7771, '2005-11-07', 37, '1c');
INSERT INTO Pass_in_trip VALUES(7772, '2005-11-07', 37, '1a');
INSERT INTO Pass_in_trip VALUES(8881, '2005-11-08', 37, '1d');
INSERT INTO Pass_in_trip VALUES(7778, '2005-11-05', 10, '2a');
INSERT INTO Pass_in_trip VALUES(7772, '2005-11-29', 10, '3a');
INSERT INTO Pass_in_trip VALUES(7771, '2005-11-04', 11, '4a');
INSERT INTO Pass_in_trip VALUES(7771, '2005-11-07', 11, '1b');
INSERT INTO Pass_in_trip VALUES(7771, '2005-11-09', 11, '5a');
INSERT INTO Pass_in_trip VALUES(7772, '2005-11-07', 12, '1d');
INSERT INTO Pass_in_trip VALUES(7773, '2005-11-07', 13, '2d');
INSERT INTO Pass_in_trip VALUES(7772, '2005-11-29', 13, '1b');
INSERT INTO Pass_in_trip VALUES(8882, '2005-11-13', 14, '3d');
INSERT INTO Pass_in_trip VALUES(7771, '2005-11-14', 14, '4d');
INSERT INTO Pass_in_trip VALUES(7771, '2005-11-16', 14, '5d');
INSERT INTO Pass_in_trip VALUES(7772, '2005-11-29', 14, '1c');
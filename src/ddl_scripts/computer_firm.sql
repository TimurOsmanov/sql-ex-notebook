DROP TABLE IF EXISTS Laptop;
DROP TABLE IF EXISTS PC;
DROP TABLE IF EXISTS Printer;
DROP TABLE IF EXISTS Product;

CREATE TABLE Product (
    maker VARCHAR(10) NOT NULL,
    model VARCHAR(50) NOT NULL PRIMARY KEY,
    type VARCHAR(50) NOT NULL
);

CREATE TABLE PC (
    code INTEGER NOT NULL PRIMARY KEY,
    model VARCHAR(50) NOT NULL,
    speed SMALLINT NOT NULL,
    ram SMALLINT NOT NULL,
    hd REAL NOT NULL,
    cd VARCHAR(10) NOT NULL,
    price REAL,
    FOREIGN KEY (model) REFERENCES Product(model)
);

CREATE TABLE Laptop (
    code INTEGER NOT NULL PRIMARY KEY,
    model VARCHAR(50) NOT NULL,
    speed SMALLINT NOT NULL,
    ram SMALLINT NOT NULL,
    hd REAL NOT NULL,
    price REAL,
    screen TINYINT NOT NULL,
    FOREIGN KEY (model) REFERENCES Product(model)
);

CREATE TABLE Printer (
    code INTEGER NOT NULL PRIMARY KEY,
    model VARCHAR(50) NOT NULL,
    color CHAR(1) NOT NULL,  -- 'y' or 'n'
    type VARCHAR(10) NOT NULL,
    price REAL,
    FOREIGN KEY (model) REFERENCES Product(model)
);

-- Product
INSERT INTO Product VALUES('B', '1121', 'PC');
INSERT INTO Product VALUES('A', '1232', 'PC');
INSERT INTO Product VALUES('A', '1233', 'PC');
INSERT INTO Product VALUES('E', '1260', 'PC');
INSERT INTO Product VALUES('A', '1276', 'Printer');
INSERT INTO Product VALUES('D', '1288', 'Printer');
INSERT INTO Product VALUES('A', '1298', 'Laptop');
INSERT INTO Product VALUES('C', '1321', 'Laptop');
INSERT INTO Product VALUES('A', '1401', 'Printer');
INSERT INTO Product VALUES('A', '1408', 'Printer');
INSERT INTO Product VALUES('D', '1433', 'Printer');
INSERT INTO Product VALUES('E', '1434', 'Printer');
INSERT INTO Product VALUES('B', '1750', 'Laptop');
INSERT INTO Product VALUES('A', '1752', 'Laptop');
INSERT INTO Product VALUES('E', '2113', 'PC');
INSERT INTO Product VALUES('E', '2112', 'PC');

-- PC
INSERT INTO PC VALUES(1, '1232', 500, 64, 5, '12x', 600);
INSERT INTO PC VALUES(2, '1121', 750, 128, 14, '40x', 850);
INSERT INTO PC VALUES(3, '1233', 500, 64, 5, '12x', 600);
INSERT INTO PC VALUES(4, '1121', 600, 128, 14, '40x', 850);
INSERT INTO PC VALUES(5, '1121', 600, 128, 8, '40x', 850);
INSERT INTO PC VALUES(6, '1233', 750, 128, 20, '50x', 950);
INSERT INTO PC VALUES(7, '1232', 500, 32, 10, '12x', 400);
INSERT INTO PC VALUES(8, '1232', 450, 64, 8, '24x', 350);
INSERT INTO PC VALUES(9, '1232', 450, 32, 10, '24x', 350);
INSERT INTO PC VALUES(10, '1260', 500, 32, 10, '12x', 350);
INSERT INTO PC VALUES(11, '1233', 900, 128, 40, '40x', 980);
INSERT INTO PC VALUES(12, '1233', 800, 128, 20, '50x', 970);

-- Laptop
INSERT INTO Laptop VALUES(1, '1298', 350, 32, 4, 700, 11);
INSERT INTO Laptop VALUES(2, '1321', 500, 64, 8, 970, 12);
INSERT INTO Laptop VALUES(3, '1750', 750, 128, 12, 1200, 14);
INSERT INTO Laptop VALUES(4, '1298', 600, 64, 10, 1050, 15);
INSERT INTO Laptop VALUES(5, '1752', 750, 128, 10, 1150, 14);
INSERT INTO Laptop VALUES(6, '1298', 450, 64, 10, 950, 12);

-- Printer
INSERT INTO Printer VALUES(1, '1276', 'n', 'Laser', 400);
INSERT INTO Printer VALUES(2, '1433', 'y', 'Jet', 270);
INSERT INTO Printer VALUES(3, '1434', 'y', 'Jet', 290);
INSERT INTO Printer VALUES(4, '1401', 'n', 'Matrix', 150);
INSERT INTO Printer VALUES(5, '1408', 'n', 'Matrix', 270);
INSERT INTO Printer VALUES(6, '1288', 'n', 'Laser', 400);
/* =========================
   CREATE TABLES
   ========================= */

CREATE TABLE Person (
    driver_id NUMBER PRIMARY KEY,
    name VARCHAR2(50),
    address VARCHAR2(100)
);

CREATE TABLE Car (
    license VARCHAR2(20) PRIMARY KEY,
    model VARCHAR2(50),
    year NUMBER(4)
);

CREATE TABLE Accident (
    report_no NUMBER PRIMARY KEY,
    date_acc DATE,
    location VARCHAR2(100)
);

CREATE TABLE Owns (
    driver_id NUMBER,
    license VARCHAR2(20),

    PRIMARY KEY (driver_id, license),

    FOREIGN KEY (driver_id)
    REFERENCES Person(driver_id),

    FOREIGN KEY (license)
    REFERENCES Car(license)
);

CREATE TABLE Participated (
    driver_id NUMBER,
    model VARCHAR2(50),
    report_no NUMBER,
    damage_amount NUMBER(10,2),

    PRIMARY KEY (driver_id, report_no)
);


/* =========================
   INSERT RECORDS
   ========================= */

/* PERSON */

INSERT INTO Person VALUES (101, 'Rahul', 'Pune');
INSERT INTO Person VALUES (102, 'Aman', 'Mumbai');
INSERT INTO Person VALUES (103, 'Neha', 'Nashik');
INSERT INTO Person VALUES (104, 'Priya', 'Delhi');
INSERT INTO Person VALUES (105, 'Karan', 'Chennai');


/* CAR */

INSERT INTO Car VALUES ('MH12AB1234', 'Honda City', 2020);
INSERT INTO Car VALUES ('MH14XY5678', 'Hyundai i20', 2019);
INSERT INTO Car VALUES ('DL01PQ1111', 'Swift', 2021);
INSERT INTO Car VALUES ('TN09LM2222', 'Creta', 2022);
INSERT INTO Car VALUES ('KA05GH3333', 'Verna', 2018);


/* ACCIDENT */

INSERT INTO Accident
VALUES (1, TO_DATE('12-01-2024','DD-MM-YYYY'), 'Pune');

INSERT INTO Accident
VALUES (2, TO_DATE('20-02-2024','DD-MM-YYYY'), 'Mumbai');

INSERT INTO Accident
VALUES (3, TO_DATE('15-03-2024','DD-MM-YYYY'), 'Delhi');

INSERT INTO Accident
VALUES (4, TO_DATE('25-04-2024','DD-MM-YYYY'), 'Nashik');

INSERT INTO Accident
VALUES (5, TO_DATE('10-05-2024','DD-MM-YYYY'), 'Chennai');


/* OWNS */

INSERT INTO Owns VALUES (101, 'MH12AB1234');
INSERT INTO Owns VALUES (102, 'MH14XY5678');
INSERT INTO Owns VALUES (103, 'DL01PQ1111');
INSERT INTO Owns VALUES (104, 'TN09LM2222');
INSERT INTO Owns VALUES (105, 'KA05GH3333');


/* PARTICIPATED */

INSERT INTO Participated
VALUES (101, 'Honda City', 1, 25000);

INSERT INTO Participated
VALUES (102, 'Hyundai i20', 2, 15000);

INSERT INTO Participated
VALUES (103, 'Swift', 3, 30000);

INSERT INTO Participated
VALUES (104, 'Creta', 4, 12000);

INSERT INTO Participated
VALUES (105, 'Verna', 5, 22000);

COMMIT;


/* =========================
   DISPLAY SCHEMA
   ========================= */

DESC Person;
DESC Car;
DESC Accident;
DESC Owns;
DESC Participated;


/* =========================
   DISPLAY ALL RECORDS
   ========================= */

SELECT * FROM Person;


/* =========================
   ADD FOREIGN KEY
   ========================= */

ALTER TABLE Participated
ADD CONSTRAINT fk_report
FOREIGN KEY (report_no)
REFERENCES Accident(report_no);


/* =========================
   ADD CHECK CONSTRAINT
   ========================= */

ALTER TABLE Participated
ADD CONSTRAINT chk_damage
CHECK (damage_amount >= 0);


/* =========================
   MAKE NAME NOT NULL
   ========================= */

ALTER TABLE Person
MODIFY name VARCHAR2(50) NOT NULL;


/* =========================
   RENAME TABLE
   ========================= */

RENAME Car TO Vehicle;


/* =========================
   CREATE NEW TABLE
   ========================= */

CREATE TABLE new_person AS
SELECT * FROM Person;


/* =========================
   DROP TABLE
   ========================= */

DROP TABLE new_person;
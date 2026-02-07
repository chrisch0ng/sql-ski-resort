-- Include your create table DDL statements in this file.
-- Make sure to terminate each statement with a semicolon (;)

-- LEAVE this statement on. It is required to connect to your database.
CONNECT TO COMP421;

-- Remember to put the create table ddls for the tables with foreign key references
--    ONLY AFTER the parent tables have already been created.

-- This is only an example of how you add create table ddls to this file.
--   You may remove it.
CREATE TABLE account
(
  accountID INTEGER NOT NULL
  ,email VARCHAR(30) NOT NULL
  ,password VARCHAR(20) NOT NULL
  ,creditCardNumber VARCHAR(20) NOT NULL
  ,creditCardExpiry DATE NOT NULL
  ,creditCardName VARCHAR(20) NOT NULL
  , name VARCHAR(20) NOT NULL
  ,PRIMARY KEY (accountID)
);




CREATE TABLE reservation
(
  reservationID INTEGER NOT NULL
  ,groupSize INTEGER NOT NULL
  ,arrivalDate DATE NOT NULL
  ,departureDate DATE NOT NULL
  ,totalPrice INTEGER NOT NULL
  ,accountID INTEGER NOT NULL
  ,PRIMARY KEY(reservationID)
  ,FOREIGN KEY(accountID) REFERENCES account(accountID)
);

CREATE TABLE skier
(
  skierID INTEGER NOT NULL
  ,date_of_birth DATE NOT NULL
  ,PRIMARY KEY (skierID)
);

CREATE TABLE ticket
(
  ticketID INTEGER NOT NULL
  ,price INTEGER NOT NULL
  , skierID INTEGER NOT NULL
  ,PRIMARY KEY (ticketID)
  , FOREIGN KEY(skierID) REFERENCES skier(skierID)
);

CREATE TABLE seasonal
(
    season VARCHAR(30) NOT NULL
    ,year INTEGER NOT NULL
    ,ticketID INTEGER NOT NULL
    ,PRIMARY KEY (ticketID)
    , FOREIGN KEY (ticketID) REFERENCES ticket ON DELETE CASCADE
);

CREATE TABLE daypass
(
    startDate VARCHAR(30) NOT NULL
    ,endDate VARCHAR(30) NOT NULL
    ,ticketID INTEGER NOT NULL
    ,PRIMARY KEY (ticketID)
    , FOREIGN KEY (ticketID) REFERENCES ticket ON DELETE CASCADE
);

CREATE TABLE lodging
(
  lodging_name VARCHAR(30) NOT NULL
  ,address VARCHAR(30) NOT NULL
  , availability VARCHAR(30) NOT NULL
  ,PRIMARY KEY (lodging_name)
);

CREATE TABLE rooms
(
    roomNumber INTEGER NOT NULL
    ,lodging_name VARCHAR(30) NOT NULL
    ,numOfBeds INTEGER NOT NULL
    ,PRIMARY KEY (roomNumber, lodging_name)
    , FOREIGN KEY (lodging_name) REFERENCES lodging ON DELETE CASCADE
);

CREATE TABLE restaurant
(
  restaurant_name VARCHAR(30) NOT NULL
  ,type VARCHAR(30) NOT NULL
  ,price_range VARCHAR(30) NOT NULL
  ,opening_hours VARCHAR(30) NOT NULL
  ,address VARCHAR(30) NOT NULL
  ,PRIMARY KEY (restaurant_name)
);

CREATE TABLE instructor
(
  instructorID VARCHAR(30) NOT NULL
  ,instructorName VARCHAR(30) NOT NULL
  ,contactNumber VARCHAR(30) NOT NULL
  ,skillLevel VARCHAR(30) NOT NULL
  ,specialization VARCHAR(30) NOT NULL
  ,availability VARCHAR(30) NOT NULL
  ,PRIMARY KEY (instructorID)
);

CREATE TABLE lesson
(
  lessonID VARCHAR(30) NOT NULL
  ,lessonType VARCHAR(30) NOT NULL
  ,assignedInstructorID VARCHAR(30) NOT NULL
  ,lessonDates VARCHAR(30) NOT NULL
  ,lessonPrice INTEGER NOT NULL
  ,groupSize INTEGER NOT NULL
  ,lessonSkillLevel VARCHAR(30) NOT NULL
  ,PRIMARY KEY (lessonID)
);

CREATE TABLE rental_equipment
(
   equipmentID INTEGER NOT NULL
  ,equipmentType VARCHAR(30) NOT NULL
  ,equipmentSize VARCHAR(30)  NOT NULL
  ,condition VARCHAR(30)  NOT NULL
  ,equipmentAvailability VARCHAR(30)  NOT NULL
  ,rentalPrice INTEGER  NOT NULL
  ,skierID INTEGER  NOT NULL
  ,rentalHistory INTEGER NOT NULL
  ,PRIMARY KEY(equipmentID)
    ,FOREIGN KEY(skierID) REFERENCES skier

);







CREATE TABLE skier_reservation
(
    skierID INTEGER NOT NULL
    ,reservationID INTEGER NOT NULL
    ,PRIMARY KEY (skierID, reservationID)
    ,FOREIGN KEY(skierID) REFERENCES skier
    ,FOREIGN KEY(reservationID) REFERENCES reservation
);


CREATE TABLE skier_account
(
    skierID INTEGER NOT NULL
    ,accountID INTEGER NOT NULL
    ,PRIMARY KEY (skierID, accountID)
    ,FOREIGN KEY(skierID) REFERENCES skier
    ,FOREIGN KEY(accountID) REFERENCES account
);


CREATE TABLE reservation_restaurant
(
    reservationID INTEGER NOT NULL
    ,restaurant_name VARCHAR(30) NOT NULL
    ,price INTEGER NOT NULL
    ,reservedTime VARCHAR(30)
    ,PRIMARY KEY (reservationID, restaurant_name)
    ,FOREIGN KEY(reservationID) REFERENCES reservation
    ,FOREIGN KEY(restaurant_name) REFERENCES restaurant
);

CREATE TABLE reservation_lodging
(
    reservationID INTEGER NOT NULL
    ,lodging_name VARCHAR(30) NOT NULL
    ,price INTEGER NOT NULL
    ,PRIMARY KEY (reservationID, lodging_name)
    ,FOREIGN KEY(reservationID) REFERENCES reservation
    ,FOREIGN KEY(lodging_name) REFERENCES lodging
);

CREATE TABLE lesson_skier
(
    skierID INTEGER NOT NULL
    ,lessonID VARCHAR(30) NOT NULL
    ,PRIMARY KEY (skierID, lessonID)
    ,FOREIGN KEY(skierID) REFERENCES skier
    ,FOREIGN KEY(lessonID) REFERENCES lesson
);

CREATE TABLE instructor_lesson
(
    instructorID VARCHAR(30) NOT NULL
    ,lessonID VARCHAR(30) NOT NULL
    ,PRIMARY KEY (instructorID, lessonID)
    ,FOREIGN KEY(instructorID) REFERENCES instructor
    ,FOREIGN KEY(lessonID) REFERENCES lesson
);
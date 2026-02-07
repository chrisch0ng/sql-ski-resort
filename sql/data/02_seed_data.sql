-- Include your INSERT SQL statements in this file.
-- Make sure to terminate each statement with a semicolon (;)

-- LEAVE this statement on. It is required to connect to your database.
CONNECT TO COMP421;

-- Remember to put the INSERT statements for the tables with foreign key references
--    ONLY AFTER the insert for the parent tables!

-- This is only an example of how you add INSERT statements to this file.
--   You may remove it.
-- A more complex syntax that saves you typing effort.

INSERT INTO account VALUES(10000, 'hannah@gmail.com', '1234ilikecats', '1212121245247192'
, '2025-02-26', 'Hannah Frost', 'Hannah Frost');

INSERT INTO account VALUES(10001, 'dimestrescufan@gmail.com', 'tR$8L#p2&', '1323121245247192'
, '2024-03-26', 'Ethan Winters', 'Dimestrescu');

INSERT INTO account VALUES(10002, 'oliviasummit@gmail.com', '$Df7!kL1', '1646121245247192'
, '2056-02-23', 'Olivia Summit', 'Ethan Summit');

INSERT INTO account VALUES(10003, 'liampowder@hotmail.com', 'L$6%9pB@', '18781245247192'
, '2026-02-24', 'Liam Powder', 'Liam Powder');

INSERT INTO account VALUES(10004, 'masonthemountain@gmail.com', '@7bU*5rN', '1545121245247192'
, '2021-03-23', 'Mason Alpine' , 'Mason Alpine');

INSERT INTO account VALUES(10005, 'jamesiscool@hotmail.com', '3&hF!7sR', '12455476557192'
, '2020-02-23', 'James Peak', 'James Peak');

INSERT INTO account VALUES(10006, 'ameliaear@gmail.com', 'password123', '1767565645247192'
, '2023-07-25', 'Amelia Earhart', 'Lance Earhart');

INSERT INTO reservation VALUES(21313, 1, '2024-02-18', '2024-02-22', 800, 10005);
INSERT INTO reservation VALUES(80203, 3, '2024-02-21', '2024-02-24', 1200, 10004);
INSERT INTO reservation VALUES(72532, 6, '2024-02-21', '2024-02-24', 1200, 10003);
INSERT INTO reservation VALUES(37549, 3, '2024-02-23', '2024-02-27', 900, 10004);
INSERT INTO reservation VALUES(16394, 5, '2024-02-25', '2024-02-28', 1000, 10002);
INSERT INTO reservation VALUES(16334, 5, '2024-01-04', '2024-02-20', 1000, 10001);


INSERT INTO skier VALUES(353, '2000-01-04');
INSERT INTO skier VALUES(232, '2001-11-29');
INSERT INTO skier VALUES(765, '1988-01-23');
INSERT INTO skier VALUES(454, '2002-01-14');
INSERT INTO skier VALUES(656, '2003-03-29');

INSERT INTO ticket VALUES(5333, 100, 353);
INSERT INTO ticket VALUES(1333, 100, 232);
INSERT INTO ticket VALUES(5323, 100, 765);
INSERT INTO ticket VALUES(5344, 100, 454);
INSERT INTO ticket VALUES(4233, 100, 656);
INSERT INTO ticket VALUES(5151, 100, 353);
INSERT INTO ticket VALUES(1353, 100, 232);
INSERT INTO ticket VALUES(5356, 100, 765);
INSERT INTO ticket VALUES(3455, 100, 454);
INSERT INTO ticket VALUES(8643, 100, 656);

INSERT INTO seasonal VALUES('fall', 2024, 5333);
INSERT INTO seasonal VALUES('winter', 2024, 1333);
INSERT INTO seasonal VALUES('summer', 2024, 5323);
INSERT INTO seasonal VALUES('spring', 2024, 5344);
INSERT INTO seasonal VALUES('fall', 2024, 4233);

INSERT INTO daypass VALUES('2024-02-10', '2024-02-11', 5151);
INSERT INTO daypass VALUES('2024-01-29', '2024-01-30', 1353);
INSERT INTO daypass VALUES('2024-02-15', '2024-02-16', 5356);
INSERT INTO daypass VALUES('2024-02-19', '2024-02-20', 3455);
INSERT INTO daypass VALUES('2024-02-22', '2024-02-23', 8643);




INSERT INTO lodging VALUES('great wolf lodge', '7719 Crescent Road', 'available');
INSERT INTO lodging VALUES('small fish lodge', '7728 Crescent Road', 'available');
INSERT INTO lodging VALUES('bellingham badger', '7753 Crescent Road', 'unavailable');
INSERT INTO lodging VALUES('mountainers peak', '7729 Whistler Blvd', 'available');
INSERT INTO lodging VALUES('lil pup paradise', '2329 Whistler Blvd', 'available');

INSERT INTO rooms VALUES(690, 'great wolf lodge', 2);
INSERT INTO rooms VALUES(123, 'great wolf lodge', 2);
INSERT INTO rooms VALUES(124, 'great wolf lodge', 1);
INSERT INTO rooms VALUES(125, 'great wolf lodge', 1);
INSERT INTO rooms VALUES(126, 'great wolf lodge', 1);

INSERT INTO rooms VALUES(100, 'small fish lodge', 1);
INSERT INTO rooms VALUES(101, 'small fish lodge', 2);
INSERT INTO rooms VALUES(102, 'small fish lodge', 3);
INSERT INTO rooms VALUES(103, 'small fish lodge', 3);
INSERT INTO rooms VALUES(104, 'small fish lodge', 3);

INSERT INTO rooms VALUES(100, 'bellingham badger', 3);
INSERT INTO rooms VALUES(101, 'bellingham badger', 3);
INSERT INTO rooms VALUES(102, 'bellingham badger', 3);
INSERT INTO rooms VALUES(103, 'bellingham badger', 3);
INSERT INTO rooms VALUES(104, 'bellingham badger', 3);


INSERT INTO restaurant VALUES('avalanche grill', 'bbq', 'high', '8-2', '7192 Crescent Road');
INSERT INTO restaurant VALUES('crescent cafe', 'cafe', 'mid', '8-12', '7100 Crescent Road');
INSERT INTO restaurant VALUES('whistler tavern', 'bar', 'low', '8-6', '719 Chill Ave');
INSERT INTO restaurant VALUES('frostbite bistro', 'bar', 'mid', '8-3', '133 Whistler Blvd');
INSERT INTO restaurant VALUES('snowpeak cactus', 'high-end', 'high', '5-17', '792 Chill Road');

INSERT INTO instructor VALUES ('INS123', 'John Smith', '6493843843', 'Advanced', 'Skiing', 'Full-time');
INSERT INTO instructor VALUES ('INS456', 'Emily Johnson', '9876232210', 'Intermediate', 'Snowboarding', 'Part-time');
INSERT INTO instructor VALUES ('INS789', 'Michael Williams', '5551234567', 'Expert', 'Freestyle Skiing', 'Full-time');
INSERT INTO instructor VALUES ('INS234', 'Jessica Brown', '7778889999', 'Intermediate', 'Cross-Country Skiing', 'Part-time');
INSERT INTO instructor VALUES ('INS567', 'Daniel Garcia', '6665554444', 'Beginner', 'Skiing', 'Full-time');

INSERT INTO lesson VALUES('L132', 'Private', 'INS123', '2024-02-20', 100, 1, 'Intermediate');
INSERT INTO lesson VALUES('L545', 'Group', 'INS456', '2024-02-21', 50, 4, 'Beginner');
INSERT INTO lesson VALUES('L434', 'Private', 'INS789', '2024-02-22', 120, 1, 'Expert');
INSERT INTO lesson VALUES('L464', 'Group', 'INS234', '2024-02-23', 60, 3, 'Intermediate');
INSERT INTO lesson VALUES('L358', 'Private', 'INS567', '2024-02-24', 90, 1, 'Beginner');

INSERT INTO rental_equipment VALUES(5435, 'Skis', 'Adult', 'Good', 'unavailable', 30, 353, 5);
INSERT INTO rental_equipment VALUES(4543, 'Snowboard', 'Adult', 'Fair', 'available', 25, 232, 3);
INSERT INTO rental_equipment VALUES(2432, 'Skis', 'Child', 'Excellent', 'available', 20, 765, 7);
INSERT INTO rental_equipment VALUES(5765, 'Snowboard', 'Child', 'Good', 'available', 15, 454, 4);
INSERT INTO rental_equipment VALUES(6723, 'Ski Boots', 'Adult', 'Fair', 'available', 15, 656, 6);


INSERT INTO skier_reservation VALUES( 353, 21313);
INSERT INTO skier_reservation VALUES( 232, 80203);
INSERT INTO skier_reservation VALUES( 765, 72532);
INSERT INTO skier_reservation VALUES( 454, 37549);
INSERT INTO skier_reservation VALUES( 656, 16394);
INSERT INTO skier_reservation VALUES( 353, 16334);

INSERT INTO skier_account VALUES( 353, 10000);
INSERT INTO skier_account VALUES( 232, 10001);
INSERT INTO skier_account VALUES( 765, 10002);
INSERT INTO skier_account VALUES( 454, 10003);
INSERT INTO skier_account VALUES( 656, 10004);
INSERT INTO skier_account VALUES( 353, 10005);

INSERT INTO reservation_restaurant VALUES( 21313, 'avalanche grill', 500, '8-2');
INSERT INTO reservation_restaurant VALUES( 80203, 'crescent cafe',300, '8-16');
INSERT INTO reservation_restaurant VALUES( 72532, 'whistler tavern',100, '16-23');
INSERT INTO reservation_restaurant VALUES( 37549, 'frostbite bistro',200, '8-10');
INSERT INTO reservation_restaurant VALUES( 16394, 'snowpeak cactus',200, '8-12');
INSERT INTO reservation_restaurant VALUES( 16334, 'snowpeak cactus',100, '1-2');

INSERT INTO reservation_lodging VALUES( 21313, 'great wolf lodge', 500);
INSERT INTO reservation_lodging VALUES( 80203, 'small fish lodge',300);
INSERT INTO reservation_lodging VALUES( 72532, 'bellingham badger',100);
INSERT INTO reservation_lodging VALUES( 37549, 'bellingham badger',200);
INSERT INTO reservation_lodging VALUES( 16394, 'mountainers peak',200);
INSERT INTO reservation_lodging VALUES( 16334, 'lil pup paradise',100);

INSERT INTO lesson_skier VALUES( 353, 'L132');
INSERT INTO lesson_skier VALUES( 232, 'L545');
INSERT INTO lesson_skier VALUES( 765, 'L358');
INSERT INTO lesson_skier VALUES( 454, 'L464');
INSERT INTO lesson_skier VALUES( 656, 'L434');
INSERT INTO lesson_skier VALUES( 353, 'L434');

INSERT INTO instructor_lesson VALUES( 'INS123', 'L132');
INSERT INTO instructor_lesson VALUES( 'INS456', 'L545');
INSERT INTO instructor_lesson VALUES( 'INS789', 'L358');
INSERT INTO instructor_lesson VALUES( 'INS789', 'L464');
INSERT INTO instructor_lesson VALUES( 'INS234', 'L434');
INSERT INTO instructor_lesson VALUES( 'INS567', 'L434');


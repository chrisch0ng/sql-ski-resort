-- ============================================================================
-- ANALYTICAL QUERIES
-- Ski Resort Reservation System
-- ============================================================================

-- ----------------------------------------------------------------------------
-- QUERY 1: Reservation Ticket Revenue Summary
-- For each reservation, show the account name and total ticket price
-- ----------------------------------------------------------------------------
SELECT 
    R.reservationid, 
    A.name AS account_name, 
    RSUMS.tickettotal
FROM reservation R
JOIN account A ON A.accountid = R.accountid
JOIN (
    SELECT 
        SR.reservationid, 
        SUM(T.price) AS tickettotal
    FROM skier_reservation SR
    JOIN ticket T ON SR.skierid = T.skierid
    GROUP BY SR.reservationid
) AS RSUMS ON R.reservationid = RSUMS.reservationid
ORDER BY R.reservationid;


-- ----------------------------------------------------------------------------
-- QUERY 2: Reservation Details with Lodging and Dining
-- Show account, lodging reserved, and count of restaurant reservations
-- ----------------------------------------------------------------------------
WITH restaurant_counts AS (
    SELECT 
        r.reservationid, 
        COUNT(rr.restaurant_name) AS numrestaurants
    FROM reservation r
    JOIN reservation_restaurant rr ON r.reservationid = rr.reservationid
    GROUP BY r.reservationid
)
SELECT 
    r.reservationid, 
    a.name AS account_name, 
    rl.lodging_name, 
    rc.numrestaurants
FROM reservation r
JOIN account a ON a.accountid = r.accountid
JOIN reservation_lodging rl ON r.reservationid = rl.reservationid
JOIN restaurant_counts rc ON r.reservationid = rc.reservationid;


-- ----------------------------------------------------------------------------
-- QUERY 3: Instructor Performance Ranking
-- Show number of students taught per instructor, ordered by volume
-- ----------------------------------------------------------------------------
WITH lesson_student_counts AS (
    SELECT lessonid, COUNT(skierid) AS numskiers
    FROM lesson_skier
    GROUP BY lessonid
),
instructor_student_totals AS (
    SELECT 
        il.instructorid, 
        SUM(lsc.numskiers) AS numskierstaught
    FROM instructor_lesson il
    JOIN lesson_student_counts lsc ON il.lessonid = lsc.lessonid
    GROUP BY il.instructorid
)
SELECT 
    i.instructorname, 
    i.specialization, 
    ist.numskierstaught
FROM instructor i
JOIN instructor_student_totals ist ON i.instructorid = ist.instructorid
ORDER BY ist.numskierstaught DESC;


-- ----------------------------------------------------------------------------
-- QUERY 4: Below-Average Revenue Per Day
-- Find reservations with revenue per day lower than average
-- ----------------------------------------------------------------------------
WITH reservation_duration AS (
    SELECT 
        reservationid,
        departuredate - arrivaldate AS duration_days,
        totalprice,
        accountid
    FROM reservation
)
SELECT 
    rd.reservationid, 
    a.name AS account_name, 
    rd.duration_days, 
    rd.totalprice,
    ROUND(rd.totalprice::NUMERIC / rd.duration_days, 2) AS priceperday
FROM reservation_duration rd
JOIN account a ON rd.accountid = a.accountid
WHERE (rd.totalprice::NUMERIC / rd.duration_days) < (
    SELECT AVG(totalprice::NUMERIC / duration_days)
    FROM reservation_duration
)
ORDER BY priceperday;


-- ----------------------------------------------------------------------------
-- QUERY 5: Ticket Type Distribution by Skier
-- Count of daypass vs seasonal tickets per skier
-- ----------------------------------------------------------------------------
WITH ticket_classification AS (
    SELECT 
        ticketid,
        CASE WHEN ticketid IN (SELECT ticketid FROM daypass) THEN 1 ELSE 0 END AS isdaypass,
        CASE WHEN ticketid IN (SELECT ticketid FROM seasonal) THEN 1 ELSE 0 END AS isseasonal
    FROM ticket
)
SELECT 
    t.skierid,
    COALESCE(SUM(tc.isdaypass), 0) AS numdaypass,
    COALESCE(SUM(tc.isseasonal), 0) AS numseasonal
FROM ticket t
LEFT JOIN ticket_classification tc ON t.ticketid = tc.ticketid
GROUP BY t.skierid
ORDER BY t.skierid;

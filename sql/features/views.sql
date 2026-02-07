-- ============================================================================
-- DATABASE VIEWS
-- Simplified access to complex data structures
-- ============================================================================

-- ----------------------------------------------------------------------------
-- VIEW 1: ExpiredCreditCards
-- Displays account payment info with computed card status
-- Shows expired cards for notification purposes
-- ----------------------------------------------------------------------------
CREATE OR REPLACE VIEW ExpiredCreditCards AS
SELECT 
    accountID,
    CONCAT('****-****-****-', RIGHT(creditCardNumber, 4)) AS maskedCardNumber,
    creditCardExpiry,
    CASE 
        WHEN creditCardExpiry < CURRENT_DATE THEN 'Expired'
        ELSE 'Valid'
    END AS cardStatus
FROM account;

-- Usage: SELECT * FROM ExpiredCreditCards WHERE cardStatus = 'Expired';


-- ----------------------------------------------------------------------------
-- VIEW 2: LodgingReservationDetails
-- Consolidated view for lodging staff showing reservations and room info
-- Note: Complex joins make this view read-only
-- ----------------------------------------------------------------------------
CREATE OR REPLACE VIEW LodgingReservationDetails AS
SELECT 
    r.reservationID,
    r.arrivalDate,
    r.departureDate,
    rl.lodging_name,
    rm.roomNumber,
    a.name AS account_name,
    r.groupSize
FROM reservation r
JOIN reservation_lodging rl ON r.reservationID = rl.reservationID
JOIN rooms rm ON rl.lodging_name = rm.lodging_name
JOIN account a ON r.accountID = a.accountID;

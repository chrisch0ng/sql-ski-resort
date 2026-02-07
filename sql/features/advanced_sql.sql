-- ============================================================================
-- ADVANCED SQL - Window Functions
-- Complex analytical queries using window functions
-- ============================================================================

-- ----------------------------------------------------------------------------
-- Window Function Example: Revenue Ranking with Running Total
-- Ranks reservations by price and calculates running total
-- ----------------------------------------------------------------------------
SELECT 
    reservationID,
    groupSize,
    arrivalDate,
    departureDate,
    totalPrice,
    accountID,
    -- Rank by total price
    RANK() OVER (ORDER BY totalPrice DESC) AS revenue_rank,
    -- Running total of revenue
    SUM(totalPrice) OVER (
        ORDER BY totalPrice DESC 
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS running_total
FROM reservation
ORDER BY totalPrice DESC;

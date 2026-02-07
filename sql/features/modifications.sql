-- ============================================================================
-- DATA MODIFICATION STATEMENTS
-- Business logic updates with conditional logic
-- ============================================================================

-- ----------------------------------------------------------------------------
-- MODIFICATION 1: Apply Group Discount
-- Give 10% discount on reservations with group size > 4
-- ----------------------------------------------------------------------------
UPDATE reservation
SET totalprice = ROUND(totalprice * 0.9)
WHERE groupsize > 4;


-- ----------------------------------------------------------------------------
-- MODIFICATION 2: Upgrade Restaurant Price Tiers
-- Bump all restaurants up one tier: low→mid, mid→high, high stays
-- ----------------------------------------------------------------------------
UPDATE restaurant
SET price_range = CASE
    WHEN price_range = 'low' THEN 'mid'
    WHEN price_range = 'mid' THEN 'high'
    WHEN price_range = 'high' THEN 'high'
END;

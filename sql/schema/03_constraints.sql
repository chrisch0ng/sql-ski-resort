-- CHECK Constraints for Data Integrity
-- Add these constraints after creating tables and loading data

-- 1. Valid reservation dates (arrival before departure)
ALTER TABLE reservation
ADD CONSTRAINT valid_reservation_dates
CHECK (arrivalDate < departureDate);

-- 2. Valid equipment condition values
ALTER TABLE rental_equipment
ADD CONSTRAINT valid_equipment_condition
CHECK (condition IN ('Excellent', 'Good', 'Fair', 'Poor'));

-- 3. Positive group size
ALTER TABLE reservation
ADD CONSTRAINT positive_group_size
CHECK (groupSize > 0);

-- 4. Valid restaurant price range
ALTER TABLE restaurant
ADD CONSTRAINT valid_price_range
CHECK (price_range IN ('low', 'mid', 'high'));

-- 5. Valid instructor skill level
ALTER TABLE instructor
ADD CONSTRAINT valid_skill_level
CHECK (skillLevel IN ('Beginner', 'Intermediate', 'Advanced', 'Expert'));

-- 6. Valid lesson type
ALTER TABLE lesson
ADD CONSTRAINT valid_lesson_type
CHECK (lessonType IN ('Private', 'Group'));

-- 7. Valid equipment availability
ALTER TABLE rental_equipment
ADD CONSTRAINT valid_equipment_availability
CHECK (equipmentAvailability IN ('available', 'unavailable'));

-- 8. Valid lodging availability  
ALTER TABLE lodging
ADD CONSTRAINT valid_lodging_availability
CHECK (availability IN ('available', 'unavailable'));

-- 9. Positive number of beds
ALTER TABLE rooms
ADD CONSTRAINT positive_num_beds
CHECK (numOfBeds > 0);

-- 10. Valid season values
ALTER TABLE seasonal
ADD CONSTRAINT valid_season
CHECK (season IN ('spring', 'summer', 'fall', 'winter'));

-- 11. Non-negative prices
ALTER TABLE ticket ADD CONSTRAINT positive_ticket_price CHECK (price >= 0);
ALTER TABLE reservation ADD CONSTRAINT positive_reservation_price CHECK (totalPrice >= 0);
ALTER TABLE lesson ADD CONSTRAINT positive_lesson_price CHECK (lessonPrice >= 0);
ALTER TABLE rental_equipment ADD CONSTRAINT positive_rental_price CHECK (rentalPrice >= 0);

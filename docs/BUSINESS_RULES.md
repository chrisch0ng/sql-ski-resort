# Business Rules & Constraints

## Check Constraints

| Constraint | Table | Rule |
|------------|-------|------|
| `valid_reservation_dates` | reservation | arrivalDate < departureDate |
| `valid_equipment_condition` | rental_equipment | condition IN ('Excellent', 'Good', 'Fair', 'Poor') |
| `positive_group_size` | reservation | groupSize > 0 |
| `valid_price_range` | restaurant | price_range IN ('low', 'mid', 'high') |
| `valid_skill_level` | instructor | skillLevel IN ('Beginner', 'Intermediate', 'Advanced', 'Expert') |
| `valid_lesson_type` | lesson | lessonType IN ('Private', 'Group') |
| `valid_equipment_availability` | rental_equipment | availability IN ('available', 'unavailable') |
| `valid_lodging_availability` | lodging | availability IN ('available', 'unavailable') |
| `positive_num_beds` | rooms | numOfBeds > 0 |
| `valid_season` | seasonal | season IN ('spring', 'summer', 'fall', 'winter') |
| `positive_*_price` | ticket, reservation, lesson, rental_equipment | price >= 0 |

## Data Modifications

### Group Discounts
- Groups larger than 4 receive 10% discount on reservations

### Price Tier Updates
- Restaurant price ranges can be upgraded: low→mid→high

## Relationships

| Relationship | Cardinality | Junction Table |
|--------------|-------------|----------------|
| Account → Reservation | 1:N | - |
| Account → Skier | N:M | skier_account |
| Skier → Reservation | N:M | skier_reservation |
| Skier → Lesson | N:M | lesson_skier |
| Instructor → Lesson | N:M | instructor_lesson |
| Reservation → Restaurant | N:M | reservation_restaurant |
| Reservation → Lodging | N:M | reservation_lodging |
| Lodging → Rooms | 1:N | - |
| Ticket → Seasonal/Daypass | 1:1 | - |

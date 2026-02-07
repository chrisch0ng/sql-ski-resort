# Entity Relationship Diagram

## Core Entities

```
┌─────────────┐       ┌─────────────┐       ┌─────────────┐
│   ACCOUNT   │◄─────►│ Skier_Account│◄─────►│   SKIER    │
│  accountID  │   1:N │             │   N:1  │  skierID   │
└──────┬──────┘       └─────────────┘       └──────┬──────┘
       │                                            │
       │       ┌─────────────┐       ┌─────────────┐│
       └──────►│ RESERVATION │◄─────►│Skier_Reserv │┘
               │reservationID│   N:M │             │
               └──────┬──────┘       └─────────────┘
                      │
        ┌─────────────┼─────────────┐
        │             │             │
        ▼             ▼             ▼
┌───────────────┐ ┌──────────┐ ┌────────────┐
│Res_Lodging    │ │Res_Rest  │ │   Ticket   │
└───────┬───────┘ └────┬─────┘ └─────┬──────┘
        │              │             │
        ▼              ▼             ▼
┌───────────────┐ ┌──────────┐ ┌────────────┐
│    Lodging    │ │Restaurant│ │  Seasonal  │
│ lodging_name  │ └──────────┘ └────────────┘
└───────┬───────┘                │Daypass     │
        │                        └────────────┘
        ▼
┌───────────────┐
│     Rooms     │
└───────────────┘

┌───────────────┐       ┌─────────────┐
│  INSTRUCTOR   │◄─────►│Instr_Lesson │
│ instructorID  │   N:M └──────┬──────┘
└───────────────┘              │
                               ▼
                       ┌─────────────┐
                       │    Lesson   │
                       └─────────────┘

┌───────────────┐
│Rental_Equip   │◄─────► Skier
└───────────────┘
```

## Table Definitions

### account
- accountID (PK), email, password, creditCardNumber, creditCardExpiry, creditCardName, name

### skier  
- skierID (PK), date_of_birth

### reservation
- reservationID (PK), groupSize, arrivalDate, departureDate, totalPrice, accountID (FK)

### ticket (superclass)
- ticketID (PK), price, skierID (FK)

### seasonal (subclass)
- ticketID (PK/FK), season, year

### daypass (subclass)
- ticketID (PK/FK), startDate, endDate

### lodging
- lodging_name (PK), address, availability

### rooms (weak entity)
- roomNumber (PK), lodging_name (PK/FK), numOfBeds

### restaurant
- restaurant_name (PK), type, price_range, opening_hours, address

### instructor
- instructorID (PK), instructorName, contactNumber, skillLevel, specialization, availability

### lesson
- lessonID (PK), lessonType, assignedInstructorID, lessonDates, lessonPrice, groupSize, lessonSkillLevel

### rental_equipment
- equipmentID (PK), equipmentType, equipmentSize, condition, equipmentAvailability, rentalPrice, skierID (FK), rentalHistory

## Junction Tables

- **skier_reservation**: skierID (FK), reservationID (FK)
- **skier_account**: skierID (FK), accountID (FK)
- **lesson_skier**: skierID (FK), lessonID (FK)
- **instructor_lesson**: instructorID (FK), lessonID (FK)
- **reservation_restaurant**: reservationID (FK), restaurant_name (FK), price, reservedTime
- **reservation_lodging**: reservationID (FK), lodging_name (FK), price

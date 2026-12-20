# Database and application design

The submission uses the team's PA2 entity and relationship tables and the LOGIN_USER table for sign-in. A servlet obtains Java objects from JDBC DAOs and forwards them to JSP pages. LoginDao uses BCrypt to verify the stored hash. The session holds the selected role and account information. Persistent queue, rental and rating data live in MySQL. See the [installed schema and routines](../3Movies4Rent.sql).

## Relationships

```mermaid
erDiagram
    PERSON {
        int PersonID PK
        string LastName
        string FirstName
        string Address
        string City
        string State
        string ZipCode
        string Telephone
    }
    CUSTOMER {
        string CustomerID PK
        int PersonID FK
        string EmailAddress
        string CreditCardNumber
        int Rating
    }
    EMPLOYEE {
        string SocialSecurityNumber PK
        int PersonID FK
        date StartDate
        int HourlyRate
        string EmployeeType
    }
    ACCOUNT {
        int AccountNumber PK
        string CustomerID FK
        string AccountType
        date AccountCreationDate
    }
    MOVIE {
        int MovieID PK
        string MovieName
        string MovieType
        decimal DistributionFee
        int NumberOfCopies
        int Rating
    }
    ACTOR {
        int ActorID PK
        string ActorName
        string Gender
        int Age
        int Rating
    }
    ORDERR {
        int OrderID PK
        datetime OrderDateTime
        datetime ReturnDateTime
    }
    PLACES {
        int OrderID PK,FK
        int AccountNumber FK
    }
    ORDER_MOVIE {
        int OrderID PK,FK
        int MovieID FK
    }
    HANDLEDBY {
        int OrderID PK,FK
        string SocialSecurityNumber FK
    }
    FEATURES {
        int MovieID PK,FK
        int ActorID PK,FK
    }
    QUEUES {
        int AccountNumber PK,FK
        int QueuePosition PK
        int MovieID FK
    }
    RATES {
        int AccountNumber PK,FK
        int MovieID PK,FK
        int Rating
    }
    LOGIN_USER {
        string Username PK
        string PasswordHash
        string Role
        int AccountNumber FK
        string EmployeeSSN FK
    }
    PERSON ||--o| CUSTOMER : identifies
    PERSON ||--o| EMPLOYEE : identifies
    CUSTOMER ||--o{ ACCOUNT : owns
    ACCOUNT ||--o{ PLACES : places
    ORDERR ||--o| PLACES : has_account
    MOVIE ||--o{ ORDER_MOVIE : rented_as
    ORDERR ||--o| ORDER_MOVIE : has_movie
    EMPLOYEE ||--o{ HANDLEDBY : handles
    ORDERR ||--o| HANDLEDBY : has_representative
    MOVIE ||--o{ FEATURES : has_cast
    ACTOR ||--o{ FEATURES : appears_in
    ACCOUNT ||--o{ QUEUES : queues
    MOVIE ||--o{ QUEUES : queued_title
    ACCOUNT ||--o{ RATES : rates
    MOVIE ||--o{ RATES : rated_title
    ACCOUNT o|--o{ LOGIN_USER : customer_login
    EMPLOYEE o|--o{ LOGIN_USER : employee_login
```

Each customer and employee profile references one PERSON. A person can belong to either or both roles. Each account has one customer and one subscription plan. FEATURES records cast membership. PLACES, ORDER_MOVIE and HANDLEDBY each use OrderID as their primary key. The rental procedure inserts the order and all three links atomically. LOGIN_USER has one target per login, with a role check distinguishing a customer account from an employee.

## Keys and functional dependencies

| Relation | Keys and dependencies |
|---|---|
| PERSON | PersonID → LastName, FirstName, Address, City, State, ZipCode, Telephone. |
| CUSTOMER | CustomerID → PersonID, EmailAddress, CreditCardNumber, Rating. The non-null UNIQUE PersonID is also a candidate key and determines the same customer row, including CustomerID. |
| EMPLOYEE | SocialSecurityNumber → PersonID, StartDate, HourlyRate, EmployeeType. The non-null UNIQUE PersonID is also a candidate key. |
| ACCOUNT | AccountNumber → CustomerID, AccountType, AccountCreationDate. CustomerID is not unique. |
| MOVIE | MovieID → MovieName, MovieType, DistributionFee, NumberOfCopies, Rating. Titles are not assumed unique. |
| ACTOR | ActorID → ActorName, Gender, Age, Rating. Names are not assumed unique. |
| ORDERR | OrderID → OrderDateTime, ReturnDateTime. |
| PLACES | OrderID → AccountNumber. |
| ORDER_MOVIE | OrderID → MovieID. |
| HANDLEDBY | OrderID → SocialSecurityNumber. |
| FEATURES | (MovieID, ActorID) is the composite key. There are no non-key attributes and no additional nontrivial dependencies asserted. |
| QUEUES | (AccountNumber, QueuePosition) → MovieID; (AccountNumber, MovieID) → QueuePosition. Both pairs are non-null candidate keys. The first is designated primary. |
| RATES | (AccountNumber, MovieID) → Rating. |
| LOGIN_USER | Username → PasswordHash, Role, AccountNumber, EmployeeSSN. The target foreign keys are indexed. Neither target is declared unique. |

Plan type determines the monthly fee in the sales query. The four prices are $10, $15, $20 and $25 for Lim, Unlim1, Unlim2 and Unlim3 respectively.

## Integrity and transaction behavior

- Foreign keys preserve references to customers, employees, movies and orders. Deleting an eligible customer or employee removes PERSON only if its other subtype no longer needs it. Historical order references can prevent deletion. Removing an account or employee also removes its linked LOGIN_USER rows.
- Queue positions are positive. Both the account/position pair and the account/movie pair are unique. Add, remove, and move operations validate the owner and maintain order.
- The rental procedure locks the account and movie, checks availability and the plan limits, records the order and removes the title from the queue. Limited accounts may have one active rental and two successful rentals per calendar month.
- A return timestamp must be at or after the rental time. Returning an order and trying the next eligible movie occur in a single JDBC transaction. Ratings range from 1 to 5 and require prior rental by the account.
- Inventory edits cannot reduce the number of copies below the number currently out. Allowed movie genres, subscription plans, employee types, nonnegative fees and ages are checked by the schema.
- The group implementation selects the largest order ID plus one when assigning an automatic ID. The primary key rejects collisions; simultaneous requests can require a retry. The representative order form also permits a user-entered ID.

## Query design

The availability view subtracts open orders from total inventory. Searching by title uses a bound substring condition per keyword; searching by cast uses a bound membership test per actor name. The indexes on primary keys, foreign keys, queue positions, and account/movie pairs support the joins and ordering. A keyword search may scan the small demo catalog.

Recommendations compare distinct previously rented titles and take the customers with the greatest positive overlap. Their unseen titles are ranked by the number of contributing neighbors. The best-seller report counts orders and preserves ties in rank. Busiest representatives and most-active customers are calculated from rental history.

## Snapshot and assumptions

The group's December dump includes its test activity: 15 orders, two accounts, and four application logins. Customer and movie popularity scores and individual RATES rows are separate. The monthly income estimate assumes that each retained account was active from its opening date and that the current plan fee applied for the full month. The database has no historical billing ledger.

The submission dump preserves the original INSERT values. The availability view uses the same table names and capitalization as the Java queries. The account that imports the dump owns the view and stored procedures. Import the submission on a fresh server without an existing 3Movies4Rent schema.

# 3Movies4Rent - Online Movie Rental System
Developed as a group project for CSE 305: Database Systems at Stony Brook University.

## Project Team 
- Kathleen H. 
- Kefei Z. 
- Rishabh M.
- Benjamin Y.
  
## My Contributions
- Wrote the E-R Model rationale and relational schema design.
- Created the MySQL database dump and wrote parameterized SQL queries, transactions, stored procedures, and views.
- Documented SQL transaction and recorded execution results.
- Implemented Java classes and DAOs for movies, actors, orders, accounts, customers, and employees.
- Developed and modified the GUI using JSP and HTML.
  
## Repository contents
- `MovieRentalPA3 2/` — the Maven project (pom.xml, Java, Servlet and JSP source)
- `3Movies4Rent.sql` — MySQL dump (tables, data, view, stored procedures, login accounts)
- [MovieRentalPA3.war](MovieRentalPA3.war) — deployable WAR file with Java sources
- [Database design and E-R diagram](docs/DESIGN.md) — relationships, functional dependencies, constraints and query design
- [User guide](docs/USER_GUIDE.md) — instructions for customers, representatives and managers

## Requirements
- JDK 8
- Eclipse IDE for Enterprise Java and Web Developers
- Apache Tomcat 9
- MySQL 8

## 1. Database setup
1. Import the dump as root into a **fresh MySQL 8 instance without an existing `3Movies4Rent` database**. It creates the database, tables, view, stored procedures and demo records:
   `mysql -u root -p < 3Movies4Rent.sql`
   (or in MySQL Workbench: Server → Data Import → Import from Self-Contained File)
2. Create the database user the app connects as:
```sql
CREATE USER IF NOT EXISTS 'pa3_user'@'localhost' IDENTIFIED BY 'YOUR_OWN_PASSWORD';
GRANT SELECT, INSERT, UPDATE, DELETE, EXECUTE ON `3Movies4Rent`.* TO 'pa3_user'@'localhost';
FLUSH PRIVILEGES;
```
3. Authenticate the database account over a local TLS connection before the first website login. Repeat after restarting MySQL. The supplied WAR uses an unencrypted loopback JDBC connection and relies on MySQL’s authentication cache. This query also checks the availability view. The demo contains three movies.
   `mysql --protocol=TCP --ssl-mode=REQUIRED -h 127.0.0.1 -P 3306 -u pa3_user -p -D 3Movies4Rent -e "SELECT COUNT(*) FROM V_MOVIE_AVAILABILITY"`

### Back up the database

From a shell, run the following command as a database administrator to save the current data, view and stored procedures. Choose a new output filename for each backup and keep it private because it includes customer records and login hashes.

```sh
mysqldump -u root -p --single-transaction --routines --triggers --events --set-gtid-purged=OFF --no-tablespaces --databases 3Movies4Rent > 3Movies4Rent-backup.sql
```

To restore that backup to a fresh MySQL instance, run `mysql -u root -p < 3Movies4Rent-backup.sql`, then follow steps 2 and 3 above to configure the application’s database user.

## 2. Database password
In Eclipse: Servers view → double-click Tomcat v9.0 → Open launch configuration → Environment tab → Add:
- Name: `PA3_DB_PASSWORD`
- Value: the password you gave `pa3_user`

The app connects to `jdbc:mysql://localhost:3306/3Movies4Rent` as `pa3_user`. No password is stored in the code.

## 3. Running the app
1. Eclipse: File → Import → Maven → Existing Maven Projects → select the `MovieRentalPA3 2` folder → Finish. Then right-click the project → Maven → Update Project.
2. Servers view → right-click Tomcat v9.0 → Add and Remove → add the project → Start.
3. Open http://localhost:8080/MovieRentalPA3/app

## Login accounts
All four accounts use the password `123`.

| Username | Role |
|---|---|
| lewis | Customer |
| victor | Customer |
| representative | Customer Representative |
| manager | Manager |

## Notes
- The dump contains the course demo data plus some test rentals made while testing.
- Every page has a Help drop-down menu with instructions for that user's role.
- Lewis has already rented every movie in this data, so his Recommendations list is empty. Log in as victor to see a recommendation.

## GUI changes from the TA's starter
- Updated the login system to require the correct username and password instead of accepting any nonempty password.
- Added a Help drop-down menu with instructions specific to each user role.
- Updated Search Movies to allow customers to search by movie name, genre, keywords, and actor names. For example, entering "The" can return "The Godfather."
- Updated the Add to Queue button to prevent customers from adding the same movie to their queue twice.
- Connected the Up, Down, Rent, and Remove buttons in My Queue to the database.
- Updated My Rentals to display current rentals and rental history.
- Added the option to rate current and previously rented movies from 1 to 5.
- Added automatic rental after a customer returns a movie. The movie in position 1 of My Rental Queue is rented first if it is available and the subscription plan allows it. If the movie is unavailable, the system checks the next movie in the queue until an eligible movie is found. If none are eligible, no new rental is created. We assumed that automatic rentals should be implemented because the original GUI included Up and Down buttons for changing the order of movies in the queue. In a non-automatic system where you manually click Rent next to whichever movie you want, the order of the queue would not affect which movie is rented next. An automatic rental system makes the Up and Down buttons serve a more functional purpose. Automatic rentals are limited to one movie per return rather than filling all available rental slots. This ensures that the Rent button still serves a functional purpose by allowing customers to manually fill unused rental slots or rent a specific movie regardless of its position in the queue.
- Updated Recommendations to suggest movies based on customers with similar rental histories.
- Added a Best-Selling Movies table showing movie rankings and total rentals.
- Updated My Account to display customer and account details from the database.
- Updated Movie Inventory to show total copies, rented copies, available copies, distribution fees, ratings, and actor names.
- Added the option to add, edit, and delete movies.
- Added the option to add and delete actors, edit their ages and ratings, and assign or remove actors from movies using Movie ID and Actor ID.
- Added the option to add and delete employees and edit their hourly rates, including a drop-down menu to select whether a new employee is a manager or customer representative.
- Added the option to add and delete customers.
- Added a Monthly Sales Report where managers can select a month and year to view the estimated income.
- Added rental reports by movie name, movie type, and customer name.
- Added a Most Active Customers table showing customers with the highest number of rentals.
- Added a Most Actively Rented Movies table showing movies ranked by their total number of rentals.
- Added a Busiest Customer Representatives table showing the customer representatives who handled the most orders.
- Updated Movie Search to display movies and their availability.
- Updated the Edit Customers option to allow representatives to update a customer's name, address, city, state, ZIP code, telephone number, email, rating, and credit card number.
- Added a customer selection drop-down menu and a Load Customer button that retrieves the customer's existing information.
- Added a Credit Card column that displays only the last four digits of each customer's credit card.
- Added the option to enter a new credit card number when editing a customer. Leaving this field blank preserves the existing credit card number.
- Added a Customer Mailing List showing the customers' name, address, and email address.
- Added a drop-down menu to select a customer and generate movie suggestions based on their rental history.
- Added an Open Account option where representatives can enter an account number, select a customer and subscription plan, and enter the account creation date.
- Added a Record Order option where representatives can enter the Order ID, account number, Movie ID, and rental date and time.
- Updated the Employees (Read Only) page to display employee information without showing hourly rates.

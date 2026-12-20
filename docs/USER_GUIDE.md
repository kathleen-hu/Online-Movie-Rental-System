# Using 3Movies4Rent

Open the main page and enter the username and password for your account. The [team README](../README.md#login-accounts) lists the four course demo logins. Each role has a navigation menu and a Help selector. Log out before switching roles. The separate **Movie Catalog** page shows the titles available in the database.

## Customer

**My Account** shows the selected customer's identity, contact email, masked payment information, account number, plan and opening date. Lewis has the two-at-a-time unlimited plan (`Unlim2`). Victor has the limited plan (`Lim`).

Open **Search Movies** to find a title. Type a word from the movie name, use the genre selector, or enter an actor's full name. Separate multiple title keywords or actor names with commas. A filtered search returns available titles that match all supplied criteria. Use **Add to Queue** to keep a movie for later. The unfiltered catalog can also show unavailable titles.

In **My Queue**, use **Up** and **Down** to choose the order. **Rent** checks the available stock and your plan. **Remove** takes a movie out of the queue. Signing out and coming back preserves changes.

In **My Rentals**, open orders appear under Currently Rented. Return an order to close it. If you can rent again, the system checks your queue from the top and issues at most one eligible movie; an unavailable title can stay in the queue. Use the rating controls to rate a current or past rental from 1 to 5.

The limited plan allows one active rental and at most two rentals in a calendar month. Unlimited plans allow one, two, or three active rentals according to plan. Recommendations use movies rented by customers with similar histories. They can be empty when you have already rented every title. In the supplied snapshot, Lewis has seen all three titles. The best-seller table uses all customers' rental counts.

## Customer representative

Use **Customers** to find, add, edit, or delete customer information. Choose a customer and load the current values before editing. Leave the new card field blank to preserve the existing card. The same screen provides a mailing list and lets you request suggestions for a selected customer.

Use **Accounts** to open a subscription. Opening one creates the account record. A database administrator must separately provision a website login for a new user. Use **Orders** to record a rental with the account number, movie ID, unused order ID and date/time. Rental limits and copy availability still apply. **Employees** gives a read-only listing with hourly rates omitted.

## Manager

Use **Movie Inventory** to see titles, copy counts, available inventory, fees, actors and popularity. Forms let you add, edit and delete movie records. The **Actors** screen maintains actors and cast membership by movie and actor ID. **Employees** supports adding staff, editing hourly pay and deleting unreferenced employees. Historical rentals can prevent deletion.

Use **Orders** to run the monthly subscription-income estimate or filter rental records by title, type, or customer name. Use **Customers** for the most active customers, **Employees** for busiest representatives, and **Movie Inventory** for most actively rented titles. With the supplied accounts the December 2026 subscription estimate is $30.

## Demo checks

The December dump starts with 15 orders. The Godfather has two available copies, Shawshank Redemption has one, and Borat has one. To see persistence, add a movie to the customer's queue, sign out, and sign in again with the same account. Changes made after importing the dump affect later counts and reports.

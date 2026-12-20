package dao;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.*;
import model.Customer;

public class CustomerDao {

    private static final String DB_URL = "jdbc:mysql://localhost:3306/3Movies4Rent?serverTimezone=America/New_York&useSSL=false";
    private static final String DB_USERNAME = "pa3_user";

    public List<Customer> getCustomers() {
        List<Customer> customers = new ArrayList<>();

        String password = System.getenv("PA3_DB_PASSWORD");

        if (password == null || password.isEmpty()) {
            throw new IllegalStateException("PA3_DB_PASSWORD environment variable is not set.");
        }

        String sql = "SELECT P.PersonID, P.FirstName, P.LastName, P.Address, P.City, P.State, P.ZipCode, P.Telephone, C.CustomerID, C.EmailAddress, C.Rating, CONCAT('****', RIGHT(C.CreditCardNumber, 4)) AS CreditCardNumber FROM PERSON P JOIN CUSTOMER C ON C.PersonID = P.PersonID ORDER BY C.CustomerID";
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            try (Connection connection = DriverManager.getConnection(DB_URL, DB_USERNAME, password);
                 PreparedStatement customerStatement = connection.prepareStatement(sql);
                 ResultSet resultSet = customerStatement.executeQuery()) {

                while (resultSet.next()) {
                    Customer customer = new Customer(resultSet.getString("CustomerID"), resultSet.getString("FirstName"), resultSet.getString("LastName"), resultSet.getString("EmailAddress"), resultSet.getString("City"), resultSet.getString("State"), resultSet.getString("Rating"));

                    customer.setPersonId(resultSet.getInt("PersonID"));
                    customer.setAddress(resultSet.getString("Address"));
                    customer.setZipCode(resultSet.getString("ZipCode"));
                    customer.setTelephone(resultSet.getString("Telephone"));
                    customer.setCreditCardNumber(resultSet.getString("CreditCardNumber"));

                    customers.add(customer);
                }
            }
        } catch (ClassNotFoundException | SQLException e) {
            throw new RuntimeException("CustomerDao: Unable to load customers from MySQL.", e);
        }

        return customers;
    }

    public Customer getCustomer(String id) {

        String password = System.getenv("PA3_DB_PASSWORD");

        String sql = "SELECT P.PersonID, P.FirstName, P.LastName, P.Address, P.City, P.State, P.ZipCode, P.Telephone, C.CustomerID, C.EmailAddress, C.Rating, CONCAT('****', RIGHT(C.CreditCardNumber, 4)) AS CreditCardNumber FROM PERSON P JOIN CUSTOMER C ON C.PersonID = P.PersonID WHERE C.CustomerID = ?";
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            try (Connection connection = DriverManager.getConnection(DB_URL, DB_USERNAME, password);
                 PreparedStatement customerStatement = connection.prepareStatement(sql)) {

            	customerStatement.setString(1, id);

                try (ResultSet resultSet = customerStatement.executeQuery()) {

                    if (resultSet.next()) {

                        Customer customer = new Customer(resultSet.getString("CustomerID"), resultSet.getString("FirstName"), resultSet.getString("LastName"), resultSet.getString("EmailAddress"), resultSet.getString("City"), resultSet.getString("State"), resultSet.getString("Rating"));

                        customer.setPersonId(resultSet.getInt("PersonID"));
                        customer.setAddress(resultSet.getString("Address"));
                        customer.setZipCode(resultSet.getString("ZipCode"));
                        customer.setTelephone(resultSet.getString("Telephone"));
                        customer.setCreditCardNumber(resultSet.getString("CreditCardNumber"));

                        return customer;
                    }
                }
            }

        } catch (ClassNotFoundException | SQLException e) {
            throw new RuntimeException("CustomerDao: Unable to load customer.", e);
        }

        return null;
    }

    public void addCustomer(int personId, String lastName, String firstName, String address, String city, String state, String zipCode, String telephone, String customerId, String email, String creditCardNumber, int rating) {

        String password = System.getenv("PA3_DB_PASSWORD");

        String sql1 = "INSERT INTO PERSON (PersonID, LastName, FirstName, Address, City, State, ZipCode, Telephone) VALUES (?, ?, ?, ?, ?, ?, ?, ?)";
        String sql2 = "INSERT INTO CUSTOMER (PersonID, CustomerID, EmailAddress, CreditCardNumber, Rating) VALUES (?, ?, ?, ?, ?)";

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            try (Connection connection = DriverManager.getConnection(DB_URL, DB_USERNAME, password)) {

                connection.setTransactionIsolation(Connection.TRANSACTION_READ_COMMITTED);
                connection.setAutoCommit(false);

                try (PreparedStatement customerA = connection.prepareStatement(sql1);
                     PreparedStatement customerB = connection.prepareStatement(sql2)) {

                    customerA.setInt(1, personId);
                    customerA.setString(2, lastName);
                    customerA.setString(3, firstName);
                    customerA.setString(4, address);
                    customerA.setString(5, city);
                    customerA.setString(6, state);
                    customerA.setString(7, zipCode);
                    customerA.setString(8, telephone);

                    customerA.executeUpdate();

                    customerB.setInt(1, personId);
                    customerB.setString(2, customerId);
                    customerB.setString(3, email);
                    customerB.setString(4, creditCardNumber);
                    customerB.setInt(5, rating);

                    customerB.executeUpdate();

                    connection.commit();

                } catch (SQLException e) {
                    connection.rollback();
                    throw e;
                }
            }
        } catch (ClassNotFoundException | SQLException e) {
            throw new RuntimeException("CustomerDao: Unable to add customer.", e);
        }
    }

    public void editCustomer(String customerId, String firstName, String lastName, String email, String address, String city, String state, String zipCode, String telephone, int rating, String creditCardNumber) {

        String password = System.getenv("PA3_DB_PASSWORD");

        String sql = "UPDATE PERSON P JOIN CUSTOMER C ON P.PersonID = C.PersonID SET P.FirstName = ?, P.LastName = ?, C.EmailAddress = ?, P.Address = ?, P.City = ?, P.State = ?, P.ZipCode = ?, P.Telephone = ?, C.Rating = ?, C.CreditCardNumber = COALESCE(NULLIF(?, ''), C.CreditCardNumber) WHERE C.CustomerID = ?";

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            try (Connection connection = DriverManager.getConnection(DB_URL, DB_USERNAME, password)) {

                connection.setTransactionIsolation(Connection.TRANSACTION_READ_COMMITTED);
                connection.setAutoCommit(false);

                try (PreparedStatement customerStatement = connection.prepareStatement(sql)) {

                	customerStatement.setString(1, firstName);
                	customerStatement.setString(2, lastName);
                	customerStatement.setString(3, email);
                	customerStatement.setString(4, address);
                	customerStatement.setString(5, city);
                	customerStatement.setString(6, state);
                	customerStatement.setString(7, zipCode);
                	customerStatement.setString(8, telephone);
                	customerStatement.setInt(9, rating);
                	customerStatement.setString(10, creditCardNumber);
                	customerStatement.setString(11, customerId);

                    if (customerStatement.executeUpdate() == 0) {
                        throw new SQLException("Customer not found.");
                    }

                    connection.commit();

                } catch (SQLException e) {
                    connection.rollback();
                    throw e;
                }
            }
        } catch (ClassNotFoundException | SQLException e) {
            throw new RuntimeException("CustomerDao: Unable to edit customer.", e);
        }
    }
    public void deleteCustomer(String customerId) {

        String password = System.getenv("PA3_DB_PASSWORD");

        String sql = "CALL delete_customer(?)";

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            try (Connection connection = DriverManager.getConnection(DB_URL, DB_USERNAME, password)) {

                connection.setTransactionIsolation(Connection.TRANSACTION_READ_COMMITTED);
                connection.setAutoCommit(false);

                try (PreparedStatement customerStatement = connection.prepareStatement(sql)) {

                	customerStatement.setString(1, customerId);

                	customerStatement.executeUpdate();

                    connection.commit();

                } catch (SQLException e) {
                    connection.rollback();
                    throw e;
                }
            }
        } catch (ClassNotFoundException | SQLException e) {
            throw new RuntimeException("CustomerDao: Unable to delete customer.", e);
        }
    }
        public List<Customer> getMailingList() {

            List<Customer> customers = new ArrayList<>();

            String password = System.getenv("PA3_DB_PASSWORD");

            String sql = "SELECT c.CustomerID, p.FirstName, p.LastName, p.Address, p.City, p.State, p.ZipCode, c.EmailAddress FROM CUSTOMER c JOIN PERSON p ON p.PersonID = c.PersonID ORDER BY p.LastName, p.FirstName, c.CustomerID";

            try {
                Class.forName("com.mysql.cj.jdbc.Driver");

                try (Connection connection = DriverManager.getConnection(DB_URL, DB_USERNAME, password);
                     PreparedStatement customerStatement = connection.prepareStatement(sql);
                     ResultSet resultSet = customerStatement.executeQuery()) {

                    while (resultSet.next()) {
                        Customer customer = new Customer(resultSet.getString("CustomerID"), resultSet.getString("FirstName"), resultSet.getString("LastName"), resultSet.getString("EmailAddress"), resultSet.getString("City"), resultSet.getString("State"), "");

                        customer.setAddress(resultSet.getString("Address"));
                        customer.setZipCode(resultSet.getString("ZipCode"));

                        customers.add(customer);
                    }
                }
            } catch (ClassNotFoundException | SQLException e) {
                throw new RuntimeException("CustomerDao: Unable to load mailing list.", e);
            }

            return customers;
        }
        public List<Customer> getMostActiveCustomers() {

            List<Customer> customers = new ArrayList<>();

            String password = System.getenv("PA3_DB_PASSWORD");

            String sql = "WITH rental_counts AS (SELECT ac.CustomerID, COUNT(om.OrderID) AS TotalRentals FROM ACCOUNT ac JOIN PLACES pl ON pl.AccountNumber = ac.AccountNumber JOIN ORDERR o ON o.OrderID = pl.OrderID JOIN ORDER_MOVIE om ON om.OrderID = o.OrderID GROUP BY ac.CustomerID) SELECT c.CustomerID, p.FirstName, p.LastName, rc.TotalRentals FROM rental_counts rc JOIN CUSTOMER c ON c.CustomerID = rc.CustomerID JOIN PERSON p ON p.PersonID = c.PersonID WHERE rc.TotalRentals > 0 AND rc.TotalRentals = (SELECT MAX(TotalRentals) FROM rental_counts) ORDER BY c.CustomerID";

            try {
                Class.forName("com.mysql.cj.jdbc.Driver");

                try (Connection connection = DriverManager.getConnection(DB_URL, DB_USERNAME, password);
                     PreparedStatement customerStatement = connection.prepareStatement(sql);
                     ResultSet resultSet = customerStatement.executeQuery()) {

                    while (resultSet.next()) {
                        Customer customer = new Customer(resultSet.getString("CustomerID"), resultSet.getString("FirstName"), resultSet.getString("LastName"), "", "", "", "");

                        customer.setTotalRentals(resultSet.getInt("TotalRentals"));

                        customers.add(customer);
                    }
                }
            } catch (ClassNotFoundException | SQLException e) {
                throw new RuntimeException("CustomerDao: Unable to load most active customers.", e);
            }

            return customers;
        }
    }
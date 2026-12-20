package dao;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.*;
import model.Employee;

public class EmployeeDao {

    private static final String DB_URL = "jdbc:mysql://localhost:3306/3Movies4Rent?serverTimezone=America/New_York&useSSL=false";
    private static final String DB_USERNAME = "pa3_user";

    public List<Employee> getEmployees() {
        return getEmployees(true);
    }

    public List<Employee> getEmployees(boolean showHourlyRate) {

        List<Employee> employees = new ArrayList<>();

        String password = System.getenv("PA3_DB_PASSWORD");

        String sql;

        if (showHourlyRate) {
            sql = "SELECT e.SocialSecurityNumber, e.PersonID, p.FirstName, p.LastName, p.Address, p.City, p.State, p.ZipCode, p.Telephone, e.StartDate, e.HourlyRate, e.EmployeeType FROM EMPLOYEE e JOIN PERSON p ON p.PersonID = e.PersonID ORDER BY p.LastName, p.FirstName, e.SocialSecurityNumber";
        } else {
            sql = "SELECT e.SocialSecurityNumber, e.PersonID, p.FirstName, p.LastName, p.Address, p.City, p.State, p.ZipCode, p.Telephone, e.StartDate, e.EmployeeType FROM EMPLOYEE e JOIN PERSON p ON p.PersonID = e.PersonID ORDER BY p.LastName, p.FirstName, e.SocialSecurityNumber";
        }

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            try (Connection connection = DriverManager.getConnection(DB_URL, DB_USERNAME, password);
                 PreparedStatement employeeStatement = connection.prepareStatement(sql);
                 ResultSet resultSet = employeeStatement.executeQuery()) {

                while (resultSet.next()) {

                    int rate = 0;

                    if (showHourlyRate) {
                        rate = resultSet.getInt("HourlyRate");
                    }

                    boolean manager = "Manager".equals(resultSet.getString("EmployeeType"));

                    Employee employee = new Employee(resultSet.getString("SocialSecurityNumber"), resultSet.getString("FirstName"), resultSet.getString("LastName"), resultSet.getString("City"), resultSet.getString("State"), resultSet.getString("StartDate"), rate, manager);

                    employee.setPersonId(resultSet.getInt("PersonID"));
                    employee.setAddress(resultSet.getString("Address"));
                    employee.setZipCode(resultSet.getString("ZipCode"));
                    employee.setTelephone(resultSet.getString("Telephone"));

                    employees.add(employee);
                }
            }

        } catch (ClassNotFoundException | SQLException e) {
            throw new RuntimeException("EmployeeDao: Unable to load employees.", e);
        }

        return employees;
    }

    public void addEmployee(int personId, String lastName, String firstName, String address, String city, String state, String zipCode, String telephone, String ssn, String startDate, int hourlyRate, String employeeType) {

        String password = System.getenv("PA3_DB_PASSWORD");

        String sql1 = "INSERT INTO PERSON (PersonID, LastName, FirstName, Address, City, State, ZipCode, Telephone) VALUES (?, ?, ?, ?, ?, ?, ?, ?)";

        String sql2 = "INSERT INTO EMPLOYEE (SocialSecurityNumber, PersonID, StartDate, HourlyRate, EmployeeType) VALUES (?, ?, ?, ?, ?)";

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            try (Connection connection = DriverManager.getConnection(DB_URL, DB_USERNAME, password)) {

                connection.setTransactionIsolation(Connection.TRANSACTION_READ_COMMITTED);
                connection.setAutoCommit(false);

                try (PreparedStatement employeeA = connection.prepareStatement(sql1);
                     PreparedStatement employeeB = connection.prepareStatement(sql2)) {

                	employeeA.setInt(1, personId);
                	employeeA.setString(2, lastName);
                	employeeA.setString(3, firstName);
                	employeeA.setString(4, address);
                	employeeA.setString(5, city);
                	employeeA.setString(6, state);
                	employeeA.setString(7, zipCode);
                	employeeA.setString(8, telephone);

                	employeeA.executeUpdate();

                	employeeB.setString(1, ssn);
                	employeeB.setInt(2, personId);
                    if (startDate == null || startDate.isEmpty()) {
                    	employeeB.setString(3, null);
                    } else {
                    	employeeB.setString(3, startDate);
                    }
                    employeeB.setInt(4, hourlyRate);
                    employeeB.setString(5, employeeType);

                    employeeB.executeUpdate();

                    connection.commit();

                } catch (SQLException e) {
                    connection.rollback();
                    throw e;
                }
            }

        } catch (ClassNotFoundException | SQLException e) {
            throw new RuntimeException("EmployeeDao: Unable to add employee.", e);
        }
    }

    public void editEmployee(String ssn, int hourlyRate) {

        String password = System.getenv("PA3_DB_PASSWORD");

        String sql = "UPDATE EMPLOYEE SET HourlyRate = ? WHERE SocialSecurityNumber = ?";

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            try (Connection connection = DriverManager.getConnection(DB_URL, DB_USERNAME, password)) {

                connection.setTransactionIsolation(Connection.TRANSACTION_READ_COMMITTED);
                connection.setAutoCommit(false);

                try (PreparedStatement employeeStatement = connection.prepareStatement(sql)) {

                	employeeStatement.setInt(1, hourlyRate);
                	employeeStatement.setString(2, ssn);

                	employeeStatement.executeUpdate();

                    connection.commit();

                } catch (SQLException e) {
                    connection.rollback();
                    throw e;
                }
            }

        } catch (ClassNotFoundException | SQLException e) {
            throw new RuntimeException("EmployeeDao: Unable to edit employee.", e);
        }
    }

    public void deleteEmployee(String ssn) {

        String password = System.getenv("PA3_DB_PASSWORD");

        String sql = "CALL delete_employee(?)";

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            try (Connection connection = DriverManager.getConnection(DB_URL, DB_USERNAME, password)) {

                connection.setTransactionIsolation(Connection.TRANSACTION_READ_COMMITTED);
                connection.setAutoCommit(false);

                try (PreparedStatement employeeStatement = connection.prepareStatement(sql)) {

                	employeeStatement.setString(1, ssn);

                	employeeStatement.executeUpdate();

                    connection.commit();

                } catch (SQLException e) {
                    connection.rollback();
                    throw e;
                }
            }

        } catch (ClassNotFoundException | SQLException e) {
            throw new RuntimeException("EmployeeDao: Unable to delete employee.", e);
        }
    }

    public List<Employee> getBusiestRepresentatives() {

        List<Employee> employees = new ArrayList<>();

        String password = System.getenv("PA3_DB_PASSWORD");

        String sql = "WITH representative_counts AS (SELECT e.SocialSecurityNumber, p.FirstName, p.LastName, COUNT(om.OrderID) AS OrdersHandled FROM EMPLOYEE e JOIN PERSON p ON p.PersonID = e.PersonID LEFT JOIN HANDLEDBY h ON h.SocialSecurityNumber = e.SocialSecurityNumber LEFT JOIN ORDERR o ON o.OrderID = h.OrderID LEFT JOIN ORDER_MOVIE om ON om.OrderID = o.OrderID WHERE e.EmployeeType = 'CustomerRepresentative' GROUP BY e.SocialSecurityNumber, p.FirstName, p.LastName) SELECT SocialSecurityNumber, FirstName, LastName, OrdersHandled FROM representative_counts WHERE OrdersHandled > 0 AND OrdersHandled = (SELECT MAX(OrdersHandled) FROM representative_counts) ORDER BY SocialSecurityNumber";

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            try (Connection connection = DriverManager.getConnection(DB_URL, DB_USERNAME, password);
                 PreparedStatement employeeStatement = connection.prepareStatement(sql);
                 ResultSet resultSet = employeeStatement.executeQuery()) {

                while (resultSet.next()) {

                    Employee employee = new Employee(resultSet.getString("SocialSecurityNumber"), resultSet.getString("FirstName"), resultSet.getString("LastName"), "", "", "", 0, false);

                    employee.setOrdersHandled(resultSet.getInt("OrdersHandled"));

                    employees.add(employee);
                }
            }

        } catch (ClassNotFoundException | SQLException e) {
            throw new RuntimeException("EmployeeDao: Unable to load busiest representatives.", e);
        }

        return employees;
    }
}
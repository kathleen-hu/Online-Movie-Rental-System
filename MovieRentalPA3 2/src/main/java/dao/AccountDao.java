package dao;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.*;
import model.Account;

public class AccountDao {

    private static final String DB_URL = "jdbc:mysql://localhost:3306/3Movies4Rent?serverTimezone=America/New_York&useSSL=false";
    private static final String DB_USERNAME = "pa3_user";

    public List<Account> getAccounts() {

        List<Account> accounts = new ArrayList<>();

        String password = System.getenv("PA3_DB_PASSWORD");

        String sql = "SELECT a.AccountNumber, a.CustomerID, a.AccountType, a.AccountCreationDate, q.MovieID FROM ACCOUNT a LEFT JOIN QUEUES q ON a.AccountNumber = q.AccountNumber ORDER BY a.AccountNumber, q.QueuePosition";

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            try (Connection connection = DriverManager.getConnection(DB_URL, DB_USERNAME, password);
                 PreparedStatement accountStatement = connection.prepareStatement(sql);
                 ResultSet resultSet = accountStatement.executeQuery()) {

                while (resultSet.next()) {
                	Integer movieId = resultSet.getInt("MovieID");

                	if (resultSet.wasNull()) {
                	    movieId = null;
                	}

                	accounts.add(new Account(resultSet.getInt("AccountNumber"), resultSet.getString("CustomerID"), resultSet.getString("AccountType"), resultSet.getString("AccountCreationDate"), movieId));
                }
            }

        } catch (ClassNotFoundException | SQLException e) {
            throw new RuntimeException("AccountDao: Unable to load accounts.", e);
        }

        return accounts;
    }

    public Account getAccount(int id) {

        for (Account a : getAccounts()) {
            if (a.getAccountNo() == id) {
                return a;
            }
        }

        return null;
    }

    public void openAccount(int accountNo, String customerId, String accountType, String dateOpened) {

        String password = System.getenv("PA3_DB_PASSWORD");

        String sql = "INSERT INTO ACCOUNT (AccountNumber, CustomerID, AccountType, AccountCreationDate) VALUES (?, ?, ?, ?)";

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            try (Connection connection = DriverManager.getConnection(DB_URL, DB_USERNAME, password)) {

                connection.setTransactionIsolation(Connection.TRANSACTION_READ_COMMITTED);
                connection.setAutoCommit(false);

                try (PreparedStatement accountStatement = connection.prepareStatement(sql)) {

                	accountStatement.setInt(1, accountNo);
                	accountStatement.setString(2, customerId);
                	accountStatement.setString(3, accountType);
                	accountStatement.setString(4, dateOpened);

                	accountStatement.executeUpdate();

                    connection.commit();

                } catch (SQLException e) {
                    connection.rollback();
                    throw e;
                }
            }

        } catch (ClassNotFoundException | SQLException e) {
            throw new RuntimeException("AccountDao: Unable to open account.", e);
        }
    }
}
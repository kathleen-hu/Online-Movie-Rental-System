package dao;

import java.sql.*;
import java.util.Locale;
import org.mindrot.jbcrypt.BCrypt;

public class LoginDao {

    private static final String DB_URL = "jdbc:mysql://localhost:3306/3Movies4Rent?serverTimezone=America/New_York&useSSL=false";
    private static final String DB_USERNAME = "pa3_user";

    public String login(String username, String password) {

        if (username == null || password == null || password.isEmpty()) {
            return null;
        }

        String dbPassword = System.getenv("PA3_DB_PASSWORD");
        String sql = "SELECT PasswordHash, Role FROM LOGIN_USER WHERE Username = ?";

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            try (
                Connection connection = DriverManager.getConnection(DB_URL, DB_USERNAME, dbPassword);
                PreparedStatement loginStatement = connection.prepareStatement(sql)
            ) {

            	loginStatement.setString(1, username.trim().toLowerCase(Locale.ROOT));

                try (ResultSet resultSet = loginStatement.executeQuery()) {

                    if (resultSet.next()) {

                        String passwordHash = resultSet.getString("PasswordHash");

                        if (BCrypt.checkpw(password, passwordHash)) {
                            return resultSet.getString("Role");
                        }
                    }
                }
            }

        } catch (ClassNotFoundException | SQLException e) {
            throw new RuntimeException(
                "LoginDao: Unable to authenticate user.", e
            );
        }

        return null;
    }

    public int accountNo(String username) {

        if (username == null) {
            return -1;
        }

        String password = System.getenv("PA3_DB_PASSWORD");
        String sql = "SELECT AccountNumber FROM LOGIN_USER WHERE Username = ? AND Role = 'customer'";

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            try (
                Connection connection = DriverManager.getConnection(DB_URL, DB_USERNAME, password);
                PreparedStatement loginStatement = connection.prepareStatement(sql)
            ) {

            	loginStatement.setString(1, username.trim().toLowerCase(Locale.ROOT));

                try (ResultSet resultSet = loginStatement.executeQuery()) {

                    if (resultSet.next()) {

                        int accountNo = resultSet.getInt("AccountNumber");

                        return resultSet.wasNull() ? -1 : accountNo;
                    }
                }
            }

        } catch (ClassNotFoundException | SQLException e) {
            throw new RuntimeException(
                "LoginDao: Unable to retrieve account number.", e
            );
        }

        return -1;
    }
}
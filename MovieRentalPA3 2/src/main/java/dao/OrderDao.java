package dao;

import java.io.Serializable;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.ArrayList;
import java.util.List;
import model.Movie;
import model.Order;

public class OrderDao implements Serializable {

    private static final long serialVersionUID = 1L;

    private static final String DB_URL = "jdbc:mysql://localhost:3306/3Movies4Rent?serverTimezone=America/New_York&useSSL=false";
    private static final String DB_USERNAME = "pa3_user";

    private static final DateTimeFormatter ORDER_TIME = DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm:ss");

    public List<Order> getOrders() {

        List<Order> orders = new ArrayList<>();

        String password = System.getenv("PA3_DB_PASSWORD");

        String sql = "SELECT o.OrderID, p.AccountNumber, om.MovieID, o.OrderDateTime, o.ReturnDateTime FROM ORDERR o JOIN PLACES p ON o.OrderID = p.OrderID JOIN ORDER_MOVIE om ON o.OrderID = om.OrderID ORDER BY o.OrderID";

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            try (Connection connection = DriverManager.getConnection(DB_URL, DB_USERNAME, password);
                 PreparedStatement orderStatement = connection.prepareStatement(sql);
                 ResultSet resultSet = orderStatement.executeQuery()) {

                while (resultSet.next()) {
                    orders.add(new Order(resultSet.getInt("OrderID"), resultSet.getInt("AccountNumber"), resultSet.getInt("MovieID"), resultSet.getString("OrderDateTime"), resultSet.getString("ReturnDateTime")));
                }
            }

        } catch (ClassNotFoundException | SQLException e) {
            throw new RuntimeException("OrderDao: Unable to load orders.", e);
        }

        return orders;
    }

    public List<Order> getOrdersByAccount(int accountNo) {

        List<Order> result = new ArrayList<>();

        for (Order order : getOrders()) {
            if (order.getAccountNo() == accountNo) {
                result.add(order);
            }
        }

        return result;
    }

    public List<Order> getActiveByAccount(int accountNo) {

        List<Order> result = new ArrayList<>();

        for (Order order : getOrdersByAccount(accountNo)) {
            if (order.isActive()) {
                result.add(order);
            }
        }

        return result;
    }

    public List<Order> getHistoryByAccount(int accountNo) {

        List<Order> result = new ArrayList<>();

        for (Order order : getOrdersByAccount(accountNo)) {
            if (!order.isActive()) {
                result.add(order);
            }
        }

        return result;
    }

    public List<Integer> getQueue(int accountNo) {

        List<Integer> queue = new ArrayList<>();

        String password = System.getenv("PA3_DB_PASSWORD");

        String sql = "SELECT MovieID FROM QUEUES WHERE AccountNumber = ? ORDER BY QueuePosition";

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            try (Connection connection = DriverManager.getConnection(DB_URL, DB_USERNAME, password);
                 PreparedStatement orderStatement = connection.prepareStatement(sql)) {

            	orderStatement.setInt(1, accountNo);

                try (ResultSet resultSet = orderStatement.executeQuery()) {

                    while (resultSet.next()) {
                        queue.add(resultSet.getInt("MovieID"));
                    }
                }
            }

        } catch (ClassNotFoundException | SQLException e) {
            throw new RuntimeException("OrderDao: Unable to load queue.", e);
        }

        return queue;
    }

    public boolean inQueue(int accountNo, int movieId) {
        return getQueue(accountNo).contains(movieId);
    }

    public int available(Movie movie) {

        if (movie == null) {
            return 0;
        }

        int rented = 0;

        for (Order order : getOrders()) {
            if (order.isActive() && order.getMovieId() == movie.getId()) {
                rented++;
            }
        }

        return Math.max(0, movie.getCopiesAvailable() - rented);
    }

    public String addToQueue(Movie movie, int accountNo, String customerId) {

        if (movie == null) {
            return "Unknown movie.";
        }

        String password = System.getenv("PA3_DB_PASSWORD");

        String sql = "CALL queue_add(?, ?, ?)";

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            try (Connection connection = DriverManager.getConnection(DB_URL, DB_USERNAME, password)) {

                connection.setTransactionIsolation(Connection.TRANSACTION_READ_COMMITTED);
                connection.setAutoCommit(false);

                try (PreparedStatement orderStatement = connection.prepareStatement(sql)) {

                	orderStatement.setInt(1, accountNo);
                	orderStatement.setString(2, customerId);
                	orderStatement.setInt(3, movie.getId());

                	orderStatement.executeUpdate();

                    connection.commit();

                    return movie.getTitle() + " added to queue.";

                } catch (SQLException e) {
                    connection.rollback();
                    return e.getMessage();
                }
            }

        } catch (ClassNotFoundException | SQLException e) {
            throw new RuntimeException("OrderDao: Unable to add movie to queue.", e);
        }
    }

    public String remove(int movieId, int accountNo, String customerId) {

        String password = System.getenv("PA3_DB_PASSWORD");

        String sql = "CALL queue_remove(?, ?, ?)";

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            try (Connection connection = DriverManager.getConnection(DB_URL, DB_USERNAME, password)) {

                connection.setTransactionIsolation(Connection.TRANSACTION_READ_COMMITTED);
                connection.setAutoCommit(false);

                try (PreparedStatement orderStatement = connection.prepareStatement(sql)) {

                    int position = getQueuePosition(connection, accountNo, customerId, movieId);

                    orderStatement.setInt(1, accountNo);
                    orderStatement.setString(2, customerId);
                    orderStatement.setInt(3, position);

                    orderStatement.executeUpdate();

                    connection.commit();

                    return "Movie removed from queue.";

                } catch (SQLException e) {
                    connection.rollback();
                    return e.getMessage();
                }
            }

        } catch (ClassNotFoundException | SQLException e) {
            throw new RuntimeException("OrderDao: Unable to remove movie from queue.", e);
        }
    }

    public String move(int movieId, int direction, int accountNo, String customerId) {

        String password = System.getenv("PA3_DB_PASSWORD");

        String sql = "CALL queue_move(?, ?, ?, ?)";

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            try (Connection connection = DriverManager.getConnection(DB_URL, DB_USERNAME, password)) {

                connection.setTransactionIsolation(Connection.TRANSACTION_READ_COMMITTED);
                connection.setAutoCommit(false);

                try (PreparedStatement orderStatement = connection.prepareStatement(sql)) {

                    int position = getQueuePosition(connection, accountNo, customerId, movieId);

                    orderStatement.setInt(1, accountNo);
                    orderStatement.setString(2, customerId);
                    orderStatement.setInt(3, position);
                    orderStatement.setInt(4, position + direction);

                    orderStatement.executeUpdate();

                    connection.commit();

                    return "Queue updated.";

                } catch (SQLException e) {
                    connection.rollback();
                    return e.getMessage();
                }
            }

        } catch (ClassNotFoundException | SQLException e) {
            throw new RuntimeException("OrderDao: Unable to move movie in queue.", e);
        }
    }

    private int getQueuePosition(Connection connection, int accountNo, String customerId, int movieId) throws SQLException {

        String check = "CALL assert_account(?, ?)";

        try (PreparedStatement orderStatement = connection.prepareStatement(check)) {

        	orderStatement.setInt(1, accountNo);
        	orderStatement.setString(2, customerId);
        	orderStatement.executeUpdate();
        }

        String sql = "SELECT QueuePosition FROM QUEUES WHERE AccountNumber = ? AND MovieID = ?";

        try (PreparedStatement orderStatement = connection.prepareStatement(sql)) {

        	orderStatement.setInt(1, accountNo);
        	orderStatement.setInt(2, movieId);

            try (ResultSet resultSet = orderStatement.executeQuery()) {

                if (resultSet.next()) {
                    return resultSet.getInt("QueuePosition");
                }
            }
        }

        throw new SQLException("Movie is not in the queue.");
    }

    private int getNextOrderId(Connection connection) throws SQLException {

        String sql = "SELECT COALESCE(MAX(OrderID), 0) + 1 AS NextOrderID FROM ORDERR";

        try (PreparedStatement orderStatement = connection.prepareStatement(sql);
             ResultSet resultSet = orderStatement.executeQuery()) {

            if (resultSet.next()) {
                return resultSet.getInt("NextOrderID");
            }
        }

        throw new SQLException("Unable to obtain next order ID.");
    }

    private String getRepresentative(Connection connection) throws SQLException {

        String sql = "SELECT SocialSecurityNumber FROM EMPLOYEE WHERE EmployeeType = 'CustomerRepresentative' ORDER BY SocialSecurityNumber";

        try (PreparedStatement orderStatement = connection.prepareStatement(sql);
             ResultSet resultSet = orderStatement.executeQuery()) {

            if (resultSet.next()) {
                return resultSet.getString("SocialSecurityNumber");
            }
        }

        throw new SQLException("No customer representative available.");
    }

    public String rent(Movie movie, int accountNo, String customerId) {

        if (movie == null) {
            return "Unknown movie.";
        }

        String password = System.getenv("PA3_DB_PASSWORD");

        String sql = "CALL rent_movie(?, ?, ?, ?, ?, ?)";

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            try (Connection connection = DriverManager.getConnection(DB_URL, DB_USERNAME, password)) {

                connection.setTransactionIsolation(Connection.TRANSACTION_READ_COMMITTED);
                connection.setAutoCommit(false);

                try (PreparedStatement orderStatement = connection.prepareStatement(sql)) {

                    int orderId = getNextOrderId(connection);
                    String representative = getRepresentative(connection);
                    String dateTime = LocalDateTime.now().format(ORDER_TIME);

                    orderStatement.setInt(1, orderId);
                    orderStatement.setInt(2, accountNo);
                    orderStatement.setString(3, customerId);
                    orderStatement.setInt(4, movie.getId());
                    orderStatement.setString(5, representative);
                    orderStatement.setString(6, dateTime);

                    orderStatement.executeUpdate();

                    connection.commit();

                    return "Rented " + movie.getTitle() + ".";

                } catch (SQLException e) {
                    connection.rollback();
                    return e.getMessage();
                }
            }

        } catch (ClassNotFoundException | SQLException e) {
            throw new RuntimeException("OrderDao: Unable to rent movie.", e);
        }
    }

    public String recordOrder(int orderId, int accountNo, String customerId, int movieId, String representative, String dateTime) {

        String password = System.getenv("PA3_DB_PASSWORD");

        String sql = "CALL rent_movie(?, ?, ?, ?, ?, ?)";

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            try (Connection connection = DriverManager.getConnection(DB_URL, DB_USERNAME, password)) {

                connection.setTransactionIsolation(Connection.TRANSACTION_READ_COMMITTED);
                connection.setAutoCommit(false);

                try (PreparedStatement orderStatement = connection.prepareStatement(sql)) {

                	orderStatement.setInt(1, orderId);
                	orderStatement.setInt(2, accountNo);
                	orderStatement.setString(3, customerId);
                	orderStatement.setInt(4, movieId);
                	orderStatement.setString(5, representative);
                	orderStatement.setString(6, dateTime);

                	orderStatement.executeUpdate();

                    connection.commit();

                    return "Order recorded successfully.";

                } catch (SQLException e) {
                    connection.rollback();
                    return e.getMessage();
                }
            }

        } catch (ClassNotFoundException | SQLException e) {
            throw new RuntimeException("OrderDao: Unable to record order.", e);
        }
    }

    public String giveBack(int orderId, int accountNo, String customerId) {
        String password = System.getenv("PA3_DB_PASSWORD");
        String sql1 = "CALL return_movie(?, ?, ?, ?)";
        String sql2 = "CALL fulfill_next(?, ?, ?, ?, ?)";

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            try (Connection connection = DriverManager.getConnection(DB_URL, DB_USERNAME, password)) {
                connection.setTransactionIsolation(Connection.TRANSACTION_READ_COMMITTED);
                connection.setAutoCommit(false);

                try (PreparedStatement orderA = connection.prepareStatement(sql1);
                     PreparedStatement orderB = connection.prepareStatement(sql2)) {

                    String dateTime = LocalDateTime.now().format(ORDER_TIME);

                    orderA.setInt(1, orderId);
                    orderA.setInt(2, accountNo);
                    orderA.setString(3, customerId);
                    orderA.setString(4, dateTime);
                    orderA.executeUpdate();

                    orderB.setInt(1, getNextOrderId(connection));
                    orderB.setInt(2, accountNo);
                    orderB.setString(3, customerId);
                    orderB.setString(4, getRepresentative(connection));
                    orderB.setString(5, dateTime);

                    String message = "Movie returned successfully.";

                    try (ResultSet rs = orderB.executeQuery()) {
                        if (rs.next() && "rented".equals(rs.getString("FulfillmentStatus"))) {
                            message = "Movie returned successfully. Next available queued movie rented.";
                        }
                    }

                    connection.commit();
                    return message;

                } catch (SQLException e) {
                    connection.rollback();
                    return e.getMessage();
                }
            }
        } catch (ClassNotFoundException | SQLException e) {
            throw new RuntimeException("OrderDao: Unable to return movie.", e);
        }
    }

    public String rateMovie(int accountNo, String customerId, int movieId, int rating) {

        String password = System.getenv("PA3_DB_PASSWORD");

        String sql = "CALL rate_movie(?, ?, ?, ?)";

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            try (Connection connection = DriverManager.getConnection(DB_URL, DB_USERNAME, password)) {

                connection.setTransactionIsolation(Connection.TRANSACTION_READ_COMMITTED);
                connection.setAutoCommit(false);

                try (PreparedStatement orderStatement = connection.prepareStatement(sql)) {

                	orderStatement.setInt(1, accountNo);
                	orderStatement.setString(2, customerId);
                	orderStatement.setInt(3, movieId);
                	orderStatement.setInt(4, rating);

                	orderStatement.executeUpdate();

                    connection.commit();

                    return "Movie rating saved.";

                } catch (SQLException e) {
                    connection.rollback();
                    return e.getMessage();
                }
            }

        } catch (ClassNotFoundException | SQLException e) {
            throw new RuntimeException("OrderDao: Unable to rate movie.", e);
        }
    }
    public double getMonthlySales(String monthStart) {

        String password = System.getenv("PA3_DB_PASSWORD");

        String sql = "WITH report_parameters AS (SELECT CAST(? AS DATE) AS MonthStart) SELECT rp.MonthStart AS ReportMonth, COUNT(a.AccountNumber) AS AssumedActiveSubscriptions, CAST(COALESCE(SUM(CASE a.AccountType WHEN 'Lim' THEN 10.00 WHEN 'Unlim1' THEN 15.00 WHEN 'Unlim2' THEN 20.00 WHEN 'Unlim3' THEN 25.00 ELSE 0.00 END), 0.00) AS DECIMAL(12,2)) AS EstimatedMonthlyIncome FROM report_parameters rp LEFT JOIN ACCOUNT a ON a.AccountCreationDate < DATE_ADD(rp.MonthStart, INTERVAL 1 MONTH) GROUP BY rp.MonthStart";

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            try (Connection connection = DriverManager.getConnection(DB_URL, DB_USERNAME, password);
                 PreparedStatement orderStatement = connection.prepareStatement(sql)) {

            	orderStatement.setString(1, monthStart);

                try (ResultSet resultSet = orderStatement.executeQuery()) {

                    if (resultSet.next()) {
                        return resultSet.getDouble("EstimatedMonthlyIncome");
                    }
                }
            }

        } catch (ClassNotFoundException | SQLException e) {
            throw new RuntimeException("OrderDao: Unable to load monthly sales.", e);
        }

        return 0;
    }
    public List<Order> getRentalReport(String reportType, String movieName, String movieType, String firstName, String lastName) {

        List<Order> orders = new ArrayList<>();

        String password = System.getenv("PA3_DB_PASSWORD");

        String sql;

        if ("name".equals(reportType)) {

            sql = "SELECT o.OrderID, m.MovieID, m.MovieName, m.MovieType, ac.AccountNumber, ac.CustomerID, o.OrderDateTime, o.ReturnDateTime FROM MOVIE m JOIN ORDER_MOVIE om ON om.MovieID = m.MovieID JOIN ORDERR o ON o.OrderID = om.OrderID JOIN PLACES pl ON pl.OrderID = o.OrderID JOIN ACCOUNT ac ON ac.AccountNumber = pl.AccountNumber WHERE m.MovieName = ? ORDER BY o.OrderDateTime, o.OrderID";

        } else if ("type".equals(reportType)) {

            sql = "SELECT o.OrderID, m.MovieID, m.MovieName, m.MovieType, ac.AccountNumber, ac.CustomerID, o.OrderDateTime, o.ReturnDateTime FROM MOVIE m JOIN ORDER_MOVIE om ON om.MovieID = m.MovieID JOIN ORDERR o ON o.OrderID = om.OrderID JOIN PLACES pl ON pl.OrderID = o.OrderID JOIN ACCOUNT ac ON ac.AccountNumber = pl.AccountNumber WHERE m.MovieType = ? ORDER BY o.OrderDateTime, o.OrderID";

        } else if ("customer".equals(reportType)) {

            sql = "SELECT c.CustomerID, p.FirstName, p.LastName, ac.AccountNumber, o.OrderID, m.MovieID, m.MovieName, o.OrderDateTime, o.ReturnDateTime FROM PERSON p JOIN CUSTOMER c ON c.PersonID = p.PersonID JOIN ACCOUNT ac ON ac.CustomerID = c.CustomerID JOIN PLACES pl ON pl.AccountNumber = ac.AccountNumber JOIN ORDERR o ON o.OrderID = pl.OrderID JOIN ORDER_MOVIE om ON om.OrderID = o.OrderID JOIN MOVIE m ON m.MovieID = om.MovieID WHERE p.FirstName = ? AND p.LastName = ? ORDER BY c.CustomerID, o.OrderDateTime, o.OrderID";

        } else {

            return orders;
        }

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            try (Connection connection = DriverManager.getConnection(DB_URL, DB_USERNAME, password);
                 PreparedStatement orderStatement = connection.prepareStatement(sql)) {

                if ("name".equals(reportType)) {

                	orderStatement.setString(1, movieName);

                } else if ("type".equals(reportType)) {

                	orderStatement.setString(1, movieType);

                } else if ("customer".equals(reportType)) {

                	orderStatement.setString(1, firstName);
                	orderStatement.setString(2, lastName);
                }

                try (ResultSet resultSet = orderStatement.executeQuery()) {

                    while (resultSet.next()) {

                        orders.add(new Order(resultSet.getInt("OrderID"), resultSet.getInt("AccountNumber"), resultSet.getInt("MovieID"), resultSet.getString("OrderDateTime"), resultSet.getString("ReturnDateTime")));
                    }
                }
            }

        } catch (ClassNotFoundException | SQLException e) {
            throw new RuntimeException("OrderDao: Unable to load rental report.", e);
        }

        return orders;
    }
}
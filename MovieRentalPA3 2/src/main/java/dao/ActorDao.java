package dao;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.*;
import model.Actor;

public class ActorDao {
	private static final String DB_URL = "jdbc:mysql://localhost:3306/3Movies4Rent?serverTimezone=America/New_York&useSSL=false";
	private static final String DB_USERNAME = "pa3_user";
    
    public List<Actor> getActors() {
        List<Actor> actors = new ArrayList<>();

        String password = System.getenv("PA3_DB_PASSWORD");

        if (password == null || password.isEmpty()) {
            throw new IllegalStateException("PA3_DB_PASSWORD environment variable is not set.");
        }

        String sql = "SELECT a.ActorID, a.ActorName, a.Gender, a.Age, f.MovieID, a.Rating FROM ACTOR a LEFT JOIN FEATURES f ON a.ActorID = f.ActorID ORDER BY a.ActorID, f.MovieID";

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            try (
                Connection connection = DriverManager.getConnection(DB_URL, DB_USERNAME, password);
                PreparedStatement actorStatement = connection.prepareStatement(sql);
                ResultSet resultSet = actorStatement.executeQuery()
            ) {
                while (resultSet.next()) {
                    actors.add(new Actor(resultSet.getInt("ActorID"), resultSet.getString("ActorName"), resultSet.getString("Gender"), resultSet.getInt("Age"), resultSet.getInt("MovieID"), resultSet.getInt("Rating")));
                }
            }

        } catch (ClassNotFoundException | SQLException e) {
            throw new RuntimeException("ActorDao: Unable to load actors from MySQL.", e);
        }

        return actors;
    }
    public boolean starsIn(int movieId, String name) {
        if (name == null || name.trim().isEmpty()) {
            return true;
        }

        String password = System.getenv("PA3_DB_PASSWORD");

        String sql = "SELECT COUNT(*) FROM FEATURES f JOIN ACTOR a ON f.ActorID = a.ActorID WHERE f.MovieID = ? AND LOWER(a.ActorName) LIKE ?";

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            try (
                Connection connection = DriverManager.getConnection(DB_URL, DB_USERNAME, password);
                PreparedStatement actorStatement = connection.prepareStatement(sql)
            ) {
            	actorStatement.setInt(1, movieId);
            	actorStatement.setString(2, "%" + name.trim().toLowerCase(java.util.Locale.ROOT) + "%");

                try (ResultSet resultSet = actorStatement.executeQuery()) {
                    if (resultSet.next()) {
                        return resultSet.getInt(1) > 0;
                    }
                }
            }
        } catch (ClassNotFoundException | SQLException e) {
            throw new RuntimeException("Unable to search movie actors.", e);
        }

        return false;
    }
    public void addActor(int actorId, String name, String gender, int age, int rating) {
        String password = System.getenv("PA3_DB_PASSWORD");

        String sql = "INSERT INTO ACTOR (ActorID, ActorName, Gender, Age, Rating) VALUES (?, ?, ?, ?, ?)";

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            try (
                Connection connection = DriverManager.getConnection(DB_URL, DB_USERNAME, password);
                PreparedStatement actorStatement = connection.prepareStatement(sql)
            ) {
                connection.setTransactionIsolation(Connection.TRANSACTION_READ_COMMITTED);
                connection.setAutoCommit(false);

                try {
                	actorStatement.setInt(1, actorId);
                	actorStatement.setString(2, name);
                	actorStatement.setString(3, gender);
                	actorStatement.setInt(4, age);
                	actorStatement.setInt(5, rating);

                	actorStatement.executeUpdate();
                    connection.commit();
                } catch (SQLException e) {
                    connection.rollback();
                    throw e;
                }
            }
        } catch (ClassNotFoundException | SQLException e) {
            throw new RuntimeException("Unable to add actor.", e);
        }
    }

    public void editActor(int actorId, int age, int rating) {
        String password = System.getenv("PA3_DB_PASSWORD");

        String sql = "UPDATE ACTOR SET Age = ?, Rating = ? WHERE ActorID = ?";

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            try (
                Connection connection = DriverManager.getConnection(DB_URL, DB_USERNAME, password);
                PreparedStatement actorStatement = connection.prepareStatement(sql)
            ) {
                connection.setTransactionIsolation(Connection.TRANSACTION_READ_COMMITTED);
                connection.setAutoCommit(false);

                try {
                	actorStatement.setInt(1, age);
                	actorStatement.setInt(2, rating);
                	actorStatement.setInt(3, actorId);

                	actorStatement.executeUpdate();
                    connection.commit();
                } catch (SQLException e) {
                    connection.rollback();
                    throw e;
                }
            }
        } catch (ClassNotFoundException | SQLException e) {
            throw new RuntimeException("Unable to edit actor.", e);
        }
    }

    public void deleteActor(int actorId) {
        String password = System.getenv("PA3_DB_PASSWORD");

        String sql = "DELETE FROM ACTOR WHERE ActorID = ?";

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            try (
                Connection connection = DriverManager.getConnection(DB_URL, DB_USERNAME, password);
                PreparedStatement actorStatement = connection.prepareStatement(sql)
            ) {
                connection.setTransactionIsolation(Connection.TRANSACTION_READ_COMMITTED);
                connection.setAutoCommit(false);

                try {
                	actorStatement.setInt(1, actorId);

                	actorStatement.executeUpdate();
                    connection.commit();
                } catch (SQLException e) {
                    connection.rollback();
                    throw e;
                }
            }
        } catch (ClassNotFoundException | SQLException e) {
            throw new RuntimeException("Unable to delete actor.", e);
        }
    }

    public void addActorToMovie(int movieId, int actorId) {
        String password = System.getenv("PA3_DB_PASSWORD");

        String sql = "INSERT INTO FEATURES (MovieID, ActorID) VALUES (?, ?)";

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            try (
                Connection connection = DriverManager.getConnection(DB_URL, DB_USERNAME, password);
                PreparedStatement actorStatement = connection.prepareStatement(sql)
            ) {
                connection.setTransactionIsolation(Connection.TRANSACTION_READ_COMMITTED);
                connection.setAutoCommit(false);

                try {
                	actorStatement.setInt(1, movieId);
                	actorStatement.setInt(2, actorId);

                	actorStatement.executeUpdate();
                    connection.commit();
                } catch (SQLException e) {
                    connection.rollback();
                    throw e;
                }
            }
        } catch (ClassNotFoundException | SQLException e) {
            throw new RuntimeException("Unable to add actor to movie.", e);
        }
    }

    public void removeActorFromMovie(int movieId, int actorId) {
        String password = System.getenv("PA3_DB_PASSWORD");

        String sql = "DELETE FROM FEATURES WHERE MovieID = ? AND ActorID = ?";

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            try (
                Connection connection = DriverManager.getConnection(DB_URL, DB_USERNAME, password);
                PreparedStatement actorStatement = connection.prepareStatement(sql)
            ) {
                connection.setTransactionIsolation(Connection.TRANSACTION_READ_COMMITTED);
                connection.setAutoCommit(false);

                try {
                	actorStatement.setInt(1, movieId);
                	actorStatement.setInt(2, actorId);

                	actorStatement.executeUpdate();
                    connection.commit();
                } catch (SQLException e) {
                    connection.rollback();
                    throw e;
                }
            }
        } catch (ClassNotFoundException | SQLException e) {
            throw new RuntimeException("Unable to remove actor from movie.", e);
        }
    }
}

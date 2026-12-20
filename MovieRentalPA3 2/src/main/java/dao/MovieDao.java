//package dao;
//import java.util.*;
//import model.Movie;
//
///** Official Fall 2026 demonstration movie rows; students can replace these with JDBC. */
//public class MovieDao {
//    private static final List<Movie> MOVIES = Collections.unmodifiableList(Arrays.asList(
//            new Movie(1, "The Godfather", "Drama", 10000, 3, 5),
//            new Movie(2, "Shawshank Redemption", "Drama", 1000, 2, 4),
//            new Movie(3, "Borat", "Comedy", 500, 1, 3)
//        ));
//    public List<Movie> getMovies() {
//        return MOVIES;
//    }
//    public Movie getMovie(int id) {
//        for (Movie m:MOVIES)if (m.getId()==id)return m;
//        return null;
//    }
//    public List<Movie> searchMovies(String query, String genre) {
//        return searchMovies(query, genre, null);
//    }
//    public List<Movie> searchMovies(String query, String genre, String actor) {
//        String q = query==null?"":query.trim().toLowerCase(Locale.ROOT);
//        String g = genre==null?"":genre.trim();
//        ActorDao actors = new ActorDao();
//        List<Movie> rows = new ArrayList<>();
//        for (Movie m:MOVIES)if ((q.isEmpty()||m.getTitle().toLowerCase(Locale.ROOT).contains(q)
//                ||m.getGenre().toLowerCase(Locale.ROOT).contains(q))&&(g.isEmpty()
//                ||m.getGenre().equalsIgnoreCase(g))&&actors.starsIn(m.getId(), actor))rows.add(m);
//        return rows;
//    }
//    public List<Movie> getRecommendations() {
//        return MOVIES;
//    }
//}


package dao;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import java.util.Locale;

import model.Movie;

public class MovieDao {

	private static final String DB_URL = "jdbc:mysql://localhost:3306/3Movies4Rent?serverTimezone=America/New_York&useSSL=false";

    private static final String DB_USERNAME = "pa3_user";

    public List<Movie> getMovies() {
        List<Movie> movies = new ArrayList<>();

        String password = System.getenv("PA3_DB_PASSWORD");

        if (password == null || password.isEmpty()) {
            throw new IllegalStateException("PA3_DB_PASSWORD environment variable is not set.");
        }

        String sql = "SELECT MovieID, MovieName, MovieType, DistributionFee, NumberOfCopies, Rating FROM MOVIE ORDER BY MovieID";

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            try (
                Connection connection = DriverManager.getConnection(DB_URL, DB_USERNAME, password);
                PreparedStatement movieStatement = connection.prepareStatement(sql);
                ResultSet resultSet = movieStatement.executeQuery()
            ) {
                while (resultSet.next()) {
                    movies.add(new Movie(resultSet.getInt("MovieID"), resultSet.getString("MovieName"), resultSet.getString("MovieType"), resultSet.getDouble("DistributionFee"), resultSet.getInt("NumberOfCopies"), resultSet.getInt("Rating")));
                }

                System.out.println("MovieDao: Connected to MySQL successfully!");
            }

        } catch (ClassNotFoundException | SQLException e) {
            throw new RuntimeException("MovieDao: Unable to load movies from MySQL.", e);
        }

        return movies;
    }

    public Movie getMovie(int id) {
        for (Movie movie : getMovies()) {
            if (movie.getId() == id) {
                return movie;
            }
        }
        return null;
    }

    public List<Movie> searchMovies(String query, String genre) {
        return searchMovies(query, genre, null);
    }

    public List<Movie> searchMovies(String query, String genre, String actor) {
        List<Movie> movies = new ArrayList<>();
        List<String> parameters = new ArrayList<>();

        String q = query == null ? "" : query.trim();
        String g = genre == null ? "" : genre.trim();
        String a = actor == null ? "" : actor.trim();

        String password = System.getenv("PA3_DB_PASSWORD");

        String sql = "SELECT MovieID, MovieName, MovieType, DistributionFee, NumberOfCopies, Rating FROM V_MOVIE_AVAILABILITY WHERE 1 = 1";

        if (!g.isEmpty()) {
            sql += " AND MovieType = ?";
            parameters.add(g);
        }

        if (!q.isEmpty()) {
            for (String keyword : q.split(",")) {
                if (!keyword.trim().isEmpty()) {
                    sql += " AND LOCATE(?, MovieName) > 0";
                    parameters.add(keyword.trim());
                }
            }
        }

        if (!a.isEmpty()) {
            for (String actorName : a.split(",")) {
                if (!actorName.trim().isEmpty()) {
                    sql += " AND EXISTS (SELECT 1 FROM FEATURES f JOIN ACTOR a ON f.ActorID = a.ActorID WHERE f.MovieID = V_MOVIE_AVAILABILITY.MovieID AND a.ActorName = ?)";
                    parameters.add(actorName.trim());
                }
            }
        }

        if (!parameters.isEmpty()) {
            sql += " AND AvailableCopies > 0";
        }

        sql += " ORDER BY MovieName, MovieID";

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            try (
                Connection connection = DriverManager.getConnection(DB_URL, DB_USERNAME, password);
                PreparedStatement movieStatement = connection.prepareStatement(sql)
            ) {
                for (int i = 0; i < parameters.size(); i++) {
                	movieStatement.setString(i + 1, parameters.get(i));
                }

                try (ResultSet resultSet = movieStatement.executeQuery()) {
                    while (resultSet.next()) {
                        movies.add(new Movie(resultSet.getInt("MovieID"), resultSet.getString("MovieName"), resultSet.getString("MovieType"), resultSet.getDouble("DistributionFee"), resultSet.getInt("NumberOfCopies"), resultSet.getInt("Rating")));
                    }
                }
            }
        } catch (ClassNotFoundException | SQLException e) {
            throw new RuntimeException("Unable to search movies.", e);
        }

        return movies;
    }
    public List<Movie> searchMoviesByActors(int actorId1, int actorId2) {
        List<Movie> movies = new ArrayList<>();

        String password = System.getenv("PA3_DB_PASSWORD");

        String sql = "SELECT v.MovieID, v.MovieName, v.MovieType, v.DistributionFee, v.NumberOfCopies, v.Rating FROM V_MOVIE_AVAILABILITY v WHERE v.AvailableCopies > 0 AND EXISTS (SELECT 1 FROM FEATURES f1 WHERE f1.MovieID = v.MovieID AND f1.ActorID = ?) AND EXISTS (SELECT 1 FROM FEATURES f2 WHERE f2.MovieID = v.MovieID AND f2.ActorID = ?) ORDER BY v.MovieName, v.MovieID";

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            try (
                Connection connection = DriverManager.getConnection(DB_URL, DB_USERNAME, password);
                PreparedStatement movieStatement = connection.prepareStatement(sql)
            ) {
            	movieStatement.setInt(1, actorId1);
            	movieStatement.setInt(2, actorId2);

                try (ResultSet resultSet = movieStatement.executeQuery()) {
                    while (resultSet.next()) {
                        movies.add(new Movie(resultSet.getInt("MovieID"), resultSet.getString("MovieName"), resultSet.getString("MovieType"), resultSet.getDouble("DistributionFee"), resultSet.getInt("NumberOfCopies"), resultSet.getInt("Rating")));
                    }
                }
            }
        } catch (ClassNotFoundException | SQLException e) {
            throw new RuntimeException("Unable to search movies by actors.", e);
        }

        return movies;
    }
    public void addMovie(int id, String title, String genre, double fee, int copies, int rating) {
        String password = System.getenv("PA3_DB_PASSWORD");

        String sql = "INSERT INTO MOVIE (MovieID, MovieName, MovieType, DistributionFee, NumberOfCopies, Rating) VALUES (?, ?, ?, ?, ?, ?)";

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            try (
                Connection connection = DriverManager.getConnection(DB_URL, DB_USERNAME, password);
                PreparedStatement movieStatement = connection.prepareStatement(sql)
            ) {
                connection.setTransactionIsolation(Connection.TRANSACTION_READ_COMMITTED);
                connection.setAutoCommit(false);

                try {
                	movieStatement.setInt(1, id);
                	movieStatement.setString(2, title);
                	movieStatement.setString(3, genre);
                	movieStatement.setDouble(4, fee);
                	movieStatement.setInt(5, copies);
                	movieStatement.setInt(6, rating);

                	movieStatement.executeUpdate();
                    connection.commit();
                } catch (SQLException e) {
                    connection.rollback();
                    throw e;
                }
            }
        } catch (ClassNotFoundException | SQLException e) {
            throw new RuntimeException("Unable to add movie.", e);
        }
    }
    public void editMovie(int id, String title, String genre, double fee, int copies, int rating) {
        String password = System.getenv("PA3_DB_PASSWORD");

        String sql = "CALL edit_movie(?, ?, ?, ?, ?, ?)";

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            try (
                Connection connection = DriverManager.getConnection(DB_URL, DB_USERNAME, password);
                PreparedStatement movieStatement = connection.prepareStatement(sql)
            ) {
                connection.setTransactionIsolation(Connection.TRANSACTION_READ_COMMITTED);
                connection.setAutoCommit(false);

                try {
                	movieStatement.setInt(1, id);
                	movieStatement.setString(2, title);
                	movieStatement.setString(3, genre);
                	movieStatement.setDouble(4, fee);
                	movieStatement.setInt(5, copies);
                	movieStatement.setInt(6, rating);

                	movieStatement.executeUpdate();
                    connection.commit();
                } catch (SQLException e) {
                    connection.rollback();
                    throw e;
                }
            }
        } catch (ClassNotFoundException | SQLException e) {
            throw new RuntimeException("Unable to edit movie.", e);
        }
    }
    public void deleteMovie(int id) {
        String password = System.getenv("PA3_DB_PASSWORD");

        String sql = "DELETE FROM MOVIE WHERE MovieID = ?";

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            try (
                Connection connection = DriverManager.getConnection(DB_URL, DB_USERNAME, password);
                PreparedStatement movieStatement = connection.prepareStatement(sql)
            ) {
                connection.setTransactionIsolation(Connection.TRANSACTION_READ_COMMITTED);
                connection.setAutoCommit(false);

                try {
                	movieStatement.setInt(1, id);

                	movieStatement.executeUpdate();
                    connection.commit();
                } catch (SQLException e) {
                    connection.rollback();
                    throw e;
                }
            }
        } catch (ClassNotFoundException | SQLException e) {
            throw new RuntimeException("Unable to delete movie.", e);
        }
    }
    public List<Movie> getRecommendations(String customerId) {
        List<Movie> movies = new ArrayList<>();

        String password = System.getenv("PA3_DB_PASSWORD");

        String sql = "WITH target_customer AS (SELECT CustomerID FROM CUSTOMER WHERE CustomerID = ?), rental_history AS (SELECT DISTINCT ac.CustomerID, om.MovieID FROM ACCOUNT ac JOIN PLACES pl ON pl.AccountNumber = ac.AccountNumber JOIN ORDERR o ON o.OrderID = pl.OrderID JOIN ORDER_MOVIE om ON om.OrderID = o.OrderID), overlap_scores AS (SELECT other.CustomerID, COUNT(*) AS SharedTitles FROM target_customer target JOIN rental_history own ON own.CustomerID = target.CustomerID JOIN rental_history other ON other.MovieID = own.MovieID AND other.CustomerID <> target.CustomerID GROUP BY other.CustomerID), nearest_neighbors AS (SELECT CustomerID, SharedTitles FROM overlap_scores WHERE SharedTitles = (SELECT MAX(SharedTitles) FROM overlap_scores)) SELECT m.MovieID, m.MovieName, m.MovieType, m.DistributionFee, m.NumberOfCopies, m.Rating, COUNT(DISTINCT neighbor.CustomerID) AS RecommendingNeighbors, MAX(neighbor.SharedTitles) AS NearestNeighborSharedTitles FROM nearest_neighbors neighbor JOIN rental_history candidate ON candidate.CustomerID = neighbor.CustomerID JOIN MOVIE m ON m.MovieID = candidate.MovieID WHERE NOT EXISTS (SELECT 1 FROM rental_history prior_rental JOIN target_customer target ON target.CustomerID = prior_rental.CustomerID WHERE prior_rental.MovieID = m.MovieID) GROUP BY m.MovieID, m.MovieName, m.MovieType, m.DistributionFee, m.NumberOfCopies, m.Rating ORDER BY RecommendingNeighbors DESC, m.MovieID";

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            try (
                Connection connection = DriverManager.getConnection(DB_URL, DB_USERNAME, password);
                PreparedStatement movieStatement = connection.prepareStatement(sql)
            ) {
            	movieStatement.setString(1, customerId);

                try (ResultSet resultSet = movieStatement.executeQuery()) {
                    while (resultSet.next()) {
                        movies.add(new Movie(resultSet.getInt("MovieID"), resultSet.getString("MovieName"), resultSet.getString("MovieType"), resultSet.getDouble("DistributionFee"), resultSet.getInt("NumberOfCopies"), resultSet.getInt("Rating")));
                    }
                }
            }
        } catch (ClassNotFoundException | SQLException e) {
            throw new RuntimeException("Unable to load recommendations.", e);
        }

        return movies;
    }
    public List<Movie> getComprehensiveMovies() {
        List<Movie> movies = new ArrayList<>();

        String password = System.getenv("PA3_DB_PASSWORD");

        String sql = "SELECT v.MovieID, v.MovieName, v.MovieType, v.DistributionFee, v.NumberOfCopies, v.Rating, v.CopiesOut, v.AvailableCopies, GROUP_CONCAT(a.ActorName ORDER BY a.ActorName, a.ActorID SEPARATOR ', ') AS Actors FROM V_MOVIE_AVAILABILITY v LEFT JOIN FEATURES f ON f.MovieID = v.MovieID LEFT JOIN ACTOR a ON a.ActorID = f.ActorID GROUP BY v.MovieID, v.MovieName, v.MovieType, v.DistributionFee, v.NumberOfCopies, v.Rating, v.CopiesOut, v.AvailableCopies ORDER BY v.MovieID";

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            try (
                Connection connection = DriverManager.getConnection(DB_URL, DB_USERNAME, password);
                PreparedStatement movieStatement = connection.prepareStatement(sql);
                ResultSet resultSet = movieStatement.executeQuery()
            ) {
                while (resultSet.next()) {
                    Movie movie = new Movie(resultSet.getInt("MovieID"), resultSet.getString("MovieName"), resultSet.getString("MovieType"), resultSet.getDouble("DistributionFee"), resultSet.getInt("NumberOfCopies"), resultSet.getInt("Rating"));

                    movie.setCopiesOut(resultSet.getInt("CopiesOut"));
                    movie.setAvailableCopies(resultSet.getInt("AvailableCopies"));
                    movie.setActors(resultSet.getString("Actors"));

                    movies.add(movie);
                }
            }
        } catch (ClassNotFoundException | SQLException e) {
            throw new RuntimeException("Unable to load comprehensive movie listing.", e);
        }

        return movies;
    }
    public List<Movie> getBestSellingMovies() {
        List<Movie> movies = new ArrayList<>();

        String password = System.getenv("PA3_DB_PASSWORD");

        String sql = "WITH movie_counts AS (SELECT m.MovieID, m.MovieName, m.MovieType, m.DistributionFee, m.NumberOfCopies, m.Rating, COUNT(o.OrderID) AS RentalCount FROM MOVIE m LEFT JOIN ORDER_MOVIE om ON om.MovieID = m.MovieID LEFT JOIN ORDERR o ON o.OrderID = om.OrderID GROUP BY m.MovieID, m.MovieName, m.MovieType, m.DistributionFee, m.NumberOfCopies, m.Rating) SELECT *, DENSE_RANK() OVER (ORDER BY RentalCount DESC) AS PopularityRank FROM movie_counts ORDER BY RentalCount DESC, MovieID";

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            try (
                Connection connection = DriverManager.getConnection(DB_URL, DB_USERNAME, password);
                PreparedStatement movieStatement = connection.prepareStatement(sql);
                ResultSet resultSet = movieStatement.executeQuery()
            ) {
            	while (resultSet.next()) {
            	    Movie movie = new Movie(resultSet.getInt("MovieID"), resultSet.getString("MovieName"), resultSet.getString("MovieType"), resultSet.getDouble("DistributionFee"), resultSet.getInt("NumberOfCopies"), resultSet.getInt("Rating"));

            	    movie.setRentalCount(resultSet.getInt("RentalCount"));
            	    movie.setPopularityRank(resultSet.getInt("PopularityRank"));

            	    movies.add(movie);
            	}while (resultSet.next()) {
            	    Movie movie = new Movie(resultSet.getInt("MovieID"), resultSet.getString("MovieName"), resultSet.getString("MovieType"), resultSet.getDouble("DistributionFee"), resultSet.getInt("NumberOfCopies"), resultSet.getInt("Rating"));

            	    movie.setRentalCount(resultSet.getInt("RentalCount"));
            	    movie.setPopularityRank(resultSet.getInt("PopularityRank"));

            	    movies.add(movie);
            	}
            }
        } catch (ClassNotFoundException | SQLException e) {
            throw new RuntimeException("Unable to load bestselling movies.", e);
        }

        return movies;
    }
}


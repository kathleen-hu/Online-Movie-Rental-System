package model;
public class Order {
    private final int orderId, accountNo, movieId;
    private final String dateTime, returnDate;
    public Order(int id, int account, int movie, String date, String returned) {
        orderId = id;
        accountNo = account;
        movieId = movie;
        dateTime = date;
        returnDate = returned;
    }
    public int getOrderId() {
        return orderId;
    }
    public int getAccountNo() {
        return accountNo;
    }
    public int getMovieId() {
        return movieId;
    }
    public String getDateTime() {
        return dateTime;
    }
    public String getReturnDate() {
        return returnDate;
    }
    public boolean isActive() {
        return returnDate==null;
    }
}

package model;
public class Account {
    private final int accountNo;
    private final String customerId, accountType, dateOpened;
    private final Integer movieId;
    public Account(int number, String customer, String type, String opened, Integer movie)  {
        accountNo = number;
        customerId = customer;
        accountType = type;
        dateOpened = opened;
        movieId = movie;
    }
    public int getAccountNo() {
        return accountNo;
    }
    public String getCustomerId() {
        return customerId;
    }
    public String getAccountType() {
        return accountType;
    }
    public String getDateOpened() {
        return dateOpened;
    }
    public Integer getMovieId() {
        return movieId;
    }
}

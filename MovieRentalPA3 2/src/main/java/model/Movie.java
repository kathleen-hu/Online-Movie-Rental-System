package model;
public class Movie {
	private final int id, copiesAvailable, rating;
	private final double distributionFee;
    private final String title, genre;
    private int copiesOut, availableCopies, rentalCount, popularityRank;
    private String actors;
    public Movie(int id, String title, String genre, double fee, int copies, int rating) {
        this.id = id;
        this.title = title;
        this.genre = genre;
        distributionFee = fee;
        copiesAvailable = copies;
        this.rating = rating;
    }
    public int getId() {
        return id;
    }
    public String getTitle() {
        return title;
    }
    public String getGenre() {
        return genre;
    }
    public double getDistributionFee() {
        return distributionFee;
    }
    public int getCopiesAvailable() {
        return copiesAvailable;
    }
    public int getRating() {
        return rating;
    }
    public int getCopiesOut() {
        return copiesOut;
    }

    public void setCopiesOut(int copiesOut) {
        this.copiesOut = copiesOut;
    }

    public int getAvailableCopies() {
        return availableCopies;
    }

    public void setAvailableCopies(int availableCopies) {
        this.availableCopies = availableCopies;
    }

    public String getActors() {
        return actors;
    }

    public void setActors(String actors) {
        this.actors = actors;
    }

    public int getRentalCount() {
        return rentalCount;
    }

    public void setRentalCount(int rentalCount) {
        this.rentalCount = rentalCount;
    }

    public int getPopularityRank() {
        return popularityRank;
    }

    public void setPopularityRank(int popularityRank) {
        this.popularityRank = popularityRank;
    }
}

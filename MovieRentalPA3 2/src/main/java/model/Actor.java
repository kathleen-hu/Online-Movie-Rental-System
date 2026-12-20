package model;
public class Actor {
    private final int actorId, age, movieId, rating;
    private final String name, gender;
    public Actor(int id, String name, String gender, int age, int movieId, int rating) {
        this.actorId = id;
        this.name = name;
        this.gender = gender;
        this.age = age;
        this.movieId = movieId;
        this.rating = rating;
    }
    public int getActorId() {
        return actorId;
    }
    public String getName() {
        return name;
    }
    public String getGender() {
        return gender;
    }
    public int getAge() {
        return age;
    }
    public int getMovieId() {
        return movieId;
    }
    public int getRating() {
        return rating;
    }
}

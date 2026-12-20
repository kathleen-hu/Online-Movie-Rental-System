package model;

public class Employee {

    private final String ssn, firstName, lastName, city, state, startDate;
    private final int hourlyRate;
    private final boolean manager;

    private int personId, ordersHandled;
    private String address, zipCode, telephone;

    public Employee(String ssn, String first, String last, String city, String state, String start, int rate, boolean manager) {
        this.ssn = ssn;
        firstName = first;
        lastName = last;
        this.city = city;
        this.state = state;
        startDate = start;
        hourlyRate = rate;
        this.manager = manager;
    }

    public String getSsn() {
        return ssn;
    }

    public String getName() {
        return firstName + " " + lastName;
    }

    public String getCity() {
        return city;
    }

    public String getState() {
        return state;
    }

    public String getStartDate() {
        return startDate;
    }

    public int getHourlyRate() {
        return hourlyRate;
    }

    public boolean isManager() {
        return manager;
    }

    public int getPersonId() {
        return personId;
    }

    public void setPersonId(int personId) {
        this.personId = personId;
    }

    public String getAddress() {
        return address;
    }

    public void setAddress(String address) {
        this.address = address;
    }

    public String getZipCode() {
        return zipCode;
    }

    public void setZipCode(String zipCode) {
        this.zipCode = zipCode;
    }

    public String getTelephone() {
        return telephone;
    }

    public void setTelephone(String telephone) {
        this.telephone = telephone;
    }

    public int getOrdersHandled() {
        return ordersHandled;
    }

    public void setOrdersHandled(int ordersHandled) {
        this.ordersHandled = ordersHandled;
    }
}
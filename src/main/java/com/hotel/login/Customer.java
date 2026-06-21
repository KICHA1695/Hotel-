package com.hotel.login;


public class Customer {
    private int id;
    private String customerIdCustom;
    private String firstName;
    private String lastName;
    private String email;
    private String phone;
    private String gender;
    private String country;
    private String city;
    private String idProof;
    private double balance;

    // Constructors
    public Customer() {}

    // Getters and Setters for all 11 fields...
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public String getCustomerIdCustom() { return customerIdCustom; }
    public void setCustomerIdCustom(String cid) { this.customerIdCustom = cid; }

    public String getFirstName() { return firstName; }
    public void setFirstName(String fname) { this.firstName = fname; }

    public String getLastName() { return lastName; }
    public void setLastName(String lname) { this.lastName = lname; }

    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }

    public String getPhone() { return phone; }
    public void setPhone(String phone) { this.phone = phone; }

    public String getGender() { return gender; }
    public void setGender(String gender) { this.gender = gender; }

    public String getCountry() { return country; }
    public void setCountry(String country) { this.country = country; }

    public String getCity() { return city; }
    public void setCity(String city) { this.city = city; }

    public String getIdProof() { return idProof; }
    public void setIdProof(String idProof) { this.idProof = idProof; }

    public double getBalance() { return balance; }
    public void setBalance(double balance) { this.balance = balance; }
}
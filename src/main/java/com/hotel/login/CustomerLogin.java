package com.hotel.login;


public class CustomerLogin {

    private int id;
    private String email;
    private String password;

    public CustomerLogin() {}

    public CustomerLogin(String email, String password) {
        this.email = email;
        this.password = password;
    }

    // getters & setters
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }

    public String getPassword() { return password; }
    public void setPassword(String password) { this.password = password; }
}

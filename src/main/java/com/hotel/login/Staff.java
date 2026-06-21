package com.hotel.login;

public class Staff {
    private int id;
    private String staffId;
    private String fullName;
    private int age;
    private String position;
    private String shift;
    private int experience;
    private double salary;
    private String phone;
    private String email;
    private String joinDate;

    // Default Constructor
    public Staff() {}

    // Getters and Setters for all 11 fields...
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public String getStaffId() { return staffId; }
    public void setStaffId(String staffId) { this.staffId = staffId; }
    public String getFullName() { return fullName; }
    public void setFullName(String fullName) { this.fullName = fullName; }
    public int getAge() { return age; }
    public void setAge(int age) { this.age = age; }
    public String getPosition() { return position; }
    public void setPosition(String position) { this.position = position; }
    public String getShift() { return shift; }
    public void setShift(String shift) { this.shift = shift; }
    public int getExperience() { return experience; }
    public void setExperience(int experience) { this.experience = experience; }
    public double getSalary() { return salary; }
    public void setSalary(double salary) { this.salary = salary; }
    public String getPhone() { return phone; }
    public void setPhone(String phone) { this.phone = phone; }
    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }
    public String getJoinDate() { return joinDate; }
    public void setJoinDate(String joinDate) { this.joinDate = joinDate; }
}
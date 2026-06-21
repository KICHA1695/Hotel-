package com.hotel.login;

public class Form {
    private String fullName, email, phone, bookingDate, arrivalTime, roomType, address, members;
    private int quantity;

    // Default Constructor
    public Form() {}

    // Getters and Setters for all 10 details
    public String getFullName() { return fullName; }
    public void setFullName(String fullName) { this.fullName = fullName; }
    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }
    public String getPhone() { return phone; }
    public void setPhone(String phone) { this.phone = phone; }
    public String getBookingDate() { return bookingDate; }
    public void setBookingDate(String bookingDate) { this.bookingDate = bookingDate; }
    public String getArrivalTime() { return arrivalTime; }
    public void setArrivalTime(String arrivalTime) { this.arrivalTime = arrivalTime; }
    public String getRoomType() { return roomType; }
    public void setRoomType(String roomType) { this.roomType = roomType; }
    public String getAddress() { return address; }
    public void setAddress(String address) { this.address = address; }
    public String getMembers() { return members; }
    public void setMembers(String members) { this.members = members; }
    public int getQuantity() { return quantity; }
    public void setQuantity(int quantity) { this.quantity = quantity; }
}

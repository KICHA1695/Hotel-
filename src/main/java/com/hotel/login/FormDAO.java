package com.hotel.login;


import java.sql.Connection;
import java.sql.PreparedStatement;

public class FormDAO {
    public boolean saveBooking(Form booking) {
        boolean status = false;
        String sql = "INSERT INTO bookings (full_name, email, phone, booking_date, arrival_time, room_type, num_rooms, address, members) VALUES (?,?,?,?,?,?,?,?,?)";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            
            ps.setString(1, booking.getFullName());
            ps.setString(2, booking.getEmail());
            ps.setString(3, booking.getPhone());
            ps.setString(4, booking.getBookingDate());
            ps.setString(5, booking.getArrivalTime());
            ps.setString(6, booking.getRoomType());
            ps.setInt(7, booking.getQuantity());
            ps.setString(8, booking.getAddress());
            ps.setString(9, booking.getMembers());

            int rows = ps.executeUpdate();
            if(rows > 0) status = true;
            
        } catch (Exception e) {
            e.printStackTrace();
        }
        return status;
    }
}

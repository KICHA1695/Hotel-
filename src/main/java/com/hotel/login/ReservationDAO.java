package com.hotel.login;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class ReservationDAO {
    public List<Reservation> getCheckInList() throws SQLException {
        List<Reservation> list = new ArrayList<>();
        String sql = "SELECT * FROM reservation WHERE booking_status = 'Check In' ORDER BY id DESC";

        try (Connection conn = ReservationDB.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                Reservation res = new Reservation();
                res.setId(rs.getInt("id"));
                res.setBookingNumber(rs.getString("booking_number"));
                res.setRoomType(rs.getString("room_type"));
                res.setRoomNo(rs.getString("room_no"));
                res.setCustomerName(rs.getString("customer_name"));
                res.setPhone(rs.getString("phone"));
                res.setCheckIn(rs.getTimestamp("check_in"));
                res.setCheckOut(rs.getTimestamp("check_out"));
                res.setDueAmount(rs.getBigDecimal("due_amount"));
                res.setBookingStatus(rs.getString("booking_status"));
                res.setPaymentStatus(rs.getString("payment_status"));
                list.add(res);
            }
        }
        return list;
    }
}
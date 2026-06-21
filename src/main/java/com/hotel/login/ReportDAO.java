package com.hotel.login;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class ReportDAO {

    public List<Report> getReport(
            String fromDate,
            String toDate,
            String bookingStatus,
            String paymentStatus
    ) {

        List<Report> list = new ArrayList<>();

        StringBuilder sql = new StringBuilder(
            "SELECT * FROM report WHERE 1=1"
        );

        if (fromDate != null && !fromDate.isEmpty())
            sql.append(" AND booking_date >= ?");
        if (toDate != null && !toDate.isEmpty())
            sql.append(" AND booking_date <= ?");
        if (bookingStatus != null && !bookingStatus.isEmpty())
            sql.append(" AND booking_status = ?");
        if (paymentStatus != null && !paymentStatus.isEmpty())
            sql.append(" AND payment_status = ?");

        sql.append(" ORDER BY booking_date DESC");

        try (Connection con = ReportDB.getConnection();
             PreparedStatement ps = con.prepareStatement(sql.toString())) {

            int i = 1;

            if (fromDate != null && !fromDate.isEmpty())
                ps.setDate(i++, Date.valueOf(fromDate));
            if (toDate != null && !toDate.isEmpty())
                ps.setDate(i++, Date.valueOf(toDate));
            if (bookingStatus != null && !bookingStatus.isEmpty())
                ps.setString(i++, bookingStatus);
            if (paymentStatus != null && !paymentStatus.isEmpty())
                ps.setString(i++, paymentStatus);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Report b = new Report();
                b.setId(rs.getInt("id"));
                b.setBookingNumber(rs.getString("booking_number"));
                b.setCustomerName(rs.getString("customer_name"));
                b.setRoomType(rs.getString("room_type"));
                b.setCheckIn(rs.getTimestamp("check_in"));
                b.setCheckOut(rs.getTimestamp("check_out"));
                b.setBookingDate(rs.getDate("booking_date"));
                b.setBookingStatus(rs.getString("booking_status"));
                b.setPaymentStatus(rs.getString("payment_status"));
                b.setPaidAmount(rs.getDouble("paid_amount"));
                b.setDueAmount(rs.getDouble("due_amount"));

                list.add(b);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }
}

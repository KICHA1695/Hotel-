package com.hotel.login;

import java.sql.*;

public class StaffDAO {

    public void addStaff(Staff s) throws Exception {
        String sql = "INSERT INTO staff (staff_id, full_name, age, position, shift, experience, salary, phone, email, join_date) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
        try (Connection con = DBUtil.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, s.getStaffId());
            ps.setString(2, s.getFullName());
            ps.setInt(3, s.getAge());
            ps.setString(4, s.getPosition());
            ps.setString(5, s.getShift());
            ps.setInt(6, s.getExperience());
            ps.setDouble(7, s.getSalary());
            ps.setString(8, s.getPhone());
            ps.setString(9, s.getEmail());
            ps.setString(10, s.getJoinDate());
            ps.executeUpdate();
        }
    }

    public void deleteStaff(int id) throws Exception {
        String sql = "DELETE FROM staff WHERE id = ?";
        try (Connection con = DBUtil.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, id);
            ps.executeUpdate();
        }
    }
}
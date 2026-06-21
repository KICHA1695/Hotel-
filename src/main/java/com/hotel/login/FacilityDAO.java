package com.hotel.login;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class FacilityDAO {

    public void addFacility(RoomFacility f) throws Exception {
        String sql = "INSERT INTO room_facilities (facility_name, quantity, unit_cost, supplier, location, status) VALUES (?, ?, ?, ?, ?, ?)";
        try (Connection con = DBUtil.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, f.getFacilityName());
            ps.setInt(2, f.getQuantity());
            ps.setDouble(3, f.getUnitCost());
            ps.setString(4, f.getSupplier());
            ps.setString(5, f.getLocation());
            ps.setString(6, f.getStatus());
            ps.executeUpdate();
        }
    }

    public void updateFacility(RoomFacility f) throws Exception {
        String sql = "UPDATE room_facilities SET facility_name=?, quantity=?, unit_cost=?, supplier=?, location=?, status=? WHERE id=?";
        try (Connection con = DBUtil.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, f.getFacilityName());
            ps.setInt(2, f.getQuantity());
            ps.setDouble(3, f.getUnitCost());
            ps.setString(4, f.getSupplier());
            ps.setString(5, f.getLocation());
            ps.setString(6, f.getStatus());
            ps.setInt(7, f.getId());
            ps.executeUpdate();
        }
    }

    public void deleteFacility(int id) throws Exception {
        String sql = "DELETE FROM room_facilities WHERE id = ?";
        try (Connection con = DBUtil.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, id);
            ps.executeUpdate();
        }
    }
}
package com.hotel.login;

import com.hotel.login.FinancialYear;
import com.hotel.login.DBUtil;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class FinancialYearDAO {

    // INSERT
    public void save(FinancialYear fy) throws Exception {
        String sql = "INSERT INTO financial_years(title, from_date, to_date, status) VALUES (?,?,?,?)";
        try (Connection con = DBUtil.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, fy.getTitle());
            ps.setDate(2, Date.valueOf(fy.getFromDate()));
            ps.setDate(3, Date.valueOf(fy.getToDate()));
            ps.setString(4, fy.getStatus());
            ps.executeUpdate();
        }
    }

    // FETCH ALL
    public List<FinancialYear> getAll() throws Exception {
        List<FinancialYear> list = new ArrayList<>();
        String sql = "SELECT * FROM financial_years ORDER BY id DESC";

        try (Connection con = DBUtil.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                FinancialYear fy = new FinancialYear();
                fy.setId(rs.getInt("id"));
                fy.setTitle(rs.getString("title"));
                fy.setFromDate(rs.getDate("from_date").toLocalDate());
                fy.setToDate(rs.getDate("to_date").toLocalDate());
                fy.setStatus(rs.getString("status"));
                list.add(fy);
            }
        }
        return list;
    }

    // DELETE
    public void delete(int id) throws Exception {
        String sql = "DELETE FROM financial_years WHERE id=?";
        try (Connection con = DBUtil.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, id);
            ps.executeUpdate();
        }
    }
}


package com.hotel.login;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class CustomerDAO {

    public void addCustomer(Customer customer) throws Exception {
        String sql = "INSERT INTO customers_xain (customer_id_custom, first_name, last_name, email, phone, gender, country, city, id_proof, balance) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
        try (Connection con = DBUtil.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, customer.getCustomerIdCustom());
            ps.setString(2, customer.getFirstName());
            ps.setString(3, customer.getLastName());
            ps.setString(4, customer.getEmail());
            ps.setString(5, customer.getPhone());
            ps.setString(6, customer.getGender());
            ps.setString(7, customer.getCountry());
            ps.setString(8, customer.getCity());
            ps.setString(9, customer.getIdProof());
            ps.setDouble(10, customer.getBalance());
            ps.executeUpdate();
        }
    }

    public List<Customer> getAllCustomers() throws Exception {
        List<Customer> list = new ArrayList<>();
        String sql = "SELECT * FROM customers_xain ORDER BY id DESC";
        try (Connection con = DBUtil.getConnection(); Statement st = con.createStatement(); ResultSet rs = st.executeQuery(sql)) {
            while (rs.next()) {
                Customer c = new Customer();
                c.setId(rs.getInt("id"));
                c.setCustomerIdCustom(rs.getString("customer_id_custom"));
                c.setFirstName(rs.getString("first_name"));
                c.setLastName(rs.getString("last_name"));
                c.setEmail(rs.getString("email"));
                c.setPhone(rs.getString("phone"));
                c.setGender(rs.getString("gender"));
                c.setCountry(rs.getString("country"));
                c.setCity(rs.getString("city"));
                c.setIdProof(rs.getString("id_proof"));
                c.setBalance(rs.getDouble("balance"));
                list.add(c);
            }
        }
        return list;
    }

    public void updateCustomer(Customer customer) throws Exception {
        String sql = "UPDATE customers_xain SET customer_id_custom=?, first_name=?, last_name=?, email=?, phone=?, gender=?, country=?, city=?, id_proof=?, balance=? WHERE id=?";
        try (Connection con = DBUtil.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, customer.getCustomerIdCustom());
            ps.setString(2, customer.getFirstName());
            ps.setString(3, customer.getLastName());
            ps.setString(4, customer.getEmail());
            ps.setString(5, customer.getPhone());
            ps.setString(6, customer.getGender());
            ps.setString(7, customer.getCountry());
            ps.setString(8, customer.getCity());
            ps.setString(9, customer.getIdProof());
            ps.setDouble(10, customer.getBalance());
            ps.setInt(11, customer.getId());
            ps.executeUpdate();
        }
    }

    public void deleteCustomer(int id) throws Exception {
        String sql = "DELETE FROM customers_xain WHERE id = ?";
        try (Connection con = DBUtil.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, id);
            ps.executeUpdate();
        }
    }
}
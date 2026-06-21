package com.hotel.login;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class ReservationDB {
    private static final String URL = "jdbc:mysql://localhost:3306/xain_hotel";
    private static final String USER = "root";
    private static final String PASS = "kicha1695"; // Change to your DB password

    public static Connection getConnection() throws SQLException {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            return DriverManager.getConnection(URL, USER, PASS);
        } catch (ClassNotFoundException e) {
            throw new SQLException(e);
        }
    }
}
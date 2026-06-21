package com.hotel.login;

import java.sql.Connection;
import java.sql.DriverManager;

public class FormDB {
    public static Connection getConnection() {
        Connection conn = null;
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/xain_hotel", "root", "kicha1695");
        } catch (Exception e) {
            e.printStackTrace();
        }
        return conn;
    }
}

package com.hotel.login;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class CustomerDBUtil {
    private static final String URL = "jdbc:mysql://localhost:3306/xain_hotel";
    private static final String USER = "root";
    private static final String PASS = "kicha1695";
    private static final String DRIVER = "com.mysql.cj.jdbc.Driver";

    public static Connection getConnection() throws ClassNotFoundException, SQLException {
        Class.forName(DRIVER);
        return DriverManager.getConnection(URL, USER, PASS);
    }
}

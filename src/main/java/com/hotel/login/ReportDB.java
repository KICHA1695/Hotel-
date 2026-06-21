package com.hotel.login;

import java.sql.Connection;
import java.sql.DriverManager;

public class ReportDB {

    private static final String URL =
        "jdbc:mysql://localhost:3306/xain_hotel?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC";
    private static final String USER = "root";
    private static final String PASSWORD = "kicha1695";

    static {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public static Connection getConnection() throws Exception {
        return DriverManager.getConnection(URL, USER, PASSWORD);
    }
}

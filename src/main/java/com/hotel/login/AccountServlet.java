package com.hotel.login;


import java.io.IOException;
import java.sql.*;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/AccountServlet")
public class AccountServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String id = request.getParameter("id");
        String title = request.getParameter("title");
        String fromDate = request.getParameter("fromDate");
        String toDate = request.getParameter("toDate");
        String status = request.getParameter("status");

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/xain_hotel", "root", "kicha1695");
            
            if (id != null && !id.isEmpty()) {
                // UPDATE
                String sql = "UPDATE financial_years SET title=?, from_date=?, to_date=?, status=? WHERE id=?";
                PreparedStatement ps = con.prepareStatement(sql);
                ps.setString(1, title);
                ps.setString(2, fromDate);
                ps.setString(3, toDate);
                ps.setString(4, status);
                ps.setInt(5, Integer.parseInt(id));
                ps.executeUpdate();
            } else {
                // INSERT
                String sql = "INSERT INTO financial_years (title, from_date, to_date, status) VALUES (?, ?, ?, ?)";
                PreparedStatement ps = con.prepareStatement(sql);
                ps.setString(1, title);
                ps.setString(2, fromDate);
                ps.setString(3, toDate);
                ps.setString(4, status);
                ps.executeUpdate();
            }
            con.close();
            // SYNCED FILENAME: account.jsp
            response.sendRedirect("account.jsp?status=success");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("account.jsp?status=error");
        }
    }
}

package com.hotel.login;

import java.io.IOException;
import java.sql.*;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@jakarta.servlet.annotation.WebServlet("/login")
public class LoginServlet extends HttpServlet {
    
    // Database credentials
	private String dbURL = "jdbc:mysql://localhost:3306/xain_hotel";
    private String dbUser = "root";
    private String dbPass = "kicha1695"; // Change to your DB password

    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection conn = DriverManager.getConnection(dbURL, dbUser, dbPass);
            
            // Query to check if user exists
            String sql = "SELECT role FROM index_login WHERE email = ? AND password = ?";
            PreparedStatement statement = conn.prepareStatement(sql);
            statement.setString(1, email);
            statement.setString(2, password);
            
            ResultSet result = statement.executeQuery();

            if (result.next()) {
                // 1. Get the user's role from the database
                String role = result.getString("role");

                // 2. Create a session and store user info
                HttpSession session = request.getSession();
                session.setAttribute("userRole", role);
                session.setAttribute("userEmail", email);

                // 3. Role-Based Redirection
                if (role.equalsIgnoreCase("Super Admin")) {
                    response.sendRedirect("admin.jsp");
                } 
                else if (role.equalsIgnoreCase("Cashier")) {
                    response.sendRedirect("cashier_panel.jsp");
                } 
                else{
                    response.sendRedirect("manager.jsp");
                } 
                         
            }
            
            conn.close();
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Database connection error.");
            request.getRequestDispatcher("login.jsp").forward(request, response);
        }
    }
}
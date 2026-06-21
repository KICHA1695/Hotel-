package com.hotel.login;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/LoginServlet")
public class CustomerLoginServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String email = request.getParameter("email");
        String password = request.getParameter("password");

        CustomerLoginDAO dao = new CustomerLoginDAO();

        // Use validateUser to allow logging in with existing credentials
        boolean isValid = dao.validateUser(email, password);

        if (isValid) {
            // Success: Create a session and redirect
            HttpSession session = request.getSession();
            session.setAttribute("userEmail", email);
            response.sendRedirect("customerform.jsp");
        } else {
            // Failure: Return to login page with error
            request.setAttribute("errorMessage", "Invalid Email or Password!");
            request.getRequestDispatcher("customerlogin.jsp").forward(request, response);
        }
    }
}
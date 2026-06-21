package com.hotel.login;


import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/CustomerServlet")
public class CustomerServlet extends HttpServlet {
    private CustomerDAO customerDAO = new CustomerDAO();

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");

        try {
            Customer customer = new Customer();
            customer.setCustomerIdCustom(request.getParameter("customer_id_custom"));
            customer.setFirstName(request.getParameter("first_name"));
            customer.setLastName(request.getParameter("last_name"));
            customer.setEmail(request.getParameter("email"));
            customer.setPhone(request.getParameter("phone"));
            customer.setGender(request.getParameter("gender"));
            customer.setCountry(request.getParameter("country"));
            customer.setCity(request.getParameter("city"));
            customer.setIdProof(request.getParameter("id_proof"));
            customer.setBalance(Double.parseDouble(request.getParameter("balance")));

            if ("add".equals(action)) {
                customerDAO.addCustomer(customer);
                response.sendRedirect("customer.jsp?status=added");
            } else if ("update".equals(action)) {
                customer.setId(Integer.parseInt(request.getParameter("id")));
                customerDAO.updateCustomer(customer);
                response.sendRedirect("customer.jsp?status=updated");
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("customer.jsp?status=error");
        }
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String deleteId = request.getParameter("deleteId");
        if (deleteId != null) {
            try {
                customerDAO.deleteCustomer(Integer.parseInt(deleteId));
                response.sendRedirect("customer.jsp?status=deleted");
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
    }
}
package com.hotel.login;

import java.io.IOException;
import java.sql.*;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;




@WebServlet("/roomFacility")
public class RoomFacilityServlet extends HttpServlet {
    private FacilityDAO dao = new FacilityDAO();

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        try {
            RoomFacility f = new RoomFacility();
            f.setFacilityName(request.getParameter("facilityName"));
            f.setQuantity(Integer.parseInt(request.getParameter("quantity")));
            f.setUnitCost(Double.parseDouble(request.getParameter("unitCost")));
            f.setSupplier(request.getParameter("supplier"));
            f.setLocation(request.getParameter("location"));
            f.setStatus(request.getParameter("status"));

            if ("add".equals(action)) {
                dao.addFacility(f);
                response.sendRedirect("room.jsp?status=added");
            } else if ("update".equals(action)) {
                f.setId(Integer.parseInt(request.getParameter("id")));
                dao.updateFacility(f);
                response.sendRedirect("room.jsp?status=updated");
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("room.jsp?status=error");
        }
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        if ("delete".equals(action)) {
            try {
                int id = Integer.parseInt(request.getParameter("id"));
                dao.deleteFacility(id);
                response.sendRedirect("room.jsp?status=deleted");
            } catch (Exception e) {
                response.sendRedirect("room.jsp?status=error");
            }
        }
    }
}
package com.hotel.login;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;


@WebServlet("/staffServlet")
public class StaffServlet extends HttpServlet {
    private StaffDAO dao = new StaffDAO();

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        try {
            Staff s = new Staff();
            s.setStaffId(request.getParameter("staffId"));
            s.setFullName(request.getParameter("fullName"));
            s.setAge(Integer.parseInt(request.getParameter("age")));
            s.setPosition(request.getParameter("position"));
            s.setShift(request.getParameter("shift"));
            s.setExperience(Integer.parseInt(request.getParameter("experience")));
            s.setSalary(Double.parseDouble(request.getParameter("salary")));
            s.setJoinDate(request.getParameter("joinDate"));
            s.setPhone(request.getParameter("phone"));
            s.setEmail(request.getParameter("email"));

            dao.addStaff(s);
            response.sendRedirect("staff.jsp?status=added");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("staff.jsp?status=error");
        }
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        if ("delete".equals(action)) {
            try {
                int id = Integer.parseInt(request.getParameter("id"));
                dao.deleteStaff(id);
                response.sendRedirect("staff.jsp?status=deleted");
            } catch (Exception e) {
                response.sendRedirect("staff.jsp?status=error");
            }
        }
    }
}
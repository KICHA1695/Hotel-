package com.hotel.login;

import java.io.IOException;
import java.util.List;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/report")
public class ReportServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String fromDate = request.getParameter("from_date");
        String toDate = request.getParameter("to_date");
        String bookingStatus = request.getParameter("booking_status");
        String paymentStatus = request.getParameter("payment_status");

        ReportDAO dao = new ReportDAO();
        List<Report> reportList =
            dao.getReport(fromDate, toDate, bookingStatus, paymentStatus);

        request.setAttribute("reportList", reportList);
        request.getRequestDispatcher("report.jsp").forward(request, response);
    }
}

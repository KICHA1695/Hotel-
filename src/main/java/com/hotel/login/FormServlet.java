package com.hotel.login;

import java.io.IOException;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.WebServlet;

@WebServlet("/FormDetails")
public class FormServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // 1. Capture data
        Form booking = new Form();
        booking.setFullName(request.getParameter("fullName"));
        booking.setEmail(request.getParameter("email"));
        booking.setPhone(request.getParameter("phone"));
        booking.setBookingDate(request.getParameter("bookingDate"));
        booking.setArrivalTime(request.getParameter("bookingTime"));
        booking.setRoomType(request.getParameter("roomType"));
        booking.setQuantity(Integer.parseInt(request.getParameter("quantity")));
        booking.setAddress(request.getParameter("address"));
        booking.setMembers(request.getParameter("members"));

        // 2. Save to DB
        FormDAO dao = new FormDAO();
        boolean success = dao.saveBooking(booking);

        if (!success) {
            response.sendRedirect("csutomerform.jsp?status=error");
            return;
        }

        // 3. Set attributes for confirmation JSP
        request.setAttribute("fullName", booking.getFullName());
        request.setAttribute("email", booking.getEmail());
        request.setAttribute("phone", booking.getPhone());
        request.setAttribute("bookingDate", booking.getBookingDate());
        request.setAttribute("bookingTime", booking.getArrivalTime());
        request.setAttribute("roomType", booking.getRoomType());
        request.setAttribute("quantity", booking.getQuantity());
        request.setAttribute("address", booking.getAddress());
        request.setAttribute("members", booking.getMembers());

        // 4. Forward to confirmation page
        RequestDispatcher rd =
                request.getRequestDispatcher("bookingconfirm.jsp");
        rd.forward(request, response);
    }
}

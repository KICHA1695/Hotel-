<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%-- Correct Jakarta imports for Tomcat 11 --%>
<%@ page import="java.util.Properties, jakarta.mail.*, jakarta.mail.internet.*" %>

<%
    String statusMessage = "";
    // Variables to hold data for PDF after POST
    String pName="", pEmail="", pRoom="", pIn="", pOut="", pAmount="", pReq="";

    if ("POST".equalsIgnoreCase(request.getMethod())) {
        
        pName = request.getParameter("guestName");
        pEmail = request.getParameter("guestEmail");
        pRoom = request.getParameter("roomType");
        pIn = request.getParameter("checkin");
        pOut = request.getParameter("checkout");
        pAmount = request.getParameter("amount");
        pReq = request.getParameter("requests");

        final String userEmail = "krishnav1695@gmail.com";
        final String userPassword = "dmhr qokx pskk wlsx"; 
        String receiverEmail = "krishnav1695@gmail.com";

        Properties props = new Properties();
        props.put("mail.smtp.host", "smtp.gmail.com");
        props.put("mail.smtp.port", "587");
        props.put("mail.smtp.auth", "true");
        props.put("mail.smtp.starttls.enable", "true");

        Session mailSession = Session.getInstance(props, new Authenticator() {
            @Override
            protected PasswordAuthentication getPasswordAuthentication() {
                return new PasswordAuthentication(userEmail, userPassword);
            }
        });

        try {
            Message message = new MimeMessage(mailSession);
            message.setFrom(new InternetAddress(userEmail));
            message.setRecipients(Message.RecipientType.TO, InternetAddress.parse(receiverEmail));
            
            message.setSubject("Xain Hotel Reservation: " + pName);
            
            String body = "New Booking Details Received:\n\n" +
                          "Guest Name: " + pName + "\n" +
                          "Guest Email: " + pEmail + "\n" +
                          "Room Type: " + pRoom + "\n" +
                          "Stay Period: " + pIn + " to " + pOut + "\n" +
                          "Total Amount: $" + pAmount + "\n" +
                          "Special Requests: " + (pReq == null || pReq.isEmpty() ? "None" : pReq) + "\n\n" +
                          "Please process this booking in the system.";

            message.setText(body);
            Transport.send(message);
            statusMessage = "SUCCESS";
            
        } catch (MessagingException e) {
            e.printStackTrace();
            statusMessage = "ERROR: " + e.getMessage();
        }
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Single Room Reservation - Xain Hotel</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <script src="https://cdnjs.cloudflare.com/ajax/libs/html2pdf.js/0.10.1/html2pdf.bundle.min.js"></script>
    
    <style>
        body { font-family: 'Poppins', sans-serif; background-color: #f8f9fa; min-height: 100vh; }
        .reservation-section { padding: 40px 0; }
        .reservation-card { background: white; padding: 40px; border-radius: 0; box-shadow: 0 10px 30px rgba(0,0,0,0.05); border-top: 5px solid #c02424; }
        .form-label { font-size: 0.8rem; font-weight: 700; color: #555; }
        .form-control, .form-select { border-radius: 0; padding: 12px; border: 1px solid #ddd; }
        .form-control:focus { border-color: #c02424; box-shadow: none; }
        .section-title { border-bottom: 2px solid #f8f9fa; padding-bottom: 10px; margin-bottom: 20px; font-weight: 700; }
        .btn-reserve { background-color: #1a1a1a; color: white; border-radius: 0; padding: 15px; font-weight: 600; width: 100%; transition: 0.3s; border: none; }
        .btn-reserve:hover { background-color: #c02424; }
        .brand-logo-simple { text-align: center; margin-bottom: 20px; font-size: 2rem; }
        
        /* PDF Template Style - Hidden on screen */
        #pdf-template { display: none; padding: 30px; font-family: 'Poppins', sans-serif; }
        .pdf-header { border-bottom: 2px solid #c02424; margin-bottom: 20px; padding-bottom: 10px; }
    </style>
</head>
<body>

    <div class="container reservation-section">
        <div class="row justify-content-center">
            <div class="col-lg-10">
                
                <div class="brand-logo-simple">
                    <a href="index.jsp" class="text-decoration-none text-dark">
                        <span class="fw-bold text-danger">Xain</span>Hotel
                    </a>
                </div>

                <%-- Status Feedback --%>
                <% if ("SUCCESS".equals(statusMessage)) { %>
                    <div class="alert alert-success text-center">
                        <i class="bi bi-check-circle-fill"></i> Booking Complete! Email sent to management.<br>
                        <button onclick="downloadPDF()" class="btn btn-dark btn-sm mt-2">
                            <i class="bi bi-file-earmark-pdf"></i> Download Receipt (PDF)
                        </button>
                    </div>
                    
                    <%-- Hidden PDF Content --%>
                    <div id="pdf-template">
                        <div class="pdf-header">
                            <h1 style="color: #c02424;">Xain Hotel</h1>
                            <p>Booking Confirmation Receipt</p>
                        </div>
                        <table class="table table-bordered">
                            <tr><th>Guest Name</th><td><%= pName %></td></tr>
                            <tr><th>Email</th><td><%= pEmail %></td></tr>
                            <tr><th>Room Type</th><td><%= pRoom %></td></tr>
                            <tr><th>Check-in</th><td><%= pIn %></td></tr>
                            <tr><th>Check-out</th><td><%= pOut %></td></tr>
                            <tr><th>Total Amount</th><td>$<%= pAmount %></td></tr>
                            <tr><th>Special Requests</th><td><%= (pReq == null || pReq.isEmpty() ? "None" : pReq) %></td></tr>
                        </table>
                        <p style="font-size: 12px; color: #888; margin-top: 20px;">Thank you for choosing Xain Hotel. Please present this receipt at the front desk upon arrival.</p>
                    </div>
                <% } else if (statusMessage.startsWith("ERROR")) { %>
                    <div class="alert alert-danger">
                        <strong>Sending Failed:</strong> <%= statusMessage %>
                    </div>
                <% } %>

                <div class="reservation-card">
                    <h2 class="text-center mb-4 fw-bold">Single Room Reservation</h2>
                    
                    <form action="" method="post">
                        <h5 class="section-title text-danger"><i class="bi bi-calendar-check me-2"></i>GUEST & STAY DETAILS</h5>
                        <div class="row g-3 mb-4">
                            <div class="col-md-6">
                                <label class="form-label">FULL NAME</label>
                                <input type="text" class="form-control" name="guestName" placeholder="Enter name" required>
                            </div>
                            <div class="col-md-6">
                                <label class="form-label">EMAIL ADDRESS</label>
                                <input type="email" class="form-control" name="guestEmail" placeholder="email@example.com" required>
                            </div>
                            
                            <input type="hidden" name="roomType" value="Single Room">
                            
                            <div class="col-md-6">
                                <label class="form-label">CHECK-IN DATE</label>
                                <input type="date" class="form-control" id="checkin" name="checkin" required>
                            </div>
                            <div class="col-md-6">
                                <label class="form-label">CHECK-OUT DATE</label>
                                <input type="date" class="form-control" id="checkout" name="checkout" required>
                            </div>
                            
                            <div class="col-md-4">
                                <label class="form-label">ADULTS</label>
                                <input type="number" class="form-control bg-light" name="adults" value="1" readonly>
                            </div>
                            <div class="col-md-8">
                                <label class="form-label">SPECIAL REQUESTS</label>
                                <input type="text" class="form-control" name="requests" placeholder="Any requests?">
                            </div>
                        </div>

                        <h5 class="section-title text-danger"><i class="bi bi-credit-card me-2"></i>PAYMENT INFORMATION</h5>
                        <div class="row g-3 mb-4">
                            <div class="col-md-6">
                                <label class="form-label">PAYMENT METHOD</label>
                                <select class="form-select" name="paymentMethod" required>
                                    <option value="UPI">UPI</option>
                                    <option value="Card">Debit/Credit Card</option>
                                </select>
                            </div>
                            <div class="col-md-6">
                                <label class="form-label">TOTAL AMOUNT ($120/night)</label>
                                <div class="input-group">
                                    <span class="input-group-text bg-white">$</span>
                                    <input type="text" class="form-control bg-light fw-bold" id="totalAmount" name="amount" value="0.00" readonly>
                                </div>
                                <small id="nightCount" class="text-muted"></small>
                            </div>
                        </div>

                        <button type="submit" class="btn btn-reserve">COMPLETE BOOKING</button>
                    </form>
                </div>
            </div>
        </div>
    </div>

    <script>
        const ratePerNight = 120;
        const cin = document.getElementById('checkin');
        const cout = document.getElementById('checkout');
        const amt = document.getElementById('totalAmount');
        const txt = document.getElementById('nightCount');

        function calculate() {
            const d1 = new Date(cin.value);
            const d2 = new Date(cout.value);

            if (d1 && d2 && d2 > d1) {
                const diffTime = Math.abs(d2 - d1);
                const diffDays = Math.ceil(diffTime / (1000 * 60 * 60 * 24));
                amt.value = (diffDays * ratePerNight).toFixed(2);
                txt.innerText = diffDays + " night(s) selected";
            } else {
                amt.value = "0.00";
                txt.innerText = "";
            }
        }

        cin.addEventListener('change', calculate);
        cout.addEventListener('change', calculate);

        // Function to generate PDF
        function downloadPDF() {
            const element = document.getElementById('pdf-template');
            element.style.display = 'block'; // Temporarily show for capture
            
            const opt = {
                margin:       1,
                filename:     'Xain_Hotel_Reservation.pdf',
                image:        { type: 'jpeg', quality: 0.98 },
                html2canvas:  { scale: 2 },
                jsPDF:        { unit: 'in', format: 'letter', orientation: 'portrait' }
            };

            html2pdf().set(opt).from(element).save().then(() => {
                element.style.display = 'none'; // Hide again after saving
            });
        }
    </script>
</body>
</html>
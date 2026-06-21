<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.Properties, jakarta.mail.*, jakarta.mail.internet.*" %>
<%
    // Check if user is logged in via session
    String userSessionEmail = (String) session.getAttribute("userEmail");
    boolean isLoggedIn = (userSessionEmail != null);

    String statusMessage = "";
    // Capture data for PDF receipt if successful
    String rName="", rRoom="", rIn="", rOut="", rAmount="", rPay="", rRoomCount="";

    if ("POST".equalsIgnoreCase(request.getMethod())) {
        rName = request.getParameter("guestName");
        rRoom = request.getParameter("roomType");
        rRoomCount = request.getParameter("roomCount");
        rIn = request.getParameter("checkin");
        rOut = request.getParameter("checkout");
        rAmount = request.getParameter("amount");
        rPay = request.getParameter("paymentMethod");
        String rEmail = isLoggedIn ? userSessionEmail : "Guest";

        final String senderEmail = "krishnav1695@gmail.com";
        final String appPassword = "dmhr qokx pskk wlsx"; 

        Properties props = new Properties();
        props.put("mail.smtp.host", "smtp.gmail.com");
        props.put("mail.smtp.port", "587");
        props.put("mail.smtp.auth", "true");
        props.put("mail.smtp.starttls.enable", "true");

        Session mailSession = Session.getInstance(props, new Authenticator() {
            protected PasswordAuthentication getPasswordAuthentication() {
                return new PasswordAuthentication(senderEmail, appPassword);
            }
        });

        try {
            Message message = new MimeMessage(mailSession);
            message.setFrom(new InternetAddress(senderEmail, "Xain Hotel Reservations"));
            message.setRecipients(Message.RecipientType.TO, InternetAddress.parse(senderEmail));
            message.setSubject("Reservation Confirmation - " + rName);
            
            // Professional HTML Email Content
            String htmlContent = "<div style='font-family: Arial, sans-serif; max-width: 600px; border: 1px solid #eee; padding: 20px;'>" +
                                "<h2 style='color: #c02424; border-bottom: 2px solid #f4f4f4; padding-bottom: 10px;'>New Booking Notification</h2>" +
                                "<p>You have received a new reservation from the website portal.</p>" +
                                "<table style='width: 100%; border-collapse: collapse;'>" +
                                "<tr><td style='padding: 8px; border-bottom: 1px solid #eee;'><strong>Guest Name:</strong></td><td style='padding: 8px; border-bottom: 1px solid #eee;'>" + rName + "</td></tr>" +
                                "<tr><td style='padding: 8px; border-bottom: 1px solid #eee;'><strong>Guest Email:</strong></td><td style='padding: 8px; border-bottom: 1px solid #eee;'>" + rEmail + "</td></tr>" +
                                "<tr><td style='padding: 8px; border-bottom: 1px solid #eee;'><strong>Room Type:</strong></td><td style='padding: 8px; border-bottom: 1px solid #eee; text-transform: capitalize;'>" + rRoom + " (" + rRoomCount + " Rooms)</td></tr>" +
                                "<tr><td style='padding: 8px; border-bottom: 1px solid #eee;'><strong>Stay Period:</strong></td><td style='padding: 8px; border-bottom: 1px solid #eee;'>" + rIn + " to " + rOut + "</td></tr>" +
                                "<tr><td style='padding: 8px; border-bottom: 1px solid #eee;'><strong>Payment Method:</strong></td><td style='padding: 8px; border-bottom: 1px solid #eee; text-transform: uppercase;'>" + rPay + "</td></tr>" +
                                "<tr><td style='padding: 8px; border-bottom: 1px solid #eee;'><strong>Total Amount:</strong></td><td style='padding: 8px; border-bottom: 1px solid #eee; color: #c02424; font-weight: bold;'>$" + rAmount + "</td></tr>" +
                                "</table>" +
                                "<p style='font-size: 12px; color: #888; margin-top: 20px;'>This is an automated message sent by the Xain Hotel Reservation System.</p>" +
                                "</div>";
            
            message.setContent(htmlContent, "text/html; charset=utf-8");
            Transport.send(message);
            statusMessage = "SUCCESS";
        } catch (Exception e) {
            statusMessage = "ERROR: " + e.getMessage();
        }
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Reservation - Xain Hotel</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <script src="https://cdnjs.cloudflare.com/ajax/libs/html2pdf.js/0.10.1/html2pdf.bundle.min.js"></script>
    
    <style>
        body { font-family: 'Poppins', sans-serif; display: flex; flex-direction: column; min-height: 100vh; background-color: #f8f9fa; }
        main { flex: 1; }
        
        .login-header { padding: 20px; display: flex; justify-content: flex-end; align-items: center; }
        .user-profile { display: flex; align-items: center; gap: 15px; padding: 8px 18px; border: 1px solid #ddd; border-radius: 50px; background: #fff; box-shadow: 0 4px 6px rgba(0,0,0,0.05); }
        .user-icon { background: #c02424; color: white; width: 40px; height: 40px; border-radius: 50%; display: flex; align-items: center; justify-content: center; font-size: 1.2rem; }
        .btn-logout { background-color: #c02424; color: white; border: none; padding: 5px 15px; border-radius: 20px; font-size: 0.75rem; font-weight: 600; text-decoration: none; transition: 0.3s; }
        .btn-logout:hover { background-color: #1a1a1a; color: white; }

        .reservation-section { padding: 40px 0; }
        .reservation-card { background: white; padding: 40px; border-radius: 0; box-shadow: 0 10px 30px rgba(0,0,0,0.05); border-top: 5px solid #c02424; }
        .form-label { font-size: 0.8rem; font-weight: 700; color: #555; }
        .form-control, .form-select { border-radius: 0; padding: 12px; border: 1px solid #ddd; }
        .form-control:focus { border-color: #c02424; box-shadow: none; }
        
        .section-title { border-bottom: 2px solid #f8f9fa; padding-bottom: 10px; margin-bottom: 20px; font-weight: 700; }
        .btn-reserve { background-color: #1a1a1a; color: white; border-radius: 0; padding: 15px; font-weight: 600; width: 100%; transition: 0.3s; border: none; }
        .btn-reserve:hover { background-color: #c02424; }
        
        .brand-logo-simple { text-align: center; margin-bottom: 20px; font-size: 2rem; text-decoration: none; color: #1a1a1a; }

        /* Professional PDF Styling */
        #pdf-template { display: none; padding: 50px; color: #333; }
        .pdf-header { border-bottom: 3px solid #c02424; margin-bottom: 30px; padding-bottom: 10px; }
        .pdf-table { width: 100%; border-collapse: collapse; margin-top: 20px; }
        .pdf-table td { padding: 12px; border-bottom: 1px solid #eee; }
        .pdf-table td:first-child { font-weight: bold; width: 30%; color: #555; }
        .pdf-footer { margin-top: 50px; text-align: center; font-size: 12px; color: #888; border-top: 1px solid #eee; padding-top: 20px; }

        @media (max-width: 768px) { .reservation-section { padding: 20px 15px; } }
    </style>
</head>
<body>

    <header class="container login-header">
        <% if(isLoggedIn) { %>
            <div class="user-profile">
                <div class="user-icon"><i class="bi bi-person-fill"></i></div>
                <div class="text-start">
                    <p class="mb-0 small fw-bold text-uppercase" style="line-height: 1;"><%= userSessionEmail.split("@")[0] %></p>
                </div>
                <a href="index.jsp" class="btn-logout">LOGOUT</a>
            </div>
        <% } %>
    </header>

    <main>
        <div class="container reservation-section">
            <div class="row justify-content-center">
                <div class="col-lg-10">
                    
                    <div class="brand-logo-simple">
                        <a href="index.jsp" class="text-decoration-none color-dark">
                            <span class="fw-bold text-danger">Xain</span>Hotel
                        </a>
                    </div>

                    <% if ("SUCCESS".equals(statusMessage)) { %>
                        <div class="alert alert-success text-center mb-4">
                            <i class="bi bi-check-circle-fill me-2"></i> Reservation Complete! Email sent.
                            <br>
                            <button onclick="downloadReceipt()" class="btn btn-dark btn-sm mt-3">
                                <i class="bi bi-file-earmark-pdf"></i> Download Receipt
                            </button>
                        </div>
                        
                        <div id="pdf-template">
                            <div class="pdf-header">
                                <h1 style="margin:0; color:#1a1a1a;"><span style="color:#c02424;">Xain</span> Hotel</h1>
                                <p style="margin:5px 0; font-size:14px;">Official Booking Confirmation</p>
                            </div>
                            <table class="pdf-table">
                                <tr><td>Guest Name</td><td><%= rName %></td></tr>
                                <tr><td>Room Type</td><td style="text-transform: capitalize;"><%= rRoom %></td></tr>
                                <tr><td>Number of Rooms</td><td><%= rRoomCount %></td></tr>
                                <tr><td>Check-In</td><td><%= rIn %></td></tr>
                                <tr><td>Check-Out</td><td><%= rOut %></td></tr>
                                <tr><td>Payment Method</td><td style="text-transform: uppercase;"><%= rPay %></td></tr>
                                <tr style="background:#fcfcfc;"><td style="color:#c02424;">Total Amount Paid</td><td style="font-size:1.2rem; font-weight:bold; color:#c02424;">$<%= rAmount %></td></tr>
                            </table>
                            <div class="pdf-footer">
                                <p>This is a computer-generated receipt. No signature required.</p>
                                <p>Thank you for choosing Xain Hotel. We look forward to your visit!</p>
                            </div>
                        </div>

                    <% } else if (statusMessage.startsWith("ERROR")) { %>
                        <div class="alert alert-danger text-center mb-4"><%= statusMessage %></div>
                    <% } %>

                    <div class="reservation-card">
                        <h2 class="text-center mb-4 fw-bold">Room Reservation</h2>
                        
                        <form action="" method="post" id="resForm">
                            <h5 class="section-title text-danger"><i class="bi bi-calendar-check me-2"></i>GUEST & STAY DETAILS</h5>
                            <div class="row g-3 mb-4">
                                <div class="col-md-6">
                                    <label class="form-label">FULL NAME</label>
                                    <input type="text" class="form-control" name="guestName" placeholder="Enter your full name" required>
                                </div>
                                <div class="col-md-6">
                                    <label class="form-label">GUEST EMAIL</label>
                                    <input type="text" class="form-control bg-light" value="<%= (isLoggedIn) ? userSessionEmail : "Not Logged In" %>" readonly>
                                </div>
                                <div class="col-md-12">
                                    <label class="form-label">ADDRESS</label>
                                    <input type="text" class="form-control" name="address" placeholder="Street, City, Country" required>
                                </div>
                                <div class="col-md-6">
                                    <label class="form-label">ROOM TYPE</label>
                                    <select class="form-select" name="roomType" id="roomType" required>
                                        <option value="single" data-price="100">Single Room - $100/night</option>
                                        <option value="twin" data-price="180">Twin Room - $180/night</option>
                                        <option value="deluxe" data-price="250">Deluxe Room - $250/night</option>
                                        <option value="vip" data-price="500">VIP Room - $500/night</option>
                                    </select>
                                </div>
                                <div class="col-md-6">
                                    <label class="form-label">TOTAL MEMBERS NAME(S) (OPTIONAL)</label>
                                    <input type="text" class="form-control" name="totalMembers" placeholder="e.g. John Doe, Jane Doe">
                                </div>
                                <div class="col-md-3">
                                    <label class="form-label">CHECK-IN DATE</label>
                                    <input type="date" class="form-control" name="checkin" id="checkin" required>
                                </div>
                                <div class="col-md-3">
                                    <label class="form-label">CHECK-OUT DATE</label>
                                    <input type="date" class="form-control" name="checkout" id="checkout" required>
                                </div>
                                <div class="col-md-3">
                                    <label class="form-label">TOTAL NO. OF ROOMS</label>
                                    <input type="number" class="form-control" name="roomCount" id="roomCount" min="1" value="1" required>
                                </div>
                                <div class="col-md-3">
                                    <label class="form-label">TOTAL GUESTS</label>
                                    <input type="number" class="form-control" name="guestCount" min="1" value="1">
                                </div>
                            </div>

                            <h5 class="section-title text-danger"><i class="bi bi-credit-card me-2"></i>PAYMENT INFORMATION</h5>
                            <div class="row g-3 mb-4">
                                <div class="col-md-6">
                                    <label class="form-label">PAYMENT METHOD</label>
                                    <select class="form-select" name="paymentMethod" required>
                                        <option value="" selected disabled>Select Method</option>
                                        <option value="upi">UPI (GPay, PhonePe, etc.)</option>
                                        <option value="debit">Debit Card</option>
                                        <option value="credit">Credit Card</option>
                                    </select>
                                </div>
                                <div class="col-md-6">
                                    <label class="form-label">TOTAL AMOUNT</label>
                                    <div class="input-group">
                                        <span class="input-group-text bg-white">$</span>
                                        <input type="text" class="form-control bg-light" id="totalAmount" name="amount" value="0.00" readonly>
                                    </div>
                                </div>
                            </div>

                            <div class="form-check mb-4">
                                <input class="form-check-input" type="checkbox" id="terms" required>
                                <label class="form-check-label small text-muted" for="terms">
                                    I agree to the reservation terms and payment conditions.
                                </label>
                            </div>

                            <button type="submit" class="btn btn-reserve">COMPLETE BOOKING & PAY NOW</button>
                        </form>
                    </div>
                    
                    <div class="text-center mt-4">
                        <p class="text-muted small">© 2026 Xain Hotel. Secure Payment Gateway.</p>
                    </div>
                </div>
            </div>
        </div>
    </main>

    <script>
        function updateAmount() {
            const room = document.getElementById('roomType');
            const price = room.options[room.selectedIndex].getAttribute('data-price');
            const roomCount = document.getElementById('roomCount').value || 1;
            const start = new Date(document.getElementById('checkin').value);
            const end = new Date(document.getElementById('checkout').value);
            
            if (start && end && end > start) {
                const nights = Math.ceil((end - start) / (1000 * 60 * 60 * 24));
                document.getElementById('totalAmount').value = (nights * price * roomCount).toFixed(2);
            }
        }
        document.getElementById('roomType').addEventListener('change', updateAmount);
        document.getElementById('roomCount').addEventListener('input', updateAmount);
        document.getElementById('checkin').addEventListener('change', updateAmount);
        document.getElementById('checkout').addEventListener('change', updateAmount);

        function downloadReceipt() {
            const element = document.getElementById('pdf-template');
            element.style.display = 'block';
            const opt = {
                margin: 0.5,
                filename: 'Xain_Hotel_Receipt.pdf',
                image: { type: 'jpeg', quality: 0.98 },
                html2canvas: { scale: 2 },
                jsPDF: { unit: 'in', format: 'letter', orientation: 'portrait' }
            };
            html2pdf().set(opt).from(element).save().then(() => {
                element.style.display = 'none';
            });
        }
    </script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
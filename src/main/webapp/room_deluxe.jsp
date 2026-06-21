<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.Properties, jakarta.mail.*, jakarta.mail.internet.*" %>

<%
    String statusMessage = "";
    // Temporary variables to capture data for the PDF receipt
    String rName="", rEmail="", rIn="", rOut="", rAmount="", rGuests="", rReq="";

    if ("POST".equalsIgnoreCase(request.getMethod())) {
        // 1. Capture Form Data
        rName = request.getParameter("guestName");
        rEmail = request.getParameter("guestEmail");
        String roomType = request.getParameter("roomType");
        rIn = request.getParameter("checkin");
        rOut = request.getParameter("checkout");
        rAmount = request.getParameter("amount");
        rGuests = request.getParameter("adults");
        rReq = request.getParameter("requests");

        // 2. Email Configuration
        final String userEmail = "krishnav1695@gmail.com";
        final String userPassword = "dmhr qokx pskk wlsx"; 
        String receiverEmail = "krishnav1695@gmail.com";

        // 3. Setup Mail Server Properties
        Properties props = new Properties();
        props.put("mail.smtp.host", "smtp.gmail.com");
        props.put("mail.smtp.port", "587");
        props.put("mail.smtp.auth", "true");
        props.put("mail.smtp.starttls.enable", "true");

        // 4. Create Session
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
            message.setSubject("Premium Deluxe Booking: " + rName);
            
            String content = "New Deluxe Room Reservation Details:\n\n" +
                            "Guest Name: " + rName + "\n" +
                            "Guest Email: " + rEmail + "\n" +
                            "Room Category: " + roomType.toUpperCase() + "\n" +
                            "Guest Count: " + rGuests + "\n" +
                            "Stay: " + rIn + " to " + rOut + "\n" +
                            "Total Amount: $" + rAmount + "\n" +
                            "Special Requests: " + (rReq == null || rReq.isEmpty() ? "None" : rReq) + "\n\n" +
                            "Sent via Xain Hotel Deluxe Portal.";
            
            message.setText(content);
            Transport.send(message);
            statusMessage = "SUCCESS";
        } catch (Exception e) {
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
    <title>Deluxe Room Reservation - Xain Hotel</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <script src="https://cdnjs.cloudflare.com/ajax/libs/html2pdf.js/0.10.1/html2pdf.bundle.min.js"></script>
    
    <style>
        body { font-family: 'Poppins', sans-serif; display: flex; flex-direction: column; min-height: 100vh; background-color: #f8f9fa; }
        main { flex: 1; }
        .reservation-section { padding: 40px 0; }
        .reservation-card { background: white; padding: 40px; border-radius: 0; box-shadow: 0 10px 30px rgba(0,0,0,0.05); border-top: 5px solid #c02424; }
        .form-label { font-size: 0.8rem; font-weight: 700; color: #555; }
        .form-control, .form-select { border-radius: 0; padding: 12px; border: 1px solid #ddd; }
        .form-control:focus { border-color: #c02424; box-shadow: none; }
        .section-title { border-bottom: 2px solid #f8f9fa; padding-bottom: 10px; margin-bottom: 20px; font-weight: 700; }
        .btn-reserve { background-color: #1a1a1a; color: white; border-radius: 0; padding: 15px; font-weight: 600; width: 100%; transition: 0.3s; border: none; }
        .btn-reserve:hover { background-color: #c02424; }
        .brand-logo-simple { text-align: center; margin-bottom: 20px; font-size: 2rem; }
        
        /* PDF Receipt Styles (Hidden on screen) */
        #pdf-receipt { display: none; padding: 30px; background: white; color: #333; }
        .receipt-header { border-bottom: 3px solid #c02424; margin-bottom: 20px; padding-bottom: 10px; }
    </style>
</head>
<body>

    <main>
        <div class="container reservation-section">
            <div class="row justify-content-center">
                <div class="col-lg-10">
                    
                    <div class="brand-logo-simple">
                        <a href="index.jsp" class="text-decoration-none text-dark">
                            <span class="fw-bold text-danger">Xain</span>Hotel
                        </a>
                    </div>

                    <% if ("SUCCESS".equals(statusMessage)) { %>
                        <div class="alert alert-success text-center mb-4">
                            <i class="bi bi-check-circle-fill me-2"></i> Deluxe Booking Complete! Management has been notified.
                            <br>
                            <button onclick="downloadReceipt()" class="btn btn-dark btn-sm mt-3">
                                <i class="bi bi-file-earmark-pdf"></i> Download Receipt (PDF)
                            </button>
                        </div>

                        <div id="pdf-receipt">
                            <div class="receipt-header">
                                <h1 style="color: #c02424; margin:0;">XAIN HOTEL</h1>
                                <p style="margin:0;">Official Booking Confirmation</p>
                            </div>
                            <table class="table table-bordered mt-4">
                                <tr><th width="35%">Guest Name</th><td><%= rName %></td></tr>
                                <tr><th>Email</th><td><%= rEmail %></td></tr>
                                <tr><th>Room Category</th><td>DELUXE ROOM</td></tr>
                                <tr><th>Check-in</th><td><%= rIn %></td></tr>
                                <tr><th>Check-out</th><td><%= rOut %></td></tr>
                                <tr><th>Guest Count</th><td><%= rGuests %></td></tr>
                                <tr><th>Total Paid</th><td style="font-weight: bold; color: #c02424;">$<%= rAmount %></td></tr>
                                <tr><th>Requests</th><td><%= (rReq == null || rReq.isEmpty() ? "None" : rReq) %></td></tr>
                            </table>
                            <div style="margin-top: 40px; font-size: 12px; color: #777; text-align: center; border-top: 1px solid #eee; padding-top: 10px;">
                                <p>Thank you for choosing Xain Hotel. Please present this receipt at check-in.</p>
                                <p>© 2026 Xain Hotel Deluxe Portal</p>
                            </div>
                        </div>
                    <% } else if (statusMessage.startsWith("ERROR")) { %>
                        <div class="alert alert-danger text-center mb-4">
                            <i class="bi bi-exclamation-triangle-fill me-2"></i> Error: <%= statusMessage %>
                        </div>
                    <% } %>

                    <div class="reservation-card">
                        <h2 class="text-center mb-2 fw-bold">Deluxe Room Reservation</h2>
                        <p class="text-center text-muted mb-4 small"><i class="bi bi-star-fill text-warning me-1"></i> Premium comfort with city views and upgraded amenities.</p>
                        
                        <form action="" method="post" id="reservationForm">
                            <h5 class="section-title text-danger"><i class="bi bi-calendar-check me-2"></i>GUEST & STAY DETAILS</h5>
                            <div class="row g-3 mb-4">
                                <div class="col-md-6">
                                    <label class="form-label">FULL NAME</label>
                                    <input type="text" class="form-control" name="guestName" placeholder="Enter your full name" required>
                                </div>
                                <div class="col-md-6">
                                    <label class="form-label">EMAIL ADDRESS</label>
                                    <input type="email" class="form-control" name="guestEmail" placeholder="email@example.com" required>
                                </div>
                                
                                <input type="hidden" name="roomType" value="deluxe">
                                
                                <div class="col-md-6">
                                    <label class="form-label">CHECK-IN DATE</label>
                                    <input type="date" class="form-control" id="checkin" name="checkin" required>
                                </div>
                                <div class="col-md-6">
                                    <label class="form-label">CHECK-OUT DATE</label>
                                    <input type="date" class="form-control" id="checkout" name="checkout" required>
                                </div>
                                
                                <div class="col-md-4">
                                    <label class="form-label">NUMBER OF GUESTS</label>
                                    <select class="form-select" name="adults">
                                        <option value="1">1 Adult</option>
                                        <option value="2" selected>2 Adults</option>
                                        <option value="3">3 Adults (Extra Bed)</option>
                                    </select>
                                </div>
                                <div class="col-md-8">
                                    <label class="form-label">SPECIAL REQUESTS</label>
                                    <input type="text" class="form-control" name="requests" placeholder="e.g. Airport shuttle, fruit basket, high floor">
                                </div>
                            </div>

                            <h5 class="section-title text-danger"><i class="bi bi-credit-card me-2"></i>PAYMENT INFORMATION</h5>
                            <div class="row g-3 mb-4">
                                <div class="col-md-6">
                                    <label class="form-label">PAYMENT METHOD</label>
                                    <select class="form-select" name="paymentMethod" required>
                                        <option value="" selected disabled>Select Method</option>
                                        <option value="upi">UPI</option>
                                        <option value="card">Debit/Credit Card</option>
                                        <option value="netbanking">Net Banking</option>
                                    </select>
                                </div>
                                <div class="col-md-6">
                                    <label class="form-label">TOTAL AMOUNT ($250/night)</label>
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
                    
                    <div class="text-center mt-4">
                        <p class="text-muted small">© 2026 Xain Hotel. All rights reserved.</p>
                    </div>
                </div>
            </div>
        </div>
    </main>

    <script>
        const ratePerNight = 250; 
        const checkinInput = document.getElementById('checkin');
        const checkoutInput = document.getElementById('checkout');
        const amountInput = document.getElementById('totalAmount');
        const nightText = document.getElementById('nightCount');

        function calculateTotal() {
            const checkin = new Date(checkinInput.value);
            const checkout = new Date(checkoutInput.value);

            if (checkin && checkout && checkout > checkin) {
                const timeDiff = checkout.getTime() - checkin.getTime();
                const nights = Math.ceil(timeDiff / (1000 * 3600 * 24));
                amountInput.value = (nights * ratePerNight).toFixed(2);
                nightText.innerText = nights + " night(s) in Deluxe Room";
            } else {
                amountInput.value = "0.00";
                nightText.innerText = "";
            }
        }

        const today = new Date().toISOString().split('T')[0];
        checkinInput.setAttribute('min', today);
        checkoutInput.setAttribute('min', today);

        checkinInput.addEventListener('change', calculateTotal);
        checkoutInput.addEventListener('change', calculateTotal);

        // PDF Generation Function
        function downloadReceipt() {
            const element = document.getElementById('pdf-receipt');
            element.style.display = 'block'; // Show temporarily for capture
            
            const opt = {
                margin:       0.5,
                filename:     'Xain_Hotel_Deluxe_Receipt.pdf',
                image:        { type: 'jpeg', quality: 0.98 },
                html2canvas:  { scale: 2 },
                jsPDF:        { unit: 'in', format: 'letter', orientation: 'portrait' }
            };

            html2pdf().set(opt).from(element).save().then(() => {
                element.style.display = 'none'; // Hide again after capture
            });
        }
    </script>
</body>
</html>
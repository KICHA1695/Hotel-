<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.Properties, jakarta.mail.*, jakarta.mail.internet.*" %>

<%
    String statusMessage = "";
    // Variables to capture data for the PDF receipt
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
            message.setSubject("URGENT: VIP Suite Reservation - " + rName);
            
            String content = "EXECUTIVE SUMMARY - NEW VIP BOOKING:\n\n" +
                            "Primary Guest: " + rName + "\n" +
                            "Contact Email: " + rEmail + "\n" +
                            "Suite Category: " + roomType.toUpperCase() + "\n" +
                            "Occupancy: " + rGuests + " Person(s)\n" +
                            "Timeline: " + rIn + " to " + rOut + "\n" +
                            "Total Pre-Auth: $" + rAmount + "\n" +
                            "VIP Requirements: " + (rReq == null || rReq.isEmpty() ? "Standard VIP Protocol" : rReq) + "\n\n" +
                            "Please ensure the suite is prepared according to Xain Hotel VIP standards.";
            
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
    <title>VIP Suite Reservation - Xain Hotel</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <script src="https://cdnjs.cloudflare.com/ajax/libs/html2pdf.js/0.10.1/html2pdf.bundle.min.js"></script>
    
    <style>
        body { font-family: 'Poppins', sans-serif; display: flex; flex-direction: column; min-height: 100vh; background-color: #f4f4f4; }
        main { flex: 1; }
        
        .reservation-section { padding: 40px 0; }
        .reservation-card { 
            background: white; 
            padding: 40px; 
            border-radius: 0; 
            box-shadow: 0 15px 40px rgba(0,0,0,0.1); 
            border-top: 5px solid #d4af37; 
        }
        .form-label { font-size: 0.8rem; font-weight: 700; color: #444; letter-spacing: 1px; }
        .form-control, .form-select { border-radius: 0; padding: 12px; border: 1px solid #ccc; }
        .form-control:focus { border-color: #d4af37; box-shadow: none; }
        
        .section-title { border-bottom: 2px solid #eee; padding-bottom: 10px; margin-bottom: 20px; font-weight: 700; color: #d4af37; }
        .btn-reserve { 
            background-color: #1a1a1a; 
            color: #d4af37; 
            border-radius: 0; 
            padding: 18px; 
            font-weight: 700; 
            width: 100%; 
            transition: 0.3s; 
            border: 2px solid #d4af37; 
            letter-spacing: 2px;
        }
        .btn-reserve:hover { background-color: #d4af37; color: #1a1a1a; }
        
        .brand-logo-simple { text-align: center; margin-bottom: 20px; font-size: 2.2rem; }
        .vip-badge { background: #d4af37; color: #fff; padding: 5px 15px; font-size: 0.7rem; vertical-align: middle; border-radius: 20px; }

        /* PDF Styles - Hidden from Browser View */
        #pdf-receipt { display: none; padding: 50px; background: white; color: #1a1a1a; }
        .pdf-header { border-bottom: 2px solid #d4af37; margin-bottom: 30px; padding-bottom: 10px; }
    </style>
</head>
<body>

    <main>
        <div class="container reservation-section">
            <div class="row justify-content-center">
                <div class="col-lg-10">
                    
                    <div class="brand-logo-simple">
                        <a href="index.jsp" class="text-decoration-none text-dark">
                            <span class="fw-bold" style="color: #d4af37;">Xain</span>Hotel
                        </a>
                    </div>

                    <% if ("SUCCESS".equals(statusMessage)) { %>
                        <div class="alert alert-success text-center mb-4" style="border-left: 5px solid #d4af37;">
                            <i class="bi bi-crown-fill me-2" style="color: #d4af37;"></i> VIP Reservation Confirmed. Our concierge will contact you shortly.
                            <br>
                            <button onclick="generateReceipt()" class="btn btn-dark btn-sm mt-3" style="border: 1px solid #d4af37; color: #d4af37;">
                                <i class="bi bi-file-earmark-pdf"></i> DOWNLOAD VIP RECEIPT
                            </button>
                        </div>

                        <div id="pdf-receipt">
                            <div class="pdf-header text-center">
                                <h1 style="color: #d4af37; letter-spacing: 4px; font-weight: 700;">XAIN HOTEL</h1>
                                <p style="text-transform: uppercase; font-size: 0.9rem;">VIP Suite Booking Confirmation</p>
                            </div>
                            <div class="mt-4">
                                <table class="table table-bordered">
                                    <tr><th style="background: #f9f9f9; width: 35%;">VIP Guest</th><td><%= rName %></td></tr>
                                    <tr><th style="background: #f9f9f9;">Email Address</th><td><%= rEmail %></td></tr>
                                    <tr><th style="background: #f9f9f9;">Room Type</th><td>VIP SUITE</td></tr>
                                    <tr><th style="background: #f9f9f9;">Stay Dates</th><td><%= rIn %> to <%= rOut %></td></tr>
                                    <tr><th style="background: #f9f9f9;">Occupancy</th><td><%= rGuests %> Person(s)</td></tr>
                                    <tr><th style="background: #f9f9f9;">Amount Pre-Authorized</th><td style="font-weight: bold; color: #d4af37;">$<%= rAmount %></td></tr>
                                    <tr><th style="background: #f9f9f9;">VIP Protocol</th><td><%= (rReq == null || rReq.isEmpty() ? "Standard VIP Protocol" : rReq) %></td></tr>
                                </table>
                            </div>
                            <div class="mt-5 text-center" style="font-size: 0.8rem; color: #666;">
                                <p>This document serves as formal confirmation of your luxury stay at Xain Hotel.</p>
                                <p>Confidentiality is our priority. | © 2026 Xain Hotel International</p>
                            </div>
                        </div>
                    <% } else if (statusMessage.startsWith("ERROR")) { %>
                        <div class="alert alert-danger text-center mb-4">
                            <i class="bi bi-exclamation-octagon-fill me-2"></i> System Error: <%= statusMessage %>
                        </div>
                    <% } %>

                    <div class="reservation-card">
                        <h2 class="text-center mb-2 fw-bold">VIP Suite Reservation <span class="vip-badge">EXCLUSIVE</span></h2>
                        <p class="text-center text-muted mb-4">Experience unparalleled luxury with our 24/7 personalized concierge service.</p>
                        
                        <form action="" method="post" id="reservationForm">
                            <h5 class="section-title"><i class="bi bi-crown me-2"></i>PREMIUM GUEST DETAILS</h5>
                            <div class="row g-3 mb-4">
                                <div class="col-md-6">
                                    <label class="form-label">FULL NAME</label>
                                    <input type="text" class="form-control" name="guestName" placeholder="Full Legal Name" required>
                                </div>
                                <div class="col-md-6">
                                    <label class="form-label">PRIVATE EMAIL</label>
                                    <input type="email" class="form-control" name="guestEmail" placeholder="email@vip.com" required>
                                </div>
                                
                                <input type="hidden" name="roomType" value="VIP Suite">
                                
                                <div class="col-md-6">
                                    <label class="form-label">ARRIVAL DATE</label>
                                    <input type="date" class="form-control" id="checkin" name="checkin" required>
                                </div>
                                <div class="col-md-6">
                                    <label class="form-label">DEPARTURE DATE</label>
                                    <input type="date" class="form-control" id="checkout" name="checkout" required>
                                </div>
                                
                                <div class="col-md-4">
                                    <label class="form-label">GUESTS</label>
                                    <select class="form-select" name="adults">
                                        <option value="1">1 Person</option>
                                        <option value="2" selected>2 People</option>
                                        <option value="4">Up to 4 People</option>
                                    </select>
                                </div>
                                <div class="col-md-8">
                                    <label class="form-label">VIP REQUIREMENTS</label>
                                    <input type="text" class="form-control" name="requests" placeholder="e.g. Private chef, Security, Limousine pickup">
                                </div>
                            </div>

                            <h5 class="section-title"><i class="bi bi-credit-card-2-front me-2"></i>BILLING & PAYMENT</h5>
                            <div class="row g-3 mb-4">
                                <div class="col-md-6">
                                    <label class="form-label">PAYMENT CHANNEL</label>
                                    <select class="form-select" name="paymentMethod" required>
                                        <option value="" selected disabled>Select Method</option>
                                        <option value="card">Platinum/Diamond Card</option>
                                        <option value="corporate">Corporate Billing</option>
                                        <option value="wire">Bank Wire Transfer</option>
                                    </select>
                                </div>
                                <div class="col-md-6">
                                    <label class="form-label">TOTAL PRE-AUTHORIZATION ($500/night)</label>
                                    <div class="input-group">
                                        <span class="input-group-text bg-white border-end-0" style="color: #d4af37;">$</span>
                                        <input type="text" class="form-control bg-light fw-bold border-start-0" id="totalAmount" name="amount" value="0.00" readonly>
                                    </div>
                                    <small id="nightCount" class="text-muted"></small>
                                </div>
                            </div>

                            <button type="submit" class="btn btn-reserve">CONFIRM VIP BOOKING</button>
                        </form>
                    </div>
                    
                    <div class="text-center mt-4">
                        <p class="text-muted small">© 2026 Xain Hotel. Confidential & Secure Booking.</p>
                    </div>
                </div>
            </div>
        </div>
    </main>

    <script>
        const ratePerNight = 500; 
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
                nightText.innerText = nights + " night(s) in VIP Suite";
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
        function generateReceipt() {
            const element = document.getElementById('pdf-receipt');
            element.style.display = 'block'; // Temporarily show for capture

            const opt = {
                margin:       0.5,
                filename:     'Xain_VIP_Confirmation.pdf',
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
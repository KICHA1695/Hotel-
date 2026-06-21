<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.Properties, jakarta.mail.*, jakarta.mail.internet.*" %>

<%
    String statusMessage = "";
    // Temporary variables to hold data for the PDF receipt
    String pName="", pEmail="", pIn="", pOut="", pAmount="", pGuests="", pReq="";

    if ("POST".equalsIgnoreCase(request.getMethod())) {
        // 1. Capture Form Data
        pName = request.getParameter("guestName");
        pEmail = request.getParameter("guestEmail");
        String roomType = request.getParameter("roomType");
        pIn = request.getParameter("checkin");
        pOut = request.getParameter("checkout");
        pAmount = request.getParameter("amount");
        pGuests = request.getParameter("adults");
        pReq = request.getParameter("requests");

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
            message.setSubject("New Twin Room Reservation: " + pName);
            
            String content = "New Booking Details Received for Twin Room:\n\n" +
                            "Guest Name: " + pName + "\n" +
                            "Guest Email: " + pEmail + "\n" +
                            "Total Guests: " + pGuests + "\n" +
                            "Check-in: " + pIn + "\n" +
                            "Check-out: " + pOut + "\n" +
                            "Total Amount: $" + pAmount + "\n" +
                            "Special Requests: " + (pReq == null || pReq.isEmpty() ? "None" : pReq) + "\n\n" +
                            "This email was sent via Xain Hotel Reservation System.";
            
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
    <title>Twin Room Reservation - Xain Hotel</title>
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
        
        /* Styles for the PDF template (Hidden from UI) */
        #pdfReceipt { display: none; padding: 40px; color: #333; }
        .receipt-header { border-bottom: 2px solid #c02424; margin-bottom: 30px; }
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
                            <i class="bi bi-check-circle-fill me-2"></i> Booking Complete! Confirmation email sent to Management.
                            <br>
                            <button onclick="generatePDF()" class="btn btn-dark btn-sm mt-3">
                                <i class="bi bi-file-earmark-pdf me-1"></i> DOWNLOAD RECEIPT (PDF)
                            </button>
                        </div>

                        <div id="pdfReceipt">
                            <div class="receipt-header">
                                <h1 style="color: #c02424; margin: 0;">XAIN HOTEL</h1>
                                <p style="text-transform: uppercase; letter-spacing: 2px;">Official Booking Receipt</p>
                            </div>
                            <table class="table table-bordered">
                                <tr><th width="30%">Guest Name</th><td><%= pName %></td></tr>
                                <tr><th>Guest Email</th><td><%= pEmail %></td></tr>
                                <tr><th>Room Type</th><td>Twin Room</td></tr>
                                <tr><th>Stay Period</th><td><%= pIn %> to <%= pOut %></td></tr>
                                <tr><th>Total Guests</th><td><%= pGuests %></td></tr>
                                <tr><th>Total Paid</th><td style="font-weight: bold; color: #c02424;">$<%= pAmount %></td></tr>
                                <tr><th>Special Requests</th><td><%= (pReq == null || pReq.isEmpty() ? "None" : pReq) %></td></tr>
                            </table>
                            <div style="margin-top: 50px; font-size: 0.8rem; color: #666; text-align: center;">
                                <p>Thank you for choosing Xain Hotel. Please present this PDF at the reception during check-in.</p>
                                <p>© 2026 Xain Hotel Management</p>
                            </div>
                        </div>

                    <% } else if (statusMessage.startsWith("ERROR")) { %>
                        <div class="alert alert-danger text-center mb-4">
                            <i class="bi bi-exclamation-triangle-fill me-2"></i> <%= statusMessage %>
                        </div>
                    <% } %>

                    <div class="reservation-card">
                        <h2 class="text-center mb-2 fw-bold">Twin Room Reservation</h2>
                        <p class="text-center text-muted mb-4 small"><i class="bi bi-info-circle me-1"></i> Perfect for friends or colleagues. Features two separate beds.</p>
                        
                        <form action="" method="post" id="reservationForm">
                            <h5 class="section-title text-danger"><i class="bi bi-calendar-check me-2"></i>GUEST & STAY DETAILS</h5>
                            <div class="row g-3 mb-4">
                                <div class="col-md-6">
                                    <label class="form-label">FULL NAME</label>
                                    <input type="text" class="form-control" name="guestName" placeholder="Enter your name" required>
                                </div>
                                <div class="col-md-6">
                                    <label class="form-label">EMAIL ADDRESS</label>
                                    <input type="email" class="form-control" name="guestEmail" placeholder="email@example.com" required>
                                </div>
                                
                                <input type="hidden" name="roomType" value="Twin Room">
                                
                                <div class="col-md-6">
                                    <label class="form-label">CHECK-IN DATE</label>
                                    <input type="date" class="form-control" id="checkin" name="checkin" required>
                                </div>
                                <div class="col-md-6">
                                    <label class="form-label">CHECK-OUT DATE</label>
                                    <input type="date" class="form-control" id="checkout" name="checkout" required>
                                </div>
                                
                                <div class="col-md-4">
                                    <label class="form-label">GUESTS (ADULTS)</label>
                                    <select class="form-select" name="adults">
                                        <option value="1">1 Person</option>
                                        <option value="2" selected>2 People</option>
                                    </select>
                                </div>
                                <div class="col-md-8">
                                    <label class="form-label">SPECIAL REQUESTS</label>
                                    <input type="text" class="form-control" name="requests" placeholder="e.g. High floor, non-smoking">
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
                                    </select>
                                </div>
                                <div class="col-md-6">
                                    <label class="form-label">TOTAL AMOUNT ($180/night)</label>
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
                        <p class="text-muted small">© 2026 Xain Hotel. Secure Checkout.</p>
                    </div>
                </div>
            </div>
        </div>
    </main>

    <script>
        const ratePerNight = 180; 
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
                nightText.innerText = nights + " night(s) selected";
            } else {
                amountInput.value = "0.00";
                nightText.innerText = "";
            }
        }

        checkinInput.addEventListener('change', calculateTotal);
        checkoutInput.addEventListener('change', calculateTotal);
        
        const today = new Date().toISOString().split('T')[0];
        checkinInput.setAttribute('min', today);
        checkoutInput.setAttribute('min', today);

        // PDF Generation Function
        function generatePDF() {
            const element = document.getElementById('pdfReceipt');
            element.style.display = 'block'; // Temporarily show for capture

            const options = {
                margin:       0.5,
                filename:     'Xain_Hotel_Receipt.pdf',
                image:        { type: 'jpeg', quality: 0.98 },
                html2canvas:  { scale: 2 },
                jsPDF:        { unit: 'in', format: 'letter', orientation: 'portrait' }
            };

            html2pdf().set(options).from(element).save().then(() => {
                element.style.display = 'none'; // Hide again after generation
            });
        }
    </script>
</body>
</html>
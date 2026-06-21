<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*, jakarta.mail.*, jakarta.mail.internet.*" %>
<%
    // Handle Form Submission
    String statusMessage = "";
    if ("POST".equalsIgnoreCase(request.getMethod())) {
        String userNameInput = request.getParameter("name");
        String userEmailInput = request.getParameter("email");
        String userPhoneInput = request.getParameter("phone");
        String userMessageInput = request.getParameter("message");

        // --- HOTEL MANAGEMENT EMAIL CONFIGURATION ---
        final String hotelEmail = "krishnav1695@gmail.com"; // Management Email
        final String hotelPassword = "dmhr qokx pskk wlsx"; // Your 16-char App Password
        
        Properties props = new Properties();
        props.put("mail.smtp.host", "smtp.gmail.com");
        props.put("mail.smtp.port", "587");
        props.put("mail.smtp.auth", "true");
        props.put("mail.smtp.starttls.enable", "true");

        Session mailSession = Session.getInstance(props, new Authenticator() {
            @Override
            protected PasswordAuthentication getPasswordAuthentication() {
                return new PasswordAuthentication(hotelEmail, hotelPassword);
            }
        });

        try {
            Message message = new MimeMessage(mailSession);
            message.setFrom(new InternetAddress(hotelEmail));
            message.setRecipients(Message.RecipientType.TO, InternetAddress.parse(hotelEmail));
            message.setSubject("New Contact Inquiry - Xain Hotel");
            
            String emailContent = "You have a new inquiry:\n\n" +
                                 "Name: " + userNameInput + "\n" +
                                 "Email: " + userEmailInput + "\n" +
                                 "Phone: " + userPhoneInput + "\n" +
                                 "Message: " + userMessageInput;
            
            message.setText(emailContent);
            Transport.send(message);
            statusMessage = "<div class='alert alert-success'>Thank you! Your message has been sent to management.</div>";
        } catch (Exception e) {
            statusMessage = "<div class='alert alert-danger'>Error: " + e.getMessage() + "</div>";
            e.printStackTrace();
        }
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Contact Us - Xain Hotel</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600&display=swap" rel="stylesheet">
    
    <style>
        body { font-family: 'Poppins', sans-serif; display: flex; flex-direction: column; min-height: 100vh; }
        
        /* Navbar Styling */
        .navbar { z-index: 1030; } 
        .navbar-brand img { height: 40px; }
        .nav-link { color: #333 !important; font-weight: 500; margin: 0 10px; transition: color 0.3s; }
        .nav-link:hover { color: #c02424 !important; }
        
        .btn-signin { 
            color: #333; 
            text-decoration: none; 
            font-weight: bold; 
            font-size: 0.85rem; 
            transition: 0.3s; 
            padding: 5px 10px;
        }
        .btn-signin:hover { color: #c02424; }

        .btn-book { 
            background-color: #c02424; 
            color: white; 
            padding: 12px 25px; 
            border-radius: 0; 
            border: 1px solid #c02424;
            transition: all 0.3s ease;
            text-decoration: none;
            display: inline-block;
        }
        .btn-book:hover { 
            background-color: transparent; 
            color: #c02424; 
        }

        .map-container { width: 100%; height: 400px; background-color: #eee; }
        .contact-info-row { padding: 60px 0; border-bottom: 1px solid #eee; }
        .info-card { text-align: center; border-right: 1px solid #eee; }
        .info-card:last-child { border-right: none; }
        .info-label { text-transform: uppercase; font-size: 0.75rem; letter-spacing: 2px; color: #888; font-weight: 600; margin-bottom: 10px; }
        .info-value { font-size: 1.5rem; }

        .contact-form { max-width: 600px; margin: 0 auto 60px; padding: 30px; background: #fff; box-shadow: 0 0 20px rgba(0,0,0,0.05); }
        .form-control:focus { border-color: #c02424; box-shadow: none; }
        .btn-submit { background-color: #c02424; color: white; border: none; padding: 12px 30px; font-weight: 600; transition: 0.3s; width: 100%; }
        .btn-submit:hover { background-color: #a01e1e; }

        footer {
            background-color: #1a1a1a;
            color: #ffffff;
            padding: 60px 0 20px;
            margin-top: auto;
        }
        .footer-logo { font-size: 1.5rem; font-weight: bold; margin-bottom: 20px; }
        .footer-link { color: #bbb; text-decoration: none; transition: 0.3s; display: block; margin-bottom: 10px; }
        .footer-link:hover { color: #c02424; padding-left: 5px; }
        .social-icons a { 
            color: white; 
            font-size: 1.2rem; 
            margin-right: 15px; 
            transition: 0.3s; 
        }
        .social-icons a:hover { color: #c02424; }
        .copyright { border-top: 1px solid #333; margin-top: 40px; padding-top: 20px; color: #777; font-size: 0.9rem; }

        @media (min-width: 320px) and (max-width: 768.98px) {
            .mobile-top-row { display: flex; width: 100%; justify-content: space-between; align-items: center; margin-bottom: 5px; }
            .mobile-bottom-row { display: flex; width: 100%; justify-content: center; padding-bottom: 5px; }
            .navbar-brand { position: absolute; left: 50%; transform: translateX(-50%); margin: 0 !important; }
            .desktop-actions { display: none !important; }
            .info-card { border-right: none; border-bottom: 1px solid #eee; padding-bottom: 20px; margin-bottom: 20px; }
            footer { text-align: center; }
        }

        @media (min-width: 769px) and (max-width: 1024.98px) {
            .navbar-toggler { display: block !important; border: none; }
            .desktop-actions { display: flex !important; align-items: center; gap: 10px; margin-left: auto; }
        }

        @media (max-width: 1024.98px) {
            .navbar-collapse { position: fixed; top: 0; right: -100%; height: 100vh; width: 280px; background: white; z-index: 1050; transition: 0.4s ease-in-out; padding: 70px 25px; box-shadow: -5px 0 20px rgba(0,0,0,0.2); display: block !important; }
            .navbar-collapse.show { right: 0; }
        }
    </style>
</head>
<body>

    <nav class="navbar sticky-top navbar-expand-lg navbar-light bg-white border-bottom p-2">
        <div class="container-fluid">
            <div class="mobile-top-row d-lg-none">
                <a href="customerlogin.jsp" class="btn-signin d-md-none">SIGN IN</a>
                <a class="navbar-brand" href="index.jsp"><span class="fw-bold text-danger">Xain</span>Hotel</a>
                <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                    <span class="navbar-toggler-icon"></span>
                </button>
            </div>
            <div class="mobile-bottom-row d-md-none">
                <a href="booknow.jsp" class="btn btn-book">Book Now</a>
            </div>

            <a class="navbar-brand d-none d-md-block" href="index.jsp">
                <span class="fw-bold text-danger">Xain</span>Hotel
            </a>
            
            <div class="collapse navbar-collapse justify-content-center" id="navbarNav">
                <button type="button" class="btn-close d-lg-none position-absolute top-0 end-0 m-3" data-bs-toggle="collapse" data-bs-target="#navbarNav"></button>
                <ul class="navbar-nav">
                    <li class="nav-item"><a class="nav-link" href="index.jsp">Home</a></li>
                    <li class="nav-item"><a class="nav-link" href="about.jsp">About Us</a></li>
                    <li class="nav-item"><a class="nav-link active" href="contact.jsp">Contact Us</a></li>
                    <li class="nav-item"><a class="nav-link" href="gallery.jsp">Gallery</a></li>
                </ul>
            </div>

            <div class="desktop-actions d-none d-md-flex align-items-center ms-auto">
                <a href="customerlogin.jsp" class="btn-signin me-3">SIGN IN</a>
                <a href="booknow.jsp" class="btn btn-book me-2">Book Now</a>
                <button class="navbar-toggler d-lg-none" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                    <span class="navbar-toggler-icon"></span>
                </button>
            </div>
        </div>
    </nav>

    <main>
        <div class="map-container">
            <iframe src="https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d158858.4733984715!2d-0.241681509172671!3d51.528771840871144!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x47d8a00baf21de75%3A0x52963a5addd52a99!2sLondon%2C%20UK!5e0!3m2!1sen!2sus!4v1700000000000!5m2!1sen!2sus" width="100%" height="400" style="border:0;" allowfullscreen="" loading="lazy"></iframe>
        </div>

        <div class="container">
            <div class="row contact-info-row">
                <div class="col-md-4 info-card">
                    <div class="info-label">Message Us</div>
                    <div class="info-value">Start a chat!</div>
                </div>
                <div class="col-md-4 info-card">
                    <div class="info-label">Mobile</div>
                    <div class="info-value">01840998765</div>
                </div>
                <div class="col-md-4 info-card">
                    <div class="info-label">Email</div>
                    <div class="info-value">info@demo.com</div>
                </div>
            </div>
            
            <div class="py-5 text-center">
                <h2 class="fw-bold mb-4">Let us hear from you directly!</h2>
                
                <%= statusMessage %>

                <div class="contact-form text-start">
                    <form action="contact.jsp" method="POST">
                        <div class="mb-3">
                            <label class="form-label fw-bold">Full Name</label>
                            <input type="text" name="name" class="form-control" placeholder="John Doe" required>
                        </div>
                        <div class="mb-3">
                            <label class="form-label fw-bold">Email Address</label>
                            <input type="email" name="email" class="form-control" placeholder="example@mail.com" required>
                        </div>
                        <div class="mb-3">
                            <label class="form-label fw-bold">Mobile Number</label>
                            <input type="tel" name="phone" class="form-control" placeholder="01XXXXXXXXX" required>
                        </div>
                        <div class="mb-3">
                            <label class="form-label fw-bold">Message</label>
                            <textarea name="message" class="form-control" rows="3" placeholder="How can we help you?"></textarea>
                        </div>
                        <button type="submit" class="btn-submit">Submit Inquiry</button>
                    </form>
                </div>
            </div>
        </div>
    </main>

    <footer>
        <div class="container">
            <div class="row">
                <div class="col-lg-4 mb-4">
                    <div class="footer-logo"><span class="text-danger">Xain</span>Hotel</div>
                    <p style="color: #bbb;">Experience luxury at its finest. Our hotel offers world-class amenities and unparalleled comfort for your perfect getaway.</p>
                    <div class="social-icons mt-3">
                        <a href="#"><i class="bi bi-facebook"></i></a>
                        <a href="#"><i class="bi bi-instagram"></i></a>
                        <a href="#"><i class="bi bi-twitter-x"></i></a>
                        <a href="#"><i class="bi bi-linkedin"></i></a>
                    </div>
                </div>
                <div class="col-lg-2 col-md-6 mb-4">
                    <h5 class="mb-4 fw-bold">Quick Links</h5>
                    <a href="index.jsp" class="footer-link">Home</a>
                    <a href="about.jsp" class="footer-link">About Us</a>
                    <a href="gallery.jsp" class="footer-link">Gallery</a>
                    <a href="contact.jsp" class="footer-link">Contact Us</a>
                </div>
                <div class="col-lg-2 col-md-6 mb-4">
                    <h5 class="mb-4 fw-bold">Our Services</h5>
                    <a href="#" class="footer-link">Accommodation</a>
                    <a href="#" class="footer-link">Dining</a>
                    <a href="#" class="footer-link">Spa & Wellness</a>
                    <a href="#" class="footer-link">Events</a>
                </div>
                <div class="col-lg-4 mb-4">
                    <h5 class="mb-4 fw-bold">Contact Info</h5>
                    <p style="color: #bbb;"><i class="bi bi-geo-alt-fill text-danger me-2"></i> 123 Luxury Ave, Ocean View, CA 90210</p>
                    <p style="color: #bbb;"><i class="bi bi-telephone-fill text-danger me-2"></i> +1 (555) 123-4567</p>
                    <p style="color: #bbb;"><i class="bi bi-envelope-fill text-danger me-2"></i> contact@xainhotel.com</p>
                </div>
            </div>
            <div class="row copyright">
                <div class="col-md-12 text-center">
                    <p>© 2026 Xain Hotel. All rights reserved.</p>
                </div>
            </div>
        </div>
    </footer>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
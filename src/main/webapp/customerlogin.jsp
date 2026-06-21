<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login - Xain Hotel</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    
    <style>
        body { font-family: 'Poppins', sans-serif; display: flex; flex-direction: column; min-height: 100vh; background-color: #f8f9fa; }
        main { flex: 1; }
        
        /* Navbar Styling */
        .navbar { z-index: 1030; }
        .navbar-brand img { height: 40px; }
        .nav-link { color: #333 !important; font-weight: 500; margin: 0 10px; transition: color 0.3s; }
        .nav-link:hover { color: #c02424 !important; }
        
        .btn-book { 
            background-color: #c02424; 
            color: white; 
            padding: 12px 25px; 
            border-radius: 0; 
            border: 1px solid #c02424; 
            transition: all 0.3s ease;
            text-decoration: none;
            display: inline-block;
            font-weight: bold;
        }
        .btn-book:hover { 
            background-color: transparent; 
            color: #c02424; 
        }

        /* Login Card Styling */
        .login-section { display: flex; align-items: center; justify-content: center; padding: 80px 0; }
        .login-card { background: white; padding: 40px; border-radius: 0; box-shadow: 0 10px 30px rgba(0,0,0,0.05); border-top: 5px solid #c02424; width: 100%; max-width: 400px; }
        .login-card h2 { font-weight: 700; margin-bottom: 25px; text-align: center; }
        .form-control { border-radius: 0; padding: 12px; border: 1px solid #ddd; }
        .form-control:focus { border-color: #c02424; box-shadow: none; }
        .btn-login { background-color: #1a1a1a; color: white; border-radius: 0; padding: 12px; font-weight: 600; width: 100%; transition: 0.3s; border: none; }
        .btn-login:hover { background-color: #c02424; }
        .error-msg { color: #c02424; background: #fff5f5; padding: 10px; text-align: center; font-size: 0.9rem; margin-bottom: 15px; border-left: 3px solid #c02424; }
        
        /* Footer Styling */
        footer { background-color: #1a1a1a; color: #ffffff; padding: 60px 0 20px; margin-top: 60px; }
        .footer-logo { font-size: 1.5rem; font-weight: bold; margin-bottom: 20px; }
        .footer-link { color: #bbb; text-decoration: none; display: block; margin-bottom: 10px; transition: 0.3s; }
        .footer-link:hover { color: #c02424; padding-left: 5px; }
        .social-icons a { color: white; font-size: 1.2rem; margin-right: 15px; }
        .copyright { border-top: 1px solid #333; margin-top: 40px; padding-top: 20px; color: #777; font-size: 0.9rem; }

        /* Navigation Media Queries */
        @media (min-width: 320px) and (max-width: 768.98px) {
            .mobile-top-row { display: flex; width: 100%; justify-content: space-between; align-items: center; margin-bottom: 5px; }
            .mobile-bottom-row { display: flex; width: 100%; justify-content: center; padding-bottom: 5px; }
            .navbar-brand { position: absolute; left: 50%; transform: translateX(-50%); margin: 0 !important; }
            .mobile-bottom-row .btn-book { padding: 6px 18px; font-size: 0.8rem; width: auto; }
            .desktop-actions { display: none !important; }
            .login-section { padding: 40px 15px; }
        }

        @media (min-width: 769px) and (max-width: 1024.98px) {
            .mobile-top-row, .mobile-bottom-row { display: none !important; }
            .navbar-toggler { display: block !important; border: none; }
            .desktop-actions { display: flex !important; align-items: center; gap: 10px; margin-left: auto; }
            .btn-book { padding: 8px 18px; font-size: 0.85rem; }
        }

        @media (max-width: 1024.98px) {
            .navbar-collapse {
                position: fixed; top: 0; right: -100%; height: 100vh; width: 280px;
                background: white; z-index: 1050; transition: 0.4s ease-in-out;
                padding: 70px 25px; box-shadow: -5px 0 20px rgba(0,0,0,0.2); display: block !important; 
            }
            .navbar-collapse.show { right: 0; }
            .navbar-nav { flex-direction: column; text-align: left; }
            .nav-item { margin-bottom: 12px; border-bottom: 1px solid #eee; padding-bottom: 8px; }
        }

        @media (min-width: 1025px) {
            .mobile-top-row, .mobile-bottom-row { display: none !important; }
            .navbar-toggler, .btn-close { display: none; }
            .navbar-collapse { position: static; height: auto; width: auto; background: transparent; box-shadow: none; padding: 0; display: flex !important; }
        }
    </style>
</head>
<body>

    <nav class="navbar sticky-top navbar-expand-lg navbar-light bg-white border-bottom p-2">
        <div class="container-fluid">
            
            <div class="mobile-top-row d-lg-none">
                <div style="width: 60px;"></div> <a class="navbar-brand" href="index.jsp">
                    <span class="fw-bold text-danger">Xain</span>Hotel
                </a>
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
                    <li class="nav-item"><a class="nav-link" href="contact.jsp">Contact Us</a></li>
                    <li class="nav-item"><a class="nav-link" href="gallery.jsp">Gallery</a></li>
                </ul>
            </div>

            <div class="desktop-actions d-none d-md-flex align-items-center ms-auto">
                <a href="booknow.jsp" class="btn btn-book me-2">Book Now</a>
                <button class="navbar-toggler d-lg-none" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                    <span class="navbar-toggler-icon"></span>
                </button>
            </div>
        </div>
    </nav>

    <main>
        <div class="login-section">
            <div class="login-card">
                <h2>Welcome!</h2>
                
                <% 
                    String error = (String) request.getAttribute("errorMessage");
                    if (error != null) { 
                %>
                    <div class="error-msg">
                        <i class="bi bi-exclamation-circle-fill me-2"></i>
                        <%= error %>
                    </div>
                <% } %>

                <form action="LoginServlet" method="post">
                    <div class="mb-3">
                        <label class="form-label small fw-bold">EMAIL ADDRESS</label>
                        <input type="email" class="form-control" name="email" placeholder="email@example.com" required>
                    </div>
                    <div class="mb-4">
                        <label class="form-label small fw-bold">PASSWORD</label>
                        <input type="password" class="form-control" name="password" placeholder="••••••••" required>
                    </div>
                    <button type="submit" class="btn btn-login">SIGN IN</button>
                    
                    <div class="text-center mt-3">
                        <a href="#" class="text-decoration-none small text-muted">Forgot password?</a>
                    </div>
                </form>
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
                    <a href="contact.jsp" class="footer-link">Contact Us</a>
                    <a href="gallery.jsp" class="footer-link">Gallery</a>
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
                <div class="col text-center">
                    <p>© 2026 Xain Hotel. All rights reserved.</p>
                </div>
            </div>
        </div>
    </footer>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
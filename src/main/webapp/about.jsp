<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>About Us - Xain Hotel</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600;700&display=swap" rel="stylesheet">
    
    <style>
        body { font-family: 'Poppins', sans-serif; display: flex; flex-direction: column; min-height: 100vh; }
        
        /* Navbar Styling (Desktop/Laptop Default) */
        .navbar { z-index: 1030; } 
        .navbar-brand img { height: 40px; }
        .nav-link { color: #333 !important; font-weight: 500; margin: 0 10px; transition: color 0.3s; }
        .nav-link:hover { color: #c02424 !important; }
        
        /* Sign In Hover Effect */
        .btn-signin { 
            color: #333; 
            text-decoration: none; 
            font-weight: bold; 
            font-size: 0.85rem; 
            transition: 0.3s; 
            padding: 5px 10px;
        }
        .btn-signin:hover { color: #c02424; }

        /* Book Now Hover Effect */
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

        /* About Page Specific Styling */
        .about-header { padding: 80px 0 50px; text-align: center; }
        .about-header h1 { font-weight: 700; font-size: 3.5rem; margin-bottom: 20px; }
        .about-header p { color: #888; max-width: 600px; margin: 0 auto; line-height: 1.6; }
        .img-box { width: 100%; border-radius: 12px; object-fit: cover; margin-bottom: 20px; }

        /* Footer Styling */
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

        /* ----------------------------------------------------------- */
        /* MOBILE MEDIA QUERY (320px to 768px) */
        /* ----------------------------------------------------------- */
        @media (min-width: 320px) and (max-width: 768.98px) {
            .mobile-top-row {
                display: flex;
                width: 100%;
                justify-content: space-between;
                align-items: center;
                margin-bottom: 5px;
            }
            .mobile-bottom-row {
                display: flex;
                width: 100%;
                justify-content: center;
                padding-bottom: 5px;
            }
            .navbar-brand {
                position: absolute;
                left: 50%;
                transform: translateX(-50%);
                margin: 0 !important;
            }
            .mobile-bottom-row .btn-book {
                padding: 6px 18px;
                font-size: 0.8rem;
                width: auto;
            }
            .desktop-actions { display: none !important; }
            
            /* Page Adjustments */
            .about-header h1 { font-size: 2.2rem; }
            .img-box { height: auto !important; }
            footer { text-align: center; }
        }

        /* ----------------------------------------------------------- */
        /* TABLET MEDIA QUERY (769px to 1024px) */
        /* ----------------------------------------------------------- */
        @media (min-width: 769px) and (max-width: 1024.98px) {
            .mobile-top-row, .mobile-bottom-row { display: none !important; }
            .navbar-toggler { display: block !important; border: none; }
            .desktop-actions { 
                display: flex !important; 
                align-items: center; 
                gap: 10px;
                margin-left: auto;
            }
            .btn-book { padding: 8px 18px; font-size: 0.85rem; }
        }

        /* Common Drawer Styling for Mobile & Tablet */
        @media (max-width: 1024.98px) {
            .navbar-collapse {
                position: fixed;
                top: 0;
                right: -100%; 
                height: 100vh;
                width: 280px;
                background: white;
                z-index: 1050;
                transition: 0.4s ease-in-out;
                padding: 70px 25px;
                box-shadow: -5px 0 20px rgba(0,0,0,0.2);
                display: block !important; 
            }
            .navbar-collapse.show { right: 0; }
            .navbar-nav { flex-direction: column; text-align: left; }
            .nav-item { margin-bottom: 12px; border-bottom: 1px solid #eee; padding-bottom: 8px; }
            .navbar-toggler:focus { box-shadow: none; }
        }

        /* ----------------------------------------------------------- */
        /* LAPTOP & DESKTOP MEDIA QUERY (1025px and Up) */
        /* ----------------------------------------------------------- */
        @media (min-width: 1025px) {
            .mobile-top-row, .mobile-bottom-row { display: none !important; }
            .navbar-toggler, .btn-close { display: none; }
            .navbar-collapse { 
                position: static; 
                height: auto; 
                width: auto; 
                background: transparent; 
                box-shadow: none; 
                padding: 0; 
                display: flex !important;
            }
        }
    </style>
</head>
<body>

    <nav class="navbar sticky-top navbar-expand-lg navbar-light bg-white border-bottom p-2">
        <div class="container-fluid">
            
            <div class="mobile-top-row d-lg-none">
                <a href="customerlogin.jsp" class="btn-signin d-md-none">SIGN IN</a>
                <a class="navbar-brand" href="index.jsp">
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
                    <li class="nav-item"><a class="nav-link active" href="about.jsp">About Us</a></li>
                    <li class="nav-item"><a class="nav-link" href="contact.jsp">Contact Us</a></li>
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
        <div class="container about-header">
            <h1>Small team. Big hearts.</h1>
            <p>Our focus is always on finding the best people to work with. Our bar is high, and you look ready to take on the challenge.</p>
        </div>

        <div class="container mb-5">
            <div class="row g-3">
                <div class="col-md-4"><img src="https://images.unsplash.com/photo-1542314831-068cd1dbfeeb?w=600" class="img-box" style="height: 600px;"></div>
                <div class="col-md-4">
                    <img src="https://images.unsplash.com/photo-1520250497591-112f2f40a3f4?w=600" class="img-box" style="height: 290px;">
                    <img src="https://images.unsplash.com/photo-1571896349842-33c89424de2d?w=600" class="img-box" style="height: 290px;">
                </div>
                <div class="col-md-4">
                    <img src="https://images.unsplash.com/photo-1445019980597-93fa8acb246c?w=600" class="img-box" style="height: 200px;">
                    <img src="https://images.unsplash.com/photo-1566073771259-6a8506099945?w=600" class="img-box" style="height: 380px;">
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
                    <p>&copy; 2026 Xain Hotel. All rights reserved.</p>
                </div>
            </div>
        </div>
    </footer>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
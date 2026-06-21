<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Rooms - Xain Hotel</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    
    <style>
        body { font-family: 'Poppins', sans-serif; background-color: #f4f4f4; display: flex; flex-direction: column; min-height: 100vh; }
        main { flex: 1; }
        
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

        /* Booking Bar Styling */
        .booking-bar { background: white; padding: 30px; box-shadow: 0 5px 15px rgba(0,0,0,0.05); margin-top: -40px; position: relative; z-index: 10; border-radius: 4px; }
        .booking-label { font-size: 0.75rem; font-weight: 700; color: #333; text-transform: uppercase; margin-bottom: 5px; }
        .booking-input { border: none; font-weight: 600; color: #555; width: 100%; }
        .check-availability-btn { background-color: #c02424; color: white; border: none; width: 100%; height: 100%; padding: 20px; font-weight: 600; transition: 0.3s; }
        .check-availability-btn:hover { background-color: #a01e1e; }

        /* Room Card Styling */
        .room-card { background: white; margin-bottom: 30px; border: none; border-radius: 0; box-shadow: 0 2px 10px rgba(0,0,0,0.05); overflow: hidden; }
        .room-img { height: 100%; min-height: 250px; object-fit: cover; width: 100%; }
        .room-content { padding: 25px; }
        .room-title { font-size: 1.5rem; font-weight: 700; margin-bottom: 5px; }
        .room-description { color: #777; font-size: 0.9rem; margin-bottom: 15px; }
        .room-meta { font-size: 0.9rem; color: #555; margin-bottom: 5px; }
        .price-tag { color: #c02424; font-size: 1.6rem; font-weight: 700; text-align: right; }
        .price-sub { font-size: 0.8rem; color: #777; font-weight: 400; }
        .btn-select { background-color: #c02424; color: white; border-radius: 5px; padding: 8px 25px; border: none; font-weight: 500; text-decoration: none; display: inline-block; }
        .btn-select:hover { background-color: #a01e1e; color: white; }
        .stars { color: #ffc107; font-size: 0.85rem; margin-bottom: 10px; }

        /* Footer Styling */
        footer { background-color: #1a1a1a; color: #ffffff; padding: 60px 0 20px; margin-top: 60px; }
        .footer-logo { font-size: 1.5rem; font-weight: bold; margin-bottom: 20px; }
        .footer-link { color: #bbb; text-decoration: none; display: block; margin-bottom: 10px; transition: 0.3s; }
        .footer-link:hover { color: #c02424; padding-left: 5px; }
        .social-icons a { color: white; font-size: 1.2rem; margin-right: 15px; }
        .copyright { border-top: 1px solid #333; margin-top: 40px; padding-top: 20px; color: #777; font-size: 0.9rem; }

        /* MEDIA QUERIES FOR NAVIGATION */
        @media (min-width: 320px) and (max-width: 768.98px) {
            .mobile-top-row { display: flex; width: 100%; justify-content: space-between; align-items: center; margin-bottom: 5px; }
            .navbar-brand { position: absolute; left: 50%; transform: translateX(-50%); margin: 0 !important; }
            .desktop-actions { display: none !important; }
            .booking-bar { margin-top: 20px; padding: 15px; }
            .border-end { border-end: none !important; border-bottom: 1px solid #eee; padding-bottom: 10px; margin-bottom: 10px; }
            .price-tag { text-align: left; margin-top: 15px; }
        }

        @media (min-width: 769px) and (max-width: 1024.98px) {
            .mobile-top-row { display: none !important; }
            .navbar-toggler { display: block !important; border: none; }
            .desktop-actions { display: flex !important; align-items: center; gap: 10px; margin-left: auto; }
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
            .mobile-top-row { display: none !important; }
            .navbar-toggler, .btn-close { display: none; }
            .navbar-collapse { position: static; height: auto; width: auto; background: transparent; box-shadow: none; padding: 0; display: flex !important; }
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
                <a href="customerlogin.jsp" class="btn-signin me-3">SIGN IN</a>
                <button class="navbar-toggler d-lg-none" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                    <span class="navbar-toggler-icon"></span>
                </button>
            </div>
        </div>
    </nav>

    <main>
        <div style="height: 100px; background-color: #f4f4f4;" class="d-none d-md-block"></div>

        <div class="container">
            <div class="booking-bar mb-5">
                <div class="row align-items-center">
                    <div class="col-md-3 border-end">
                        <div class="booking-label">Check In <i class="bi bi-calendar3"></i></div>
                        <input type="text" class="booking-input" value="2026-01-15">
                    </div>
                    <div class="col-md-3 border-end">
                        <div class="booking-label">Check Out <i class="bi bi-calendar3"></i></div>
                        <input type="text" class="booking-input" value="2026-01-16">
                    </div>
                    <div class="col-md-2 border-end">
                        <div class="booking-label">Adults</div>
                        <div class="d-flex align-items-center">
                            <button class="btn btn-sm text-danger fw-bold" onclick="updateCount('adults', -1)">-</button>
                            <span id="adults-count" class="mx-3 fw-bold">2</span>
                            <button class="btn btn-sm text-danger fw-bold" onclick="updateCount('adults', 1)">+</button>
                        </div>
                    </div>
                    <div class="col-md-2 border-end">
                        <div class="booking-label">Children</div>
                        <div class="d-flex align-items-center">
                            <button class="btn btn-sm text-danger fw-bold" onclick="updateCount('children', -1)">-</button>
                            <span id="children-count" class="mx-3 fw-bold">1</span>
                            <button class="btn btn-sm text-danger fw-bold" onclick="updateCount('children', 1)">+</button>
                        </div>
                    </div>
                    <div class="col-md-2 p-0">
                        <button class="check-availability-btn">
                            <small class="d-none d-lg-inline">Need Help? 01840998765</small><br>
                            Check Availability
                        </button>
                    </div>
                </div>
            </div>

            <div class="room-list">
                <div class="card room-card">
                    <div class="row g-0">
                        <div class="col-md-4">
                            <img src="vip1.jfif" class="room-img" alt="VIP Suite">
                        </div>
                        <div class="col-md-8">
                            <div class="room-content row">
                                <div class="col-md-8">
                                    <h3 class="room-title">VIP Room</h3>
                                    <p class="room-description">Associated with luxury, exclusivity, and enhanced experiences.</p>
                                    <div class="stars">
                                        <i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i>
                                        <span class="text-muted ms-1">(5)</span>
                                    </div>
                                    <div class="room-meta"><strong>4</strong> Adults</div>
                                    <div class="room-meta"><strong>2</strong> Double Beds</div>
                                </div>
                                <div class="col-md-4 text-end d-flex flex-column justify-content-between">
                                    <div>
                                        <div class="price-tag">Rs. 40000.00<span class="price-sub">/Night</span></div>
                                        <div class="text-muted small">Free cancellation</div>
                                    </div>
                                    <a href="room_vip.jsp?room=vip" class="btn-select mt-3 align-self-end text-center">Select</a>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

                <div class="card room-card">
                    <div class="row g-0">
                        <div class="col-md-4">
                            <img src="https://images.unsplash.com/photo-1631049307264-da0ec9d70304?w=800" class="room-img" alt="Single Room">
                        </div>
                        <div class="col-md-8">
                            <div class="room-content row">
                                <div class="col-md-8">
                                    <h3 class="room-title">Single Room</h3>
                                    <p class="room-description">Perfect for solo travelers seeking comfort and peace.</p>
                                    <div class="stars">
                                        <i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i><i class="bi bi-star-half"></i>
                                        <span class="text-muted ms-1">(12)</span>
                                    </div>
                                    <div class="room-meta"><strong>1</strong> Adult</div>
                                    <div class="room-meta"><strong>1</strong> Single Bed</div>
                                </div>
                                <div class="col-md-4 text-end d-flex flex-column justify-content-between">
                                    <div class="price-tag">Rs. 5000.00<span class="price-sub">/Night</span></div>
                                    <a href="room_single.jsp?room=single" class="btn-select mt-3 align-self-end text-center">Select</a>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

                <div class="card room-card">
                    <div class="row g-0">
                        <div class="col-md-4">
                            <img src="https://images.unsplash.com/photo-1595526114035-0d45ed16cfbf?w=800" class="room-img" alt="Twin Room">
                        </div>
                        <div class="col-md-8">
                            <div class="room-content row">
                                <div class="col-md-8">
                                    <h3 class="room-title">Twin Room</h3>
                                    <p class="room-description">Ideal for friends or colleagues with two separate beds.</p>
                                    <div class="stars">
                                        <i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i><i class="bi bi-star"></i>
                                        <span class="text-muted ms-1">(8)</span>
                                    </div>
                                    <div class="room-meta"><strong>2</strong> Adults</div>
                                    <div class="room-meta"><strong>2</strong> Twin Beds</div>
                                </div>
                                <div class="col-md-4 text-end d-flex flex-column justify-content-between">
                                    <div class="price-tag">Rs. 8500.00<span class="price-sub">/Night</span></div>
                                    <a href="room_twin.jsp?room=twin" class="btn-select mt-3 align-self-end text-center">Select</a>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

                <div class="card room-card">
                    <div class="row g-0">
                        <div class="col-md-4">
                            <img src="https://images.unsplash.com/photo-1590490360182-c33d57733427?w=800" class="room-img" alt="Double Room">
                        </div>
                        <div class="col-md-8">
                            <div class="room-content row">
                                <div class="col-md-8">
                                    <h3 class="room-title">Deluxe Room</h3>
                                    <p class="room-description">Spacious room for couples with a queen-sized bed.</p>
                                    <div class="stars">
                                        <i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i>
                                        <span class="text-muted ms-1">(24)</span>
                                    </div>
                                    <div class="room-meta"><strong>2</strong> Adults</div>
                                    <div class="room-meta"><strong>1</strong> Queen Bed</div>
                                </div>
                                <div class="col-md-4 text-end d-flex flex-column justify-content-between">
                                    <div class="price-tag">Rs. 12000.00<span class="price-sub">/Night</span></div>
                                    <a href="room_deluxe.jsp?room=double" class="btn-select mt-3 align-self-end text-center">Select</a>
                                </div>
                            </div>
                        </div>
                    </div>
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
    <script>
        function updateCount(type, change) {
            const element = document.getElementById(type + '-count');
            let currentVal = parseInt(element.innerText);
            let newVal = currentVal + change;
            if (newVal >= 1 && newVal <= 100) {
                element.innerText = newVal;
            }
        }
    </script>
</body>
</html>
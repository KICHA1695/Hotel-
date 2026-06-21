<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Xain Hotel - Gallery</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600&display=swap" rel="stylesheet">
    
    <style>
        body { font-family: 'Poppins', sans-serif; display: flex; flex-direction: column; min-height: 100vh; }
        main { flex: 1; }
        
        /* Navbar Styling (Desktop/Laptop Default) */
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

        /* Gallery Title */
        .gallery-title { padding: 60px 0 20px 10%; font-size: 2.5rem; font-weight: 600; }

        /* Filter Controls */
        .filter-container { text-align: center; margin-bottom: 40px; padding: 0 15px; }
        .filter-item { margin: 0 10px; cursor: pointer; display: inline-block; }
        .filter-item input { margin-right: 8px; cursor: pointer; accent-color: #c02424; }
        .filter-item label { cursor: pointer; font-size: 0.95rem; color: #555; }

        /* Gallery Grid */
        .gallery-grid { padding: 0 5%; }
        .gallery-item { 
            margin-bottom: 30px; 
            transition: all 0.4s ease-in-out; 
            display: block;
        }
        .gallery-item.hide { 
            display: none; 
            opacity: 0;
            transform: scale(0.8);
        }
        
        .img-container { 
            position: relative; 
            overflow: hidden; 
            height: 350px; 
            border-radius: 8px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.1);
            background-color: #f8f9fa;
        }
        .img-container img { 
            width: 100%; 
            height: 100%; 
            object-fit: cover; 
            transition: transform 0.5s ease;
        }
        .img-container:hover img { transform: scale(1.1); }
        
        .img-overlay {
            position: absolute;
            bottom: 0; left: 0; right: 0;
            background: linear-gradient(transparent, rgba(0,0,0,0.7));
            color: white;
            padding: 20px 15px;
            text-align: center;
            font-size: 1.1rem;
            font-weight: 500;
        }

        /* Footer Styling */
        footer { background-color: #1a1a1a; color: #ffffff; padding: 60px 0 20px; margin-top: 60px; }
        .footer-logo { font-size: 1.5rem; font-weight: bold; margin-bottom: 20px; }
        .footer-link { color: #bbb; text-decoration: none; display: block; margin-bottom: 10px; transition: 0.3s; }
        .footer-link:hover { color: #c02424; padding-left: 5px; }
        .social-icons a { color: white; font-size: 1.2rem; margin-right: 15px; }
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
            
            .gallery-title { font-size: 2rem; padding-left: 0; text-align: center; }
            .img-container { height: 280px; }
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
                    <li class="nav-item"><a class="nav-link" href="about.jsp">About Us</a></li>
                    <li class="nav-item"><a class="nav-link" href="contact.jsp">Contact Us</a></li>
                    <li class="nav-item"><a class="nav-link active" href="gallery.jsp">Gallery</a></li>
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
        <h1 class="gallery-title">Gallery</h1>

        <div class="filter-container">
            <div class="filter-item">
                <input type="radio" name="gallery-filter" id="all" value="all" checked onchange="filterGallery('all')">
                <label for="all">Show All</label>
            </div>
            <div class="filter-item">
                <input type="radio" name="gallery-filter" id="twin" value="twin" onchange="filterGallery('twin')">
                <label for="twin">Twin Room</label>
            </div>
            <div class="filter-item">
                <input type="radio" name="gallery-filter" id="single" value="single" onchange="filterGallery('single')">
                <label for="single">Single Room</label>
            </div>
            <div class="filter-item">
                <input type="radio" name="gallery-filter" id="deluxe" value="deluxe" onchange="filterGallery('deluxe')">
                <label for="deluxe">Deluxe Room</label>
            </div>
            <div class="filter-item">
                <input type="radio" name="gallery-filter" id="vip" value="vip" onchange="filterGallery('vip')">
                <label for="vip">VIP Suite</label>
            </div>
        </div>

        <div class="container-fluid gallery-grid">
            <div class="row" id="gallery-wrapper">
                
                <div class="col-lg-3 col-md-4 col-sm-6 gallery-item" data-category="single">
                    <div class="img-container">
                        <img src="single1.jfif" alt="Single Room 1">
                        <div class="img-overlay">Single Standard</div>
                    </div>
                </div>
                <div class="col-lg-3 col-md-4 col-sm-6 gallery-item" data-category="single">
                    <div class="img-container">
                        <img src="https://images.unsplash.com/photo-1631049307264-da0ec9d70304?q=80&w=800&auto=format&fit=crop" alt="Single Room 2">
                        <div class="img-overlay">Single Cozy</div>
                    </div>
                </div>
                <div class="col-lg-3 col-md-4 col-sm-6 gallery-item" data-category="single">
                    <div class="img-container">
                        <img src="https://images.unsplash.com/photo-1540518614846-7eded433c457?q=80&w=800&auto=format&fit=crop" alt="Single Room 3">
                        <div class="img-overlay">Single Modern</div>
                    </div>
                </div>
                <div class="col-lg-3 col-md-4 col-sm-6 gallery-item" data-category="single">
                    <div class="img-container">
                        <img src="https://images.unsplash.com/photo-1560185007-cde436f6a4d0?q=80&w=800&auto=format&fit=crop" alt="Single Room 4">
                        <div class="img-overlay">Single Studio</div>
                    </div>
                </div>

                <div class="col-lg-3 col-md-4 col-sm-6 gallery-item" data-category="twin">
                    <div class="img-container">
                        <img src="https://images.unsplash.com/photo-1595526114035-0d45ed16cfbf?q=80&w=800&auto=format&fit=crop" alt="Twin Room 1">
                        <div class="img-overlay">Twin Classic</div>
                    </div>
                </div>
                <div class="col-lg-3 col-md-4 col-sm-6 gallery-item" data-category="twin">
                    <div class="img-container">
                        <img src="https://images.unsplash.com/photo-1566665797739-1674de7a421a?q=80&w=800&auto=format&fit=crop" alt="Twin Room 2">
                        <div class="img-overlay">Twin Executive</div>
                    </div>
                </div>
                <div class="col-lg-3 col-md-4 col-sm-6 gallery-item" data-category="twin">
                    <div class="img-container">
                        <img src="twin3.jfif" alt="Twin Room 3">
                        <div class="img-overlay">Twin Garden View</div>
                    </div>
                </div>
                <div class="col-lg-3 col-md-4 col-sm-6 gallery-item" data-category="twin">
                    <div class="img-container">
                        <img src="https://images.unsplash.com/photo-1590490360182-c33d57733427?q=80&w=800&auto=format&fit=crop" alt="Twin Room 4">
                        <div class="img-overlay">Twin Superior</div>
                    </div>
                </div>

                <div class="col-lg-3 col-md-4 col-sm-6 gallery-item" data-category="deluxe">
                    <div class="img-container">
                        <img src="https://images.unsplash.com/photo-1611892440504-42a792e24d32?q=80&w=800&auto=format&fit=crop" alt="Deluxe Room 1">
                        <div class="img-overlay">Deluxe King</div>
                    </div>
                </div>
                <div class="col-lg-3 col-md-4 col-sm-6 gallery-item" data-category="deluxe">
                    <div class="img-container">
                        <img src="https://images.unsplash.com/photo-1566195992011-5f6b21e539aa?q=80&w=800&auto=format&fit=crop" alt="Deluxe Room 2">
                        <div class="img-overlay">Deluxe City Light</div>
                    </div>
                </div>
                <div class="col-lg-3 col-md-4 col-sm-6 gallery-item" data-category="deluxe">
                    <div class="img-container">
                        <img src="https://images.unsplash.com/photo-1596394516093-501ba68a0ba6?q=80&w=800&auto=format&fit=crop" alt="Deluxe Room 3">
                        <div class="img-overlay">Deluxe Balcony</div>
                    </div>
                </div>
                <div class="col-lg-3 col-md-4 col-sm-6 gallery-item" data-category="deluxe">
                    <div class="img-container">
                        <img src="deluxe2.jfif" alt="Deluxe Room 4">
                        <div class="img-overlay">Deluxe Grand</div>
                    </div>
                </div>

                <div class="col-lg-3 col-md-4 col-sm-6 gallery-item" data-category="vip">
                    <div class="img-container">
                        <img src="vip1.jfif" alt="VIP Suite 1">
                        <div class="img-overlay">VIP Presidential</div>
                    </div>
                </div>
                <div class="col-lg-3 col-md-4 col-sm-6 gallery-item" data-category="vip">
                    <div class="img-container">
                        <img src="https://images.unsplash.com/photo-1631049552057-403cdb8f0658?q=80&w=800&auto=format&fit=crop" alt="VIP Suite 2">
                        <div class="img-overlay">VIP Ocean View</div>
                    </div>
                </div>
                <div class="col-lg-3 col-md-4 col-sm-6 gallery-item" data-category="vip">
                    <div class="img-container">
                        <img src="vip2.jfif" alt="VIP Suite 3">
                        <div class="img-overlay">VIP Royal Living</div>
                    </div>
                </div>
                <div class="col-lg-3 col-md-4 col-sm-6 gallery-item" data-category="vip">
                    <div class="img-container">
                        <img src="vip3.jfif" alt="VIP Suite 4">
                        <div class="img-overlay">VIP Penthouse</div>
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

    <script>
        function filterGallery(category) {
            const items = document.querySelectorAll('.gallery-item');
            items.forEach(item => {
                if (category === 'all') {
                    item.classList.remove('hide');
                } else {
                    if (item.getAttribute('data-category') === category) {
                        item.classList.remove('hide');
                    } else {
                        item.classList.add('hide');
                    }
                }
            });
        }
    </script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
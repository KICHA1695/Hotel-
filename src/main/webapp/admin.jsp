<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>XainHotel - Dashboard</title>
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css">
    
    <style>
        :root {
            --sidebar-width: 240px;
            --primary-green: #28a745;
            --dark-bg: #1a1a1a;
        }

        body { background: #f4f7f6; font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; font-size: 14px; overflow-x: hidden; }
        
        /* --- Sidebar Styling --- */
        .sidebar { 
            height: 100vh; 
            background: var(--dark-bg); 
            width: var(--sidebar-width); 
            position: fixed; 
            left: 0;
            top: 0;
            color: #fff; 
            z-index: 1050; 
            transition: all 0.3s ease; 
        }
        
        .sidebar .nav-link { 
            color: #aeb1b4; 
            border-bottom: 1px solid #2d2d2d; 
            padding: 15px 20px; 
            transition: 0.2s;
        }
        
        .sidebar .nav-link:hover, .sidebar .nav-link.active { 
            background: var(--primary-green); 
            color: #fff; 
        }

        /* --- Main Content Area --- */
        .main-content { 
            margin-left: var(--sidebar-width); 
            padding: 30px; 
            transition: all 0.3s ease; 
        }
        
        /* --- Top Navigation/Header --- */
        .top-bar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 30px;
            background: #fff;
            padding: 15px;
            border-radius: 8px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.05);
        }

        /* Fixed sizing for Top Bar Elements */
        .header-widget {
            width: 130px; /* Slightly wider to accommodate larger text */
            text-align: center;
            height: 38px; /* Standardized height */
            display: flex;
            align-items: center;
            justify-content: center;
        }

        #clock {
            font-size: 1.1rem; /* Larger timer text */
            font-weight: 600;
            letter-spacing: 1px;
        }

        /* --- Stat Cards --- */
        .stat-card { 
            background: #fff; 
            border-radius: 8px; 
            display: flex; 
            overflow: hidden; 
            box-shadow: 0 4px 6px rgba(0,0,0,0.05); 
            margin-bottom: 20px; 
            height: 90px;
            transition: transform 0.2s;
        }
        .stat-card:hover { transform: translateY(-3px); }
        .stat-icon { width: 70px; display: flex; align-items: center; justify-content: center; color: #fff; font-size: 24px; }
        .stat-body { padding: 15px; flex-grow: 1; text-align: right; }
        .stat-title { font-size: 11px; text-transform: uppercase; color: #888; margin-bottom: 5px; font-weight: 600; }
        .stat-value { font-size: 18px; font-weight: bold; margin-bottom: 0; color: #333; }

        /* --- Chart Section --- */
        .chart-container { background: #fff; padding: 20px; border-radius: 8px; box-shadow: 0 4px 6px rgba(0,0,0,0.05); }
        .chart-wrapper { position: relative; height: 350px; width: 100%; }

        /* --- Mobile Header (Hidden on Desktop) --- */
        .mobile-header { 
            display: none; 
            background: var(--dark-bg); 
            padding: 15px 20px; 
            align-items: center; 
            justify-content: space-between; 
            position: sticky; 
            top: 0; 
            z-index: 1100; 
            color: white;
        }

        /* --- MEDIA QUERIES --- */

        /* Tablet View (max-width: 992px) */
        @media (max-width: 992px) {
            .sidebar { left: -240px; }
            .sidebar.active { left: 0; box-shadow: 5px 0 15px rgba(0,0,0,0.3); }
            .main-content { margin-left: 0; padding: 20px; }
            .mobile-header { display: flex; }
            .top-bar { flex-direction: column; gap: 15px; text-align: center; }
            .header-widget { width: 100%; }
        }

        /* Mobile View (max-width: 576px) */
        @media (max-width: 576px) {
            .stat-card { height: 80px; margin-bottom: 15px; } /* Column structure margin adjustment */
            .stat-icon { width: 60px; font-size: 20px; }
            .stat-value { font-size: 17px; }
            .action-buttons { display: grid; grid-template-columns: 1fr 1fr; gap: 8px; width: 100%; }
            .action-buttons .btn { margin: 0 !important; font-size: 12px; }
            #clock { order: -1; font-size: 1.2rem; margin-bottom: 10px; width: 100%; }
        }
    </style>
</head>
<body>

<div class="mobile-header">
    <h4 class="text-success mb-0">XainHotel</h4>
    <button class="btn btn-outline-success" onclick="toggleSidebar()">
        <i class="fas fa-bars"></i>
    </button>
</div>

<div class="sidebar" id="sidebar">
    <div class="p-4 text-center d-flex justify-content-between align-items-center">
        <h3 class="text-success mb-0">XainHotel</h3>
        <button class="btn btn-link text-white d-lg-none" onclick="toggleSidebar()"><i class="fas fa-times"></i></button>
    </div>
    <nav class="nav flex-column">
        <a class="nav-link active" href="admin.jsp"><i class="fas fa-home mr-2"></i> Dashboard</a>
        <a class="nav-link" href="account.jsp"><i class="fas fa-university mr-2"></i> Account</a>
        <a class="nav-link" href="customer.jsp"><i class="fas fa-users mr-2"></i> Customer</a>
        <a class="nav-link" href="reservation.jsp"><i class="fas fa-bed mr-2"></i> Room Reservation</a>
        <a class="nav-link" href="room.jsp"><i class="fas fa-tools mr-2"></i> Facilities</a>
         <a class="nav-link" href="staff.jsp"><i class="fas fa-users mr-2"></i> Staff</a>
        <a class="nav-link" href="report.jsp"><i class="fas fa-chart-bar mr-2"></i> Reports</a>
    </nav>
</div>

<div class="main-content">
    <div class="top-bar">
        <div class="action-buttons">
            <a href="index.jsp" class="btn btn-success btn-sm mr-1">Website</a>
            <a href="reservation.jsp" class="btn btn-info btn-sm mr-1">Invoice</a>
            <a href="report.jsp" class="btn btn-dark btn-sm mr-1">Reports</a>
            <button class="btn btn-danger btn-sm" data-toggle="modal" data-target="#dayCloseModal">Day Close</button>
        </div>

        <div class="d-flex align-items-center">
            <span class="badge badge-light border header-widget mr-3" id="clock">00:00:00</span>
            
            <div class="dropdown header-widget">
                <button class="btn btn-light btn-sm border dropdown-toggle w-100 h-100" type="button" data-toggle="dropdown">
                    <i class="fas fa-user-circle mr-1"></i> Admin
                </button>
                <div class="dropdown-menu dropdown-menu-right">
                    <div class="px-4 py-2 text-center">
                        <small class="text-muted">admin@xainhotel.com</small>
                    </div>
                    <div class="dropdown-divider"></div>
                    <a class="dropdown-item text-danger" href="#" onclick="logout()">Logout</a>
                </div>
            </div>
        </div>
    </div>

    <div class="row">
        <div class="col-12 col-lg-3">
            <div class="stat-card">
                <div class="stat-icon bg-warning"><i class="far fa-calendar-alt"></i></div>
                <div class="stat-body">
                    <p class="stat-title">Today</p>
                    <p class="stat-value" id="stat-today-booking">15</p>
                </div>
            </div>
        </div>
        <div class="col-12 col-lg-3">
            <div class="stat-card">
                <div class="stat-icon bg-success"><i class="fas fa-dollar-sign"></i></div>
                <div class="stat-body">
                    <p class="stat-title">Revenue</p>
                    <p class="stat-value">Rs 275k</p>
                </div>
            </div>
        </div>
        <div class="col-12 col-lg-3">
            <div class="stat-card">
                <div class="stat-icon bg-danger"><i class="fas fa-user"></i></div>
                <div class="stat-body">
                    <p class="stat-title">Customers</p>
                    <p class="stat-value">245</p>
                </div>
            </div>
        </div>
        <div class="col-12 col-lg-3">
            <div class="stat-card">
                <div class="stat-icon bg-info"><i class="fas fa-calendar-check"></i></div>
                <div class="stat-body">
                    <p class="stat-title">Total</p>
                    <p class="stat-value">412</p>
                </div>
            </div>
        </div>
    </div>

    <div class="row mt-2">
        <div class="col-12">
            <div class="chart-container">
                <h5 class="mb-4">Reservations Analysis</h5>
                <div class="chart-wrapper">
                    <canvas id="resChart"></canvas>
                </div>
            </div>
        </div>
    </div>
</div>

<div class="modal fade" id="dayCloseModal" tabindex="-1">
    <div class="modal-dialog modal-lg">
        <div class="modal-content">
            <div id="day-close-content">
                <div class="modal-header bg-light">
                    <h5 class="modal-title">Day Closing Summary</h5>
                    <button type="button" class="close no-pdf" data-dismiss="modal">&times;</button>
                </div>
                <div class="modal-body">
                    <table class="table table-sm table-hover">
                        <thead class="thead-light">
                            <tr>
                                <th>Type</th>
                                <th>Received</th>
                                <th>Expense</th>
                                <th>Total</th>
                            </tr>
                        </thead>
                        <tbody>
                            <tr><td>Cash</td><td>5,500</td><td>0</td><td>5,500</td></tr>
                            <tr><td>Card</td><td>12,400</td><td>0</td><td>12,400</td></tr>
                            <tr><td>UPI</td><td>3,200</td><td>0</td><td>3,200</td></tr>
                        </tbody>
                    </table>
                    <div class="text-right mt-3">
                        <h4>Grand Total: <span class="text-success">Rs 21,100</span></h4>
                        <div class="mt-2 no-pdf">
                            <button class="btn btn-outline-primary mr-2" onclick="downloadPDF()">
                                <i class="fas fa-file-pdf mr-1"></i> Download PDF
                            </button>
                            <button class="btn btn-success" onclick="confirmDayClose()">Confirm & Close Day</button>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<script src="https://code.jquery.com/jquery-3.5.1.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/popper.js@1.16.1/dist/umd/popper.min.js"></script>
<script src="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
<script src="https://cdnjs.cloudflare.com/ajax/libs/html2pdf.js/0.10.1/html2pdf.bundle.min.js"></script>

<script>
    function toggleSidebar() {
        $('#sidebar').toggleClass('active');
    }

    function updateClock() {
        const now = new Date();
        $('#clock').text(now.toLocaleTimeString('en-GB'));
    }
    setInterval(updateClock, 1000);
    updateClock();

    const ctx = document.getElementById('resChart').getContext('2d');
    new Chart(ctx, {
        type: 'bar',
        data: {
            labels: ['Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug'],
            datasets: [{
                label: 'Confirmed',
                data: [45, 52, 48, 70, 65, 80, 95],
                backgroundColor: '#28a745'
            }, {
                label: 'Pending',
                type: 'line',
                data: [10, 15, 8, 20, 12, 25, 18],
                borderColor: '#dc3545',
                fill: false
            }]
        },
        options: { 
            responsive: true, 
            maintainAspectRatio: false,
            scales: { yAxes: [{ ticks: { beginAtZero: true } }] }
        }
    });

    function downloadPDF() {
        const element = document.getElementById('day-close-content');
        const opt = {
            margin:       15,
            filename:     'XainHotel_Day_Close.pdf',
            image:        { type: 'jpeg', quality: 0.98 },
            html2canvas:  { 
                scale: 2,
                ignoreElements: (element) => element.classList.contains('no-pdf')
            },
            jsPDF:        { unit: 'mm', format: 'a4', orientation: 'portrait' }
        };
        html2pdf().set(opt).from(element).save();
    }

    function confirmDayClose() {
        alert("Day Closed Successfully!");
        $('#dayCloseModal').modal('hide');
    }

    function logout() {
        if (confirm("Are you sure you want to logout?")) {
            sessionStorage.clear();
            localStorage.clear();
            window.history.replaceState(null, null, "login.jsp");
            window.location.href = "login.jsp";
        }
    }
</script>
</body>
</html>
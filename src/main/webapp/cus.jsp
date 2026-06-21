<!DOCTYPE html>
<html>
<head>
    <title>XainHotel - Dashboard</title>
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css">
    <style>
        body { background: #f4f7f6; font-family: 'Segoe UI', sans-serif; font-size: 14px; }
        
        /* Sidebar Styling */
        .sidebar { height: 100vh; background: #1a1a1a; width: 240px; position: fixed; color: #fff; z-index: 1000; }
        .sidebar .nav-link { color: #aeb1b4; border-bottom: 1px solid #2d2d2d; padding: 12px 20px; font-size: 13px; }
        .sidebar .nav-link:hover, .sidebar .active { background: #28a745; color: #fff; }
        
        .main-content { margin-left: 240px; padding: 20px; }
        
        /* Stat Cards */
        .stat-card { background: #fff; border-radius: 4px; display: flex; overflow: hidden; box-shadow: 0 2px 4px rgba(0,0,0,0.05); margin-bottom: 20px; }
        .stat-icon { width: 80px; display: flex; align-items: center; justify-content: center; color: #fff; font-size: 24px; }
        .stat-body { padding: 15px; flex-grow: 1; text-align: right; }
        .stat-title { font-size: 11px; text-transform: uppercase; color: #888; margin-bottom: 0; }
        .stat-value { font-size: 22px; font-weight: bold; margin-bottom: 0; }
        .chart-wrapper { min-height: 400px; }

        /* Profile Dropdown Styling */
        .profile-dropdown .dropdown-menu { width: 220px; padding: 15px; border: none; box-shadow: 0 5px 15px rgba(0,0,0,0.1); border-radius: 8px; }
        .profile-info { text-align: center; border-bottom: 1px solid #eee; padding-bottom: 10px; margin-bottom: 10px; }
        .profile-info i { font-size: 40px; color: #28a745; margin-bottom: 10px; }
        .profile-info h6 { margin-bottom: 0; font-weight: bold; }
        .profile-info small { color: #888; }
        .dropdown-item:active { background-color: #f8f9fa; color: #dc3545; }

        /* Modal Custom Styling */
        .modal-header { border-bottom: none; }
        .modal-title { font-size: 1.25rem; color: #333; }
        .day-close-table th { background-color: #f8f9fa; font-size: 12px; text-transform: uppercase; }
        
        /* PDF specific styling to ensure it looks clean in the export */
        #pdf-content { padding: 20px; background: white; }
    </style>
</head>
<body>

<script type="text/javascript">
    // Prevent back navigation after logout by manipulating history
    function preventBack() { window.history.forward(); }
    setTimeout("preventBack()", 0);
    window.onunload = function () { null };
</script>

<div class="sidebar">
    <div class="p-3 text-center"><h3 class="text-success">XainHotel</h3></div>
    <nav class="nav flex-column">
        <a class="nav-link active" href="admin.jsp"><i class="fas fa-home mr-2"></i> Dashboard</a>
        <a class="nav-link" href="account.jsp"><i class="fas fa-university mr-2"></i> Account</a>
        <a class="nav-link" href="customer.jsp"><i class="fas fa-users mr-2"></i> Customer</a>
        <a class="nav-link" href="reservation.jsp"><i class="fas fa-bed mr-2"></i> Room Reservation</a>
        <a class="nav-link" href="room.jsp"><i class="fas fa-bed mr-2"></i> Room Facilities</a>
        <a class="nav-link" href="staff.jsp"><i class="fas fa-users mr-2"></i> Staff</a>
        <a class="nav-link" href="report.jsp"><i class="fas fa-chart-bar mr-2"></i> Reports</a>
    </nav>
</div>

<div class="main-content">
    <div class="d-flex justify-content-end align-items-center mb-4">
        <a href="index.jsp" class="btn btn-success btn-sm mr-1">Website</a>
        <a href="reservation.jsp" class="btn btn-info btn-sm mr-1">Customer Invoice</a>
        <a href="report.jsp" class="btn btn-dark btn-sm mr-1">Booking Report</a>
        <button type="button" class="btn btn-danger btn-sm mr-3" data-toggle="modal" data-target="#dayCloseModal">Day Close</button>
        
        <div class="dropdown profile-dropdown mr-3">
            <button class="btn btn-light btn-sm border shadow-sm dropdown-toggle" type="button" id="userDropdown" data-toggle="dropdown" aria-haspopup="true" aria-expanded="false">
                <i class="fas fa-user-circle fa-lg mr-1"></i>
            </button>
            <div class="dropdown-menu dropdown-menu-right" aria-labelledby="userDropdown">
                <div class="profile-info">
                    <i class="fas fa-user-circle"></i>
                    <h6>Admin User</h6>
                    <small>admin@gmail.com</small>
                </div>
                <a class="dropdown-item text-danger font-weight-bold" href="login.jsp" onclick="logout()">
                    <i class="fas fa-sign-out-alt mr-2"></i> Logout
                </a>
            </div>
        </div>

        <span class="font-weight-bold h5 mb-0" id="clock">00:00:00</span>
    </div>

    <div class="row mb-4">
        <div class="col-md-3">
            <div class="stat-card">
                <div class="stat-icon bg-warning"><i class="far fa-calendar-alt"></i></div>
                <div class="stat-body"><p class="stat-title">Today Booking</p><p class="stat-value" id="stat-today-booking">0</p></div>
            </div>
        </div>
        <div class="col-md-3">
            <div class="stat-card">
                <div class="stat-icon bg-success"><i class="fas fa-dollar-sign"></i></div>
                <div class="stat-body"><p class="stat-title">Total Amount</p><p class="stat-value" id="stat-total-amount">Rs 0</p></div>
            </div>
        </div>
        <div class="col-md-3">
            <div class="stat-card">
                <div class="stat-icon bg-danger"><i class="fas fa-user"></i></div>
                <div class="stat-body"><p class="stat-title">Total Customer</p><p class="stat-value" id="stat-total-customer">0</p></div>
            </div>
        </div>
        <div class="col-md-3">
            <div class="stat-card">
                <div class="stat-icon bg-info"><i class="fas fa-calendar-check"></i></div>
                <div class="stat-body"><p class="stat-title">Total Booking</p><p class="stat-value" id="stat-total-booking">0</p></div>
            </div>
        </div>
    </div>

    <div class="card p-4">
        <h5 class="mb-4">Customer Reservations Analysis</h5>
        <div class="chart-wrapper"><canvas id="resChart"></canvas></div>
    </div>
</div>

<div class="modal fade" id="dayCloseModal" tabindex="-1" role="dialog" aria-hidden="true">
    <div class="modal-dialog modal-lg" role="document">
        <div class="modal-content">
            <div id="pdf-content">
                <div class="modal-header">
                    <h5 class="modal-title" id="dayCloseTitle">Day Closing (Loading...)</h5>
                    <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                        <span aria-hidden="true">&times;</span>
                    </button>
                </div>
                <div class="modal-body">
                    <div class="d-flex justify-content-end mb-3 no-pdf">
                        <div class="form-inline">
                            <label class="mr-2">Search Transaction:</label>
                            <input type="text" class="form-control form-control-sm" placeholder="Search by payment type...">
                        </div>
                    </div>
                    
                    <table class="table table-bordered day-close-table">
                        <thead>
                            <tr>
                                <th>SL</th>
                                <th>Payment Type</th>
                                <th>Received</th>
                                <th>Expense</th>
                                <th>Total Price</th>
                            </tr>
                        </thead>
                        <tbody>
                            <tr>
                                <td>1</td>
                                <td>Cash</td>
                                <td>5,500.00</td>
                                <td>0.00</td>
                                <td>5,500.00</td>
                            </tr>
                            <tr>
                                <td>2</td>
                                <td>Card Payment</td>
                                <td>12,400.00</td>
                                <td>0.00</td>
                                <td>12,400.00</td>
                            </tr>
                            <tr>
                                <td>3</td>
                                <td>UPI / QR</td>
                                <td>3,200.00</td>
                                <td>0.00</td>
                                <td>3,200.00</td>
                            </tr>
                            <tr>
                                <td>4</td>
                                <td>Staff Salary (Expense)</td>
                                <td>0.00</td>
                                <td>1,500.00</td>
                                <td>-1,500.00</td>
                            </tr>
                        </tbody>
                        <tfoot>
                            <tr>
                                <th colspan="4" class="text-right">Today's Net Total:</th>
                                <th>19,600.00</th>
                            </tr>
                            <tr>
                                <th colspan="4" class="text-right">Opening Balance:</th>
                                <th>194101.600</th>
                            </tr>
                        </tfoot>
                    </table>

                    <div class="mt-4">
                        <div class="form-group row">
                            <label class="col-sm-4 col-form-label text-right font-weight-bold">Final Closing Amount</label>
                            <div class="col-sm-6">
                                <input type="text" class="form-control" value="213701.600" readonly>
                            </div>
                        </div>
                        <div class="form-group row">
                            <label class="col-sm-4 col-form-label text-right">Note</label>
                            <div class="col-sm-6">
                                <textarea class="form-control" id="closingNote" rows="3" placeholder="Closing Note"></textarea>
                            </div>
                        </div>
                        <div class="text-right no-pdf">
                            <button type="button" class="btn btn-success" onclick="confirmDayClose()">Add closing balance</button>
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
    // Logout function to clear session storage and redirect
    function logout() {
        // Clear any client-side session data if exists
        sessionStorage.clear();
        localStorage.clear();
        // Redirect to login
        window.location.replace("login.jsp");
    }

    // Clock & Modal Header Time Functionality
    function updateTimes() {
        const now = new Date();
        const timeStr = now.toLocaleTimeString('en-GB');
        const clockEl = document.getElementById('clock');
        if(clockEl) clockEl.innerText = timeStr;

        const dateOptions = { day: '2-digit', month: 'short', year: 'numeric' };
        const datePart = now.toLocaleDateString('en-GB', dateOptions).replace(/ /g, ' ');
        const hourMin = now.getHours().toString().padStart(2, '0') + ':' + now.getMinutes().toString().padStart(2, '0');
        
        const titleEl = document.getElementById('dayCloseTitle');
        if(titleEl) titleEl.innerText = `Day Closing ( ${datePart} ${hourMin} )`;
    }

    setInterval(updateTimes, 1000);
    updateTimes();

    // Day Close Alert & PDF Download
    function confirmDayClose() {
        alert("Day closed successfully");
        const element = document.getElementById('pdf-content');
        const opt = {
            margin:       10,
            filename:     'Day_Closing_Report.pdf',
            image:        { type: 'jpeg', quality: 0.98 },
            html2canvas:  { scale: 2, ignoreElements: (el) => el.classList.contains('no-pdf') },
            jsPDF:        { unit: 'mm', format: 'a4', orientation: 'portrait' }
        };
        html2pdf().set(opt).from(element).save();
        $('#dayCloseModal').modal('hide');
        document.getElementById('closingNote').value = "";
    }

    // Stats Loading
    const statsData = { todayBooking: 15, totalAmount: "2,75,000", totalCustomer: 245, totalBooking: 412 };
    document.getElementById('stat-today-booking').innerText = statsData.todayBooking;
    document.getElementById('stat-total-amount').innerText = "Rs " + statsData.totalAmount;
    document.getElementById('stat-total-customer').innerText = statsData.totalCustomer;
    document.getElementById('stat-total-booking').innerText = statsData.totalBooking;

    // Chart Configuration
    const ctx = document.getElementById('resChart').getContext('2d');
    new Chart(ctx, {
        type: 'bar',
        data: {
            labels: ['Feb-25', 'Mar-25', 'Apr-25', 'May-25', 'Jun-25', 'Jul-25', 'Aug-25'],
            datasets: [{
                label: 'Booking Pending',
                type: 'line',
                data: [0.8, 0.4, 4.2, 3.0, 2.1, 1.8, 2.5],
                borderColor: '#8e44ad',
                backgroundColor: '#8e44ad',
                tension: 0.4,
                fill: false,
                borderWidth: 3,
                pointRadius: 4
            }, {
                label: 'Booking Confirmed',
                data: [4.5, 1.2, 0.5, 4.8, 1.0, 0.8, 1.5],
                backgroundColor: 'rgba(255, 165, 0, 0.8)',
                barThickness: 50
            }]
        },
        options: { 
            responsive: true, 
            maintainAspectRatio: false,
            scales: {
                y: { beginAtZero: true }
            }
        }
    });
</script>
</body>
</html>
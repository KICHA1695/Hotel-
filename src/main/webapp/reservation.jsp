<%@ page import="java.sql.*" %>
<%@ page import="java.text.SimpleDateFormat" %>
<%
    // Prevent browser caching
    response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate"); 
    response.setHeader("Pragma", "no-cache"); 
    response.setDateHeader("Expires", 0); 

    // Database Configuration
    String dbUrl = "jdbc:mysql://localhost:3306/xain_hotel";
    String dbUser = "root";
    String dbPass = "kicha1695";
    String driver = "com.mysql.cj.jdbc.Driver";

    // Pagination Logic
    int limit = 10;
    int currentPage = (request.getParameter("page") != null) ? Integer.parseInt(request.getParameter("page")) : 1;
    int offset = (currentPage - 1) * limit;
    int totalRecords = 0;

    // Handle Delete Action
    String deleteId = request.getParameter("deleteId");
    if (deleteId != null) {
        try {
            Class.forName(driver);
            Connection con = DriverManager.getConnection(dbUrl, dbUser, dbPass);
            PreparedStatement ps = con.prepareStatement("DELETE FROM reservation WHERE id = ?");
            ps.setInt(1, Integer.parseInt(deleteId));
            ps.executeUpdate();
            con.close();
            response.sendRedirect("reservation.jsp?status=deleted");
            return; 
        } catch (Exception e) { e.printStackTrace(); }
    }

    // Handle Add New Reservation
    if ("POST".equalsIgnoreCase(request.getMethod()) && request.getParameter("addReservation") != null) {
        try {
            Class.forName(driver);
            Connection con = DriverManager.getConnection(dbUrl, dbUser, dbPass);
            String sql = "INSERT INTO reservation (booking_number, room_type, room_no, customer_name, phone, check_in, check_out, due_amount, booking_status, payment_status) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, "BK-" + System.currentTimeMillis() % 10000); 
            ps.setString(2, request.getParameter("room_type"));
            ps.setString(3, request.getParameter("room_no"));
            ps.setString(4, request.getParameter("customer_name"));
            ps.setString(5, request.getParameter("phone"));
            ps.setString(6, request.getParameter("check_in"));
            ps.setString(7, request.getParameter("check_out"));
            ps.setDouble(8, 0.0); 
            ps.setString(9, "Check In");
            ps.setString(10, request.getParameter("payment_status"));
            ps.executeUpdate();
            con.close();
            response.sendRedirect("reservation.jsp?status=added");
            return;
        } catch (Exception e) { e.printStackTrace(); }
    }

    // Handle Update Action
    if ("POST".equalsIgnoreCase(request.getMethod()) && request.getParameter("updateReservation") != null) {
        try {
            Class.forName(driver);
            Connection con = DriverManager.getConnection(dbUrl, dbUser, dbPass);
            String sql = "UPDATE reservation SET room_type=?, room_no=?, customer_name=?, phone=?, check_in=?, check_out=?, payment_status=?, booking_status=? WHERE id=?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, request.getParameter("room_type"));
            ps.setString(2, request.getParameter("room_no"));
            ps.setString(3, request.getParameter("customer_name"));
            ps.setString(4, request.getParameter("phone"));
            ps.setString(5, request.getParameter("check_in"));
            ps.setString(6, request.getParameter("check_out"));
            ps.setString(7, request.getParameter("payment_status"));
            ps.setString(8, request.getParameter("booking_status"));
            ps.setInt(9, Integer.parseInt(request.getParameter("id")));
            ps.executeUpdate();
            con.close();
            response.sendRedirect("reservation.jsp?status=updated");
            return;
        } catch (Exception e) { e.printStackTrace(); }
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>XainHotel - Reservation Management</title>
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css">
    <style>
        :root {
            --sidebar-width: 240px;
            --primary-green: #28a745;
            --dark-bg: #1a1a1a;
            --light-bg: #f4f7f6;
        }

        body { background: var(--light-bg); font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; font-size: 14px; overflow-x: hidden; }
        
        .sidebar { height: 100vh; background: var(--dark-bg); width: var(--sidebar-width); position: fixed; left: 0; top: 0; color: #fff; z-index: 1050; transition: all 0.3s ease; }
        .sidebar .nav-link { color: #aeb1b4; border-bottom: 1px solid #2d2d2d; padding: 15px 20px; transition: 0.2s; }
        .sidebar .nav-link:hover, .sidebar .nav-link.active { background: var(--primary-green) !important; color: #fff !important; }

        .main-content { margin-left: var(--sidebar-width); padding: 30px; transition: all 0.3s ease; }
        
        .top-bar { display: flex; justify-content: space-between; align-items: center; margin-bottom: 30px; background: #fff; padding: 15px; border-radius: 8px; box-shadow: 0 2px 10px rgba(0,0,0,0.05); }

        .card { border: none; border-radius: 8px; box-shadow: 0 4px 6px rgba(0,0,0,0.05); margin-bottom: 20px; }
        
        .table thead th { background: #f8f9fa; border-top: none; text-transform: uppercase; font-size: 12px; font-weight: 700; color: #444; }
        .table tbody td { font-size: 14px; vertical-align: middle; }

        .controls-row { background: #fff; border-bottom: 1px solid #eee; flex-wrap: wrap; gap: 10px; }
        .filter-select { height: 38px; font-size: 14px; border-radius: 4px; border: 1px solid #ced4da; padding: 0 10px; }

        /* Modern Pagination Styles */
        .modern-pagination .page-link {
            border: none; margin: 0 3px; border-radius: 50% !important;
            width: 36px; height: 36px; display: flex; align-items: center; justify-content: center;
            color: #555; font-weight: 500; transition: all 0.3s;
        }
        .modern-pagination .page-item.active .page-link {
            background-color: var(--primary-green); color: white;
            box-shadow: 0 4px 10px rgba(40, 167, 69, 0.3);
        }
        .modern-pagination .page-item.disabled .page-link { background: transparent; color: #ccc; }
        .modern-pagination .page-link:hover:not(.active) { background-color: #e9ecef; color: var(--primary-green); }
        .modern-pagination .btn-nav { border-radius: 20px !important; width: auto !important; padding: 0 15px !important; }

        @media (max-width: 576px) {
            .modern-pagination .page-item:not(.disabled):not(:first-child):not(:last-child) { display: none; }
            .modern-pagination { width: 100%; justify-content: space-between; }
            .modern-pagination .btn-nav { flex: 1; text-align: center; margin: 0 5px; }
        }

        .mobile-header { display: none; background: var(--dark-bg); padding: 15px 20px; align-items: center; justify-content: space-between; position: sticky; top: 0; z-index: 1100; color: white; }

        @media (max-width: 1200px) {
            .controls-row .d-flex { flex-wrap: wrap; }
        }

        @media (max-width: 992px) {
            .sidebar { left: -240px; }
            .sidebar.active { left: 0; box-shadow: 5px 0 15px rgba(0,0,0,0.3); }
            .main-content { margin-left: 0; padding: 20px; }
            .mobile-header { display: flex; }
            .top-bar { flex-direction: column; gap: 15px; text-align: center; }
        }

        @media (max-width: 768px) {
            .controls-row .d-flex { flex-direction: column; width: 100%; }
            #tableSearch, .filter-select, .controls-row button { width: 100% !important; margin-bottom: 10px; margin-right: 0 !important; }
        }

        @media (max-width: 576px) {
            .action-buttons { display: grid; grid-template-columns: 1fr 1fr; gap: 8px; width: 100%; }
            #clock { width: 100%; order: -1; margin-bottom: 10px; }
        }
    </style>
</head>
<body>

<div class="mobile-header">
    <h4 class="text-success mb-0">XainHotel</h4>
    <button class="btn btn-outline-success" onclick="toggleSidebar()"><i class="fas fa-bars"></i></button>
</div>

<div class="sidebar" id="sidebar">
    <div class="p-4 text-center d-flex justify-content-between align-items-center">
        <h3 class="text-success mb-0">XainHotel</h3>
        <button class="btn btn-link text-white d-lg-none" onclick="toggleSidebar()"><i class="fas fa-times"></i></button>
    </div>
    <nav class="nav flex-column">
        <a class="nav-link" href="admin.jsp"><i class="fas fa-home mr-2"></i> Dashboard</a>
        <a class="nav-link" href="account.jsp"><i class="fas fa-university mr-2"></i> Account</a>
        <a class="nav-link" href="customer.jsp"><i class="fas fa-users mr-2"></i> Customer</a>
        <a class="nav-link active" href="reservation.jsp"><i class="fas fa-bed mr-2"></i> Room Reservation</a>
        <a class="nav-link" href="room.jsp"><i class="fas fa-tools mr-2"></i> Facilities</a>
        <a class="nav-link" href="staff.jsp"><i class="fas fa-user-tie mr-2"></i> Staff</a>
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
            <span class="badge badge-light border py-2 px-4 mr-3" id="clock" style="font-size: 14px; min-width: 110px; font-weight: 600;">00:00:00</span>
            <div class="dropdown">
                <button class="btn btn-light btn-sm border dropdown-toggle" type="button" data-toggle="dropdown">
                    <i class="fas fa-user-circle mr-1"></i> Admin
                </button>
                <div class="dropdown-menu dropdown-menu-right">
                    <div class="px-4 py-2 text-center"><small class="text-muted">admin@xainhotel.com</small></div>
                    <div class="dropdown-divider"></div>
                    <a class="dropdown-item text-danger" href="javascript:void(0)" onclick="logout()">Logout</a>
                </div>
            </div>
        </div>
    </div>

    <div class="card p-0 overflow-hidden">
        <div class="p-3 controls-row d-flex align-items-center justify-content-between">
            <div class="d-flex align-items-center">
                <input type="text" id="tableSearch" class="form-control form-control-sm mr-2" placeholder="Search name/ID..." style="width: 180px; height: 38px;">

                <select id="typeFilter" class="filter-select mr-2" style="width: 160px;">
                    <option value="">All Room Types</option>
                    <option value="Single Room">Single Room</option>
                    <option value="Deluxe Double">Deluxe Double</option>
                    <option value="Royal Suite">Royal Suite</option>
                    <option value="Executive Suite">Executive Suite</option>
                </select>
                
                <select id="statusFilter" class="filter-select mr-2" style="width: 140px;">
                    <option value="">All Status</option>
                    <option value="Pending">Pending</option>
                    <option value="Check In">Check In</option>
                    <option value="Check Out">Check Out</option>
                    <option value="Cancelled">Cancelled</option>
                </select>

                <button class="btn btn-primary btn-sm px-3 mr-2" data-toggle="modal" data-target="#addReservationModal" style="height:38px;">
                    <i class="fas fa-plus mr-1"></i> Direct Checkin
                </button>
                <button class="btn btn-outline-danger btn-sm px-3" onclick="downloadTablePDF()" style="height:38px;">
                    <i class="fas fa-file-pdf mr-1"></i> Download PDF
                </button>
            </div>
            <div class="d-none d-md-block text-muted font-weight-bold">Reservation Records</div>
        </div>

        <div class="table-responsive" id="table-to-export">
            <table class="table table-hover mb-0" id="resTable">
                <thead>
                    <tr>
                        <th class="pl-4">SL</th>
                        <th>Booking No.</th>
                        <th>Room Type</th>
                        <th>Room No</th>
                        <th>Name</th>
                        <th>Phone</th>
                        <th>Check In</th>
                        <th>Check Out</th>
                        <th>Status</th>
                        <th>Payment</th>
                        <th class="text-center no-export">Action</th>
                    </tr>
                </thead>
                <tbody>
                    <%
                        try {
                            Class.forName(driver);
                            Connection con = DriverManager.getConnection(dbUrl, dbUser, dbPass);
                            Statement stCount = con.createStatement();
                            ResultSet rsCount = stCount.executeQuery("SELECT COUNT(*) FROM reservation");
                            if(rsCount.next()) totalRecords = rsCount.getInt(1);

                            PreparedStatement ps = con.prepareStatement("SELECT * FROM reservation ORDER BY id DESC LIMIT ? OFFSET ?");
                            ps.setInt(1, limit);
                            ps.setInt(2, offset);
                            ResultSet rs = ps.executeQuery();
                            
                            int sl = offset + 1;
                            while(rs.next()) {
                                int id = rs.getInt("id");
                                String bNo = rs.getString("booking_number");
                    %>
                    <tr id="row-<%= id %>">
                        <td class="pl-4 text-muted"><%= sl++ %></td>
                        <td class="font-weight-bold text-primary"><%= bNo %></td>
                        <td><%= rs.getString("room_type") %></td>
                        <td class="font-weight-bold"><%= rs.getString("room_no") %></td>
                        <td><%= rs.getString("customer_name") %></td>
                        <td><%= rs.getString("phone") %></td>
                        <td><small><%= rs.getString("check_in") %></small></td>
                        <td><small><%= rs.getString("check_out") %></small></td>
                        <td><span class="badge badge-light border"><%= rs.getString("booking_status") %></span></td>
                        <td><span class="badge badge-<%= "Success".equalsIgnoreCase(rs.getString("payment_status")) ? "success" : "warning" %>"><%= rs.getString("payment_status") %></span></td>
                        <td class="text-center no-export">
                            <div class="btn-group">
                                <button class="btn btn-info btn-sm" onclick="editRes('<%=id%>','<%=rs.getString("room_type")%>','<%=rs.getString("room_no")%>','<%=rs.getString("customer_name")%>','<%=rs.getString("phone")%>','<%=rs.getString("check_in")%>','<%=rs.getString("check_out")%>','<%=rs.getString("payment_status")%>','<%=rs.getString("booking_status")%>')">
                                    <i class="fas fa-edit"></i>
                                </button>
                                <button class="btn btn-dark btn-sm" onclick="downloadSingleResPDF(<%= id %>, '<%= bNo %>')">
                                    <i class="fas fa-download"></i>
                                </button>
                                <a href="reservation.jsp?deleteId=<%= id %>" class="btn btn-danger btn-sm" onclick="return confirm('Delete this record?')">
                                    <i class="fas fa-trash"></i>
                                </a>
                            </div>
                        </td>
                    </tr>
                    <% } con.close(); } catch(Exception e) { out.println("<tr><td colspan='11' class='text-center'>No records found.</td></tr>"); } %>
                </tbody>
            </table>
        </div>

        <div class="p-3 bg-white d-flex justify-content-between align-items-center border-top">
            <% int totalPages = (int) Math.ceil((double) totalRecords / limit); %>
            <div class="text-muted small d-none d-sm-block">
                Showing <span class="font-weight-bold"><%= (offset + 1) %></span> to 
                <span class="font-weight-bold"><%= Math.min(offset + limit, totalRecords) %></span> of 
                <span class="font-weight-bold"><%= totalRecords %></span> entries
            </div>
            
            <nav aria-label="Page navigation" class="w-100 w-sm-auto">
                <ul class="pagination modern-pagination mb-0">
                    <li class="page-item <%= (currentPage <= 1) ? "disabled" : "" %>">
                        <a class="page-link btn-nav" href="reservation.jsp?page=<%= currentPage - 1 %>">
                            <i class="fas fa-arrow-left mr-1"></i> Prev
                        </a>
                    </li>

                    <%
                        int startPage = Math.max(1, currentPage - 1);
                        int endPage = Math.min(totalPages, currentPage + 1);

                        if (startPage > 1) {
                    %>
                        <li class="page-item"><a class="page-link" href="reservation.jsp?page=1">1</a></li>
                        <% if (startPage > 2) { %><li class="page-item disabled"><span class="page-link">...</span></li><% } %>
                    <%
                        }

                        for (int i = startPage; i <= endPage; i++) {
                    %>
                        <li class="page-item <%= (i == currentPage) ? "active" : "" %>">
                            <a class="page-link" href="reservation.jsp?page=<%= i %>"><%= i %></a>
                        </li>
                    <%
                        }

                        if (endPage < totalPages) {
                    %>
                        <% if (endPage < totalPages - 1) { %><li class="page-item disabled"><span class="page-link">...</span></li><% } %>
                        <li class="page-item"><a class="page-link" href="reservation.jsp?page=<%= totalPages %>"><%= totalPages %></a></li>
                    <%
                        }
                    %>

                    <li class="page-item <%= (currentPage >= totalPages) ? "disabled" : "" %>">
                        <a class="page-link btn-nav" href="reservation.jsp?page=<%= currentPage + 1 %>">
                            Next <i class="fas fa-arrow-right ml-1"></i>
                        </a>
                    </li>
                </ul>
            </nav>
        </div>
    </div>
</div>

<div class="modal fade" id="addReservationModal" tabindex="-1" role="dialog">
    <div class="modal-dialog" role="document">
        <div class="modal-content">
            <div class="modal-header"><h5 class="modal-title">Direct Checkin</h5><button type="button" class="close" data-dismiss="modal">&times;</button></div>
            <form method="POST">
                <div class="modal-body">
                    <div class="form-group"><label>Customer Name</label><input type="text" name="customer_name" class="form-control" required></div>
                    <div class="form-row">
                        <div class="form-group col-md-6"><label>Room Type</label>
                            <select name="room_type" class="form-control">
                                <option>Single Room</option>
                                <option>Deluxe Double</option>
                                <option>Royal Suite</option>
                                <option>Executive Suite</option>
                            </select>
                        </div>
                        <div class="form-group col-md-6"><label>Room No</label><input type="text" name="room_no" class="form-control"></div>
                    </div>
                    <div class="form-group"><label>Phone</label><input type="text" name="phone" class="form-control"></div>
                    <div class="form-row">
                        <div class="form-group col-6"><label>Check In</label><input type="datetime-local" name="check_in" class="form-control"></div>
                        <div class="form-group col-6"><label>Check Out</label><input type="datetime-local" name="check_out" class="form-control"></div>
                    </div>
                    <div class="form-group"><label>Payment Status</label>
                        <select name="payment_status" class="form-control"><option>Pending</option><option>Success</option></select>
                    </div>
                </div>
                <div class="modal-footer"><button type="submit" name="addReservation" value="1" class="btn btn-success btn-block">Confirm Check In</button></div>
            </form>
        </div>
    </div>
</div>

<div class="modal fade" id="editResModal" tabindex="-1" role="dialog">
    <div class="modal-dialog" role="document">
        <div class="modal-content">
            <div class="modal-header"><h5 class="modal-title">Edit Reservation</h5><button type="button" class="close" data-dismiss="modal">&times;</button></div>
            <form method="POST">
                <input type="hidden" name="id" id="edit_id">
                <div class="modal-body">
                    <div class="form-group"><label>Customer Name</label><input type="text" name="customer_name" id="edit_name" class="form-control"></div>
                    <div class="form-row">
                        <div class="form-group col-md-6"><label>Room Type</label>
                            <select name="room_type" id="edit_type" class="form-control">
                                <option>Single Room</option>
                                <option>Deluxe Double</option>
                                <option>Royal Suite</option>
                                <option>Executive Suite</option>
                            </select>
                        </div>
                        <div class="form-group col-md-6"><label>Room No</label><input type="text" name="room_no" id="edit_no" class="form-control"></div>
                    </div>
                    <div class="form-group"><label>Phone</label><input type="text" name="phone" id="edit_phone" class="form-control"></div>
                    <div class="form-row">
                        <div class="form-group col-md-6"><label>Booking Status</label>
                            <select name="booking_status" id="edit_status" class="form-control">
                                <option>Pending</option>
                                <option>Check In</option>
                                <option>Check Out</option>
                                <option>Cancelled</option>
                            </select>
                        </div>
                        <div class="form-group col-md-6"><label>Payment Status</label>
                            <select name="payment_status" id="edit_pay" class="form-control"><option>Pending</option><option>Success</option></select>
                        </div>
                    </div>
                </div>
                <div class="modal-footer"><button type="submit" name="updateReservation" value="1" class="btn btn-primary btn-block">Update Reservation</button></div>
            </form>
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
                            <button class="btn btn-outline-primary mr-2" onclick="downloadDayClosePDF()">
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
<script src="https://cdn.jsdelivr.net/npm/bootstrap@4.5.2/dist/js/bootstrap.bundle.min.js"></script>
<script src="https://cdnjs.cloudflare.com/ajax/libs/html2pdf.js/0.10.1/html2pdf.bundle.min.js"></script>

<script>
    function toggleSidebar() { $('#sidebar').toggleClass('active'); }
    
    function logout() {
        if (confirm("Are you sure you want to logout?")) {
            sessionStorage.clear();
            localStorage.clear();
            window.location.replace("login.jsp");
        }
    }

    function updateClock() { 
        document.getElementById('clock').innerText = new Date().toLocaleTimeString('en-GB');
    }
    setInterval(updateClock, 1000); updateClock();

    function applyFilters() {
        var searchVal = $('#tableSearch').val().toLowerCase();
        var typeVal = $('#typeFilter').val().toLowerCase();
        var statusVal = $('#statusFilter').val().toLowerCase();

        $("#resTable tbody tr").filter(function() {
            var rowText = $(this).text().toLowerCase();
            var rowType = $(this).find('td:eq(2)').text().toLowerCase();
            var rowStatus = $(this).find('td:eq(8)').text().toLowerCase();
            
            var matchSearch = searchVal === "" || rowText.indexOf(searchVal) > -1;
            var matchType = typeVal === "" || rowType.indexOf(typeVal) > -1;
            var matchStatus = statusVal === "" || rowStatus.indexOf(statusVal) > -1;
            
            $(this).toggle(matchSearch && matchType && matchStatus);
        });
    }

    $('#tableSearch').on('keyup', applyFilters);
    $('#typeFilter, #statusFilter').on('change', applyFilters);

    function editRes(id, type, no, name, phone, inDate, outDate, pay, status) {
        $('#edit_id').val(id); $('#edit_type').val(type); $('#edit_no').val(no);
        $('#edit_name').val(name); $('#edit_phone').val(phone); 
        $('#edit_pay').val(pay); $('#edit_status').val(status); $('#editResModal').modal('show');
    }

    async function downloadSingleResPDF(id, bookingNo) {
        const btn = event.currentTarget;
        const originalHtml = btn.innerHTML;
        btn.innerHTML = '<i class="fas fa-spinner fa-spin"></i>';
        btn.disabled = true;

        const row = document.getElementById('row-' + id);
        const timestamp = new Date().toLocaleString();
        
        const content = '<div style="padding: 40px; font-family: sans-serif; color: #333;">' +
            '<div style="text-align: center; border-bottom: 2px solid #28a745; padding-bottom: 10px; margin-bottom: 30px;">' +
            '<h1 style="color: #28a745; margin: 0;">XAIN HOTEL</h1>' +
            '<p style="color: #666;">Official Reservation Receipt</p>' +
            '</div>' +
            '<h3 style="border-left: 4px solid #28a745; padding-left: 10px;">Booking Details: ' + bookingNo + '</h3>' +
            '<table style="width: 100%; border-collapse: collapse; margin-top: 20px;">' +
            '<tr style="background: #f8f9fa;"><td style="padding: 12px; border: 1px solid #ddd; font-weight: bold; width: 30%;">Guest Name</td><td style="padding: 12px; border: 1px solid #ddd;">' + row.cells[4].innerText + '</td></tr>' +
            '<tr><td style="padding: 12px; border: 1px solid #ddd; font-weight: bold;">Room Type</td><td style="padding: 12px; border: 1px solid #ddd;">' + row.cells[2].innerText + '</td></tr>' +
            '<tr style="background: #f8f9fa;"><td style="padding: 12px; border: 1px solid #ddd; font-weight: bold;">Room No</td><td style="padding: 12px; border: 1px solid #ddd;">' + row.cells[3].innerText + '</td></tr>' +
            '<tr><td style="padding: 12px; border: 1px solid #ddd; font-weight: bold;">Phone</td><td style="padding: 12px; border: 1px solid #ddd;">' + row.cells[5].innerText + '</td></tr>' +
            '<tr style="background: #f8f9fa;"><td style="padding: 12px; border: 1px solid #ddd; font-weight: bold;">Check In</td><td style="padding: 12px; border: 1px solid #ddd;">' + row.cells[6].innerText + '</td></tr>' +
            '<tr><td style="padding: 12px; border: 1px solid #ddd; font-weight: bold;">Check Out</td><td style="padding: 12px; border: 1px solid #ddd;">' + row.cells[7].innerText + '</td></tr>' +
            '<tr style="background: #f8f9fa;"><td style="padding: 12px; border: 1px solid #ddd; font-weight: bold;">Payment Status</td><td style="padding: 12px; border: 1px solid #ddd; color: #28a745; font-weight: bold;">' + row.cells[9].innerText + '</td></tr>' +
            '</table>' +
            '<div style="margin-top: 50px; text-align: right; font-size: 12px; color: #999;">' +
            '<p>Report Generated On: ' + timestamp + '</p>' +
            '<p>XainHotel Management System</p>' +
            '</div></div>';

        try {
            await html2pdf().set({
                margin: 15, filename: 'Invoice_' + bookingNo + '.pdf',
                html2canvas: { scale: 3 }, jsPDF: { format: 'a4', orientation: 'portrait' }
            }).from(content).save();
        } catch (e) { console.error(e); }
        finally { btn.innerHTML = originalHtml; btn.disabled = false; }
    }

    function downloadTablePDF() {
        const element = document.getElementById('table-to-export');
        html2pdf().set({
            margin: 10, filename: 'Full_Reservation_List.pdf',
            html2canvas: { scale: 2, ignoreElements: el => el.classList.contains('no-export') },
            jsPDF: { orientation: 'landscape' }
        }).from(element).save();
    }

    function downloadDayClosePDF() {
        const element = document.getElementById('day-close-content');
        const opt = {
            margin: 15, filename: 'XainHotel_Day_Close_Report.pdf',
            image: { type: 'jpeg', quality: 0.98 },
            html2canvas: { scale: 2, ignoreElements: (el) => el.classList.contains('no-pdf') },
            jsPDF: { unit: 'mm', format: 'a4', orientation: 'portrait' }
        };
        html2pdf().set(opt).from(element).save();
    }

    function confirmDayClose() {
        if(confirm("Are you sure you want to close the day? This will finalize all current records.")) {
            alert("Day Closed Successfully!");
            $('#dayCloseModal').modal('hide');
        }
    }
</script>
</body>
</html>
<%@ page import="java.sql.*" %>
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
            PreparedStatement ps = con.prepareStatement("DELETE FROM financial_years WHERE id = ?");
            ps.setInt(1, Integer.parseInt(deleteId));
            ps.executeUpdate();
            con.close();
            response.sendRedirect("account.jsp?status=deleted");
            return; 
        } catch (Exception e) { e.printStackTrace(); }
    }

    // Handle Add Action
    if ("POST".equalsIgnoreCase(request.getMethod()) && request.getParameter("addFY") != null) {
        try {
            Class.forName(driver);
            Connection con = DriverManager.getConnection(dbUrl, dbUser, dbPass);
            String sql = "INSERT INTO financial_years (title, from_date, to_date, status) VALUES (?, ?, ?, ?)";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, request.getParameter("title"));
            ps.setString(2, request.getParameter("fromDate"));
            ps.setString(3, request.getParameter("toDate"));
            ps.setString(4, request.getParameter("status"));
            ps.executeUpdate();
            con.close();
            response.sendRedirect("account.jsp?status=added");
            return;
        } catch (Exception e) { e.printStackTrace(); }
    }

    // Handle Update Action
    if ("POST".equalsIgnoreCase(request.getMethod()) && request.getParameter("updateFY") != null) {
        try {
            Class.forName(driver);
            Connection con = DriverManager.getConnection(dbUrl, dbUser, dbPass);
            String sql = "UPDATE financial_years SET title=?, from_date=?, to_date=?, status=? WHERE id=?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, request.getParameter("title"));
            ps.setString(2, request.getParameter("fromDate"));
            ps.setString(3, request.getParameter("toDate"));
            ps.setString(4, request.getParameter("status"));
            ps.setInt(5, Integer.parseInt(request.getParameter("id")));
            ps.executeUpdate();
            con.close();
            response.sendRedirect("account.jsp?status=updated");
            return;
        } catch (Exception e) { e.printStackTrace(); }
    }

    // Handle Fetching for Edit
    String editId = request.getParameter("editId");
    String eTitle = "", eFrom = "", eTo = "", eStatus = "Active";
    if (editId != null) {
        try {
            Class.forName(driver);
            Connection con = DriverManager.getConnection(dbUrl, dbUser, dbPass);
            PreparedStatement ps = con.prepareStatement("SELECT * FROM financial_years WHERE id = ?");
            ps.setInt(1, Integer.parseInt(editId));
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                eTitle = rs.getString("title");
                eFrom = rs.getString("from_date");
                eTo = rs.getString("to_date");
                eStatus = rs.getString("status");
            }
            con.close();
        } catch (Exception e) { e.printStackTrace(); }
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>XainHotel - Account Management</title>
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
        
        .sidebar { 
            height: 100vh; 
            background: var(--dark-bg); 
            width: var(--sidebar-width); 
            position: fixed; 
            left: 0; top: 0;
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
            background: var(--primary-green) !important; 
            color: #fff !important; 
        }

        .main-content { 
            margin-left: var(--sidebar-width); 
            padding: 30px; 
            transition: all 0.3s ease; 
        }
        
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

        .card { 
            border: none; 
            border-radius: 8px; 
            box-shadow: 0 4px 6px rgba(0,0,0,0.05); 
            margin-bottom: 20px;
        }
        
        .btn-sm { border-radius: 4px; padding: 5px 12px; }

        .table thead th { 
            background: #f8f9fa; 
            border-top: none; 
            text-transform: uppercase; 
            font-size: 11px; 
            letter-spacing: 1px;
            color: #888;
        }

        /* Modern Pagination Styles */
        .modern-pagination .page-link {
            border: none;
            margin: 0 3px;
            border-radius: 50% !important;
            width: 36px;
            height: 36px;
            display: flex;
            align-items: center;
            justify-content: center;
            color: #555;
            font-weight: 500;
            transition: all 0.3s;
        }
        .modern-pagination .page-item.active .page-link {
            background-color: var(--primary-green);
            color: white;
            box-shadow: 0 4px 10px rgba(40, 167, 69, 0.3);
        }
        .modern-pagination .page-item.disabled .page-link {
            background: transparent;
            color: #ccc;
        }
        .modern-pagination .page-link:hover:not(.active) {
            background-color: #e9ecef;
            color: var(--primary-green);
        }
        .modern-pagination .btn-nav {
            border-radius: 20px !important;
            width: auto !important;
            padding: 0 15px !important;
        }

        /* RESPONSIVE PAGINATION CHANGES */
        @media (max-width: 576px) {
            .modern-pagination .page-item:not(.disabled):not(:first-child):not(:last-child) {
                display: none; /* Hide page numbers on mobile */
            }
            .modern-pagination {
                width: 100%;
                justify-content: space-between;
            }
            .modern-pagination .btn-nav {
                flex: 1;
                text-align: center;
                margin: 0 5px;
            }
        }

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

        @media (max-width: 992px) {
            .sidebar { left: -240px; }
            .sidebar.active { left: 0; box-shadow: 5px 0 15px rgba(0,0,0,0.3); }
            .main-content { margin-left: 0; padding: 20px; }
            .mobile-header { display: flex; }
            .top-bar { flex-direction: column; gap: 15px; text-align: center; }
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
        <a class="nav-link" href="admin.jsp"><i class="fas fa-home mr-2"></i> Dashboard</a>
        <a class="nav-link active" href="account.jsp"><i class="fas fa-university mr-2"></i> Account</a>
        <a class="nav-link" href="customer.jsp"><i class="fas fa-users mr-2"></i> Customer</a>
        <a class="nav-link" href="reservation.jsp"><i class="fas fa-bed mr-2"></i> Room Reservation</a>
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

    <div class="card p-4">
        <div class="d-flex justify-content-between align-items-center mb-4">
            <h5 class="mb-0 font-weight-bold"><%= (editId != null) ? "Edit Financial Year" : "Financial Year Setup" %></h5>
            <i class="fas fa-calendar-alt text-success fa-lg"></i>
        </div>
        <form method="POST" action="account.jsp">
            <input type="hidden" name="id" value="<%= (editId != null ? editId : "") %>">
            <div class="row">
                <div class="col-md-3 form-group">
                    <label class="small font-weight-bold text-muted">YEAR TITLE</label>
                    <input type="text" name="title" class="form-control" value="<%= eTitle %>" placeholder="e.g. 2025-2026" required>
                </div>
                <div class="col-md-3 form-group">
                    <label class="small font-weight-bold text-muted">FROM DATE</label>
                    <input type="date" name="fromDate" class="form-control" value="<%= eFrom %>" required>
                </div>
                <div class="col-md-3 form-group">
                    <label class="small font-weight-bold text-muted">TO DATE</label>
                    <input type="date" name="toDate" class="form-control" value="<%= eTo %>" required>
                </div>
                <div class="col-md-3 form-group">
                    <label class="small font-weight-bold text-muted">STATUS</label>
                    <select name="status" class="form-control">
                        <option value="Active" <%= eStatus.equals("Active") ? "selected" : "" %>>Active</option>
                        <option value="InActive" <%= eStatus.equals("InActive") ? "selected" : "" %>>InActive</option>
                    </select>
                </div>
            </div>
            <div class="text-right">
                <% if(editId != null) { %>
                    <a href="account.jsp" class="btn btn-light btn-sm mr-2">Cancel</a>
                    <button type="submit" name="updateFY" value="1" class="btn btn-primary btn-sm px-4">Update Year</button>
                <% } else { %>
                    <button type="submit" name="addFY" value="1" class="btn btn-success btn-sm px-4">Create Year</button>
                <% } %>
            </div>
        </form>
    </div>

    <div class="card p-0 overflow-hidden">
        <div class="p-3 bg-white border-bottom d-flex justify-content-between align-items-center">
            <input type="text" id="tableSearch" class="form-control form-control-sm w-25" placeholder="Search years...">
            <button class="btn btn-outline-danger btn-sm" onclick="downloadTablePDF()">
                <i class="fas fa-file-pdf mr-1"></i> Download PDF
            </button>
        </div>
        <div class="table-responsive" id="table-to-export">
            <table class="table table-hover mb-0" id="financialTable">
                <thead>
                    <tr>
                        <th class="pl-4">#</th>
                        <th>Year Title</th>
                        <th>Start Date</th>
                        <th>End Date</th>
                        <th>Status</th>
                        <th class="text-center no-export">Action</th>
                    </tr>
                </thead>
                <tbody>
                    <%
                        try {
                            Class.forName(driver);
                            Connection con = DriverManager.getConnection(dbUrl, dbUser, dbPass);
                            Statement stCount = con.createStatement();
                            ResultSet rsCount = stCount.executeQuery("SELECT COUNT(*) FROM financial_years");
                            if(rsCount.next()) totalRecords = rsCount.getInt(1);
                            
                            PreparedStatement ps = con.prepareStatement("SELECT * FROM financial_years ORDER BY id DESC LIMIT ? OFFSET ?");
                            ps.setInt(1, limit);
                            ps.setInt(2, offset);
                            ResultSet rs = ps.executeQuery();
                            
                            int count = offset + 1;
                            while(rs.next()) {
                                int id = rs.getInt("id");
                                String title = rs.getString("title");
                                String status = rs.getString("status");
                    %>
                    <tr id="row-<%= id %>">
                        <td class="pl-4 text-muted"><%= count++ %></td>
                        <td class="font-weight-bold text-dark"><%= title %></td>
                        <td><%= rs.getString("from_date") %></td>
                        <td><%= rs.getString("to_date") %></td>
                        <td>
                            <span class="badge badge-pill <%= status.equals("Active") ? "badge-success" : "badge-secondary" %> p-1 px-2">
                                <%= status %>
                            </span>
                        </td>
                        <td class="text-center no-export">
                            <a href="account.jsp?editId=<%= id %>" class="btn btn-info btn-sm mx-1"><i class="fas fa-pencil-alt"></i></a>
                            <button class="btn btn-dark btn-sm mx-1" onclick="downloadSingleFYPDF('<%= title %>', '<%= rs.getString("from_date") %>', '<%= rs.getString("to_date") %>', '<%= status %>')"><i class="fas fa-download"></i></button>
                            <a href="account.jsp?deleteId=<%= id %>" class="btn btn-danger btn-sm mx-1" onclick="return confirm('Delete this record?')"><i class="fas fa-trash"></i></a>
                        </td>
                    </tr>
                    <% } con.close(); } catch(Exception e) { out.println("<tr><td colspan='6' class='text-center p-4'>No Records Found</td></tr>"); } %>
                </tbody>
            </table>
        </div>
        
        <div class="p-3 bg-white d-flex justify-content-between align-items-center border-top">
            <% 
                int totalPages = (int) Math.ceil((double) totalRecords / limit);
            %>
            <div class="text-muted small d-none d-sm-block">
                Showing <span class="font-weight-bold"><%= (offset + 1) %></span> to 
                <span class="font-weight-bold"><%= Math.min(offset + limit, totalRecords) %></span> of 
                <span class="font-weight-bold"><%= totalRecords %></span> entries
            </div>
            
            <nav aria-label="Page navigation" class="w-100 w-sm-auto">
                <ul class="pagination modern-pagination mb-0">
                    <li class="page-item <%= (currentPage <= 1) ? "disabled" : "" %>">
                        <a class="page-link btn-nav" href="account.jsp?page=<%= currentPage - 1 %>">
                            <i class="fas fa-arrow-left mr-1"></i> Prev
                        </a>
                    </li>

                    <%
                        int startPage = Math.max(1, currentPage - 1);
                        int endPage = Math.min(totalPages, currentPage + 1);

                        if (startPage > 1) {
                    %>
                        <li class="page-item"><a class="page-link" href="account.jsp?page=1">1</a></li>
                        <% if (startPage > 2) { %><li class="page-item disabled"><span class="page-link">...</span></li><% } %>
                    <%
                        }

                        for (int i = startPage; i <= endPage; i++) {
                    %>
                        <li class="page-item <%= (i == currentPage) ? "active" : "" %>">
                            <a class="page-link" href="account.jsp?page=<%= i %>"><%= i %></a>
                        </li>
                    <%
                        }

                        if (endPage < totalPages) {
                    %>
                        <% if (endPage < totalPages - 1) { %><li class="page-item disabled"><span class="page-link">...</span></li><% } %>
                        <li class="page-item"><a class="page-link" href="account.jsp?page=<%= totalPages %>"><%= totalPages %></a></li>
                    <%
                        }
                    %>

                    <li class="page-item <%= (currentPage >= totalPages) ? "disabled" : "" %>">
                        <a class="page-link btn-nav" href="account.jsp?page=<%= currentPage + 1 %>">
                            Next <i class="fas fa-arrow-right ml-1"></i>
                        </a>
                    </li>
                </ul>
            </nav>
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

    function updateClock() { 
        const now = new Date();
        $('#clock').text(now.toLocaleTimeString('en-GB'));
    }
    setInterval(updateClock, 1000);
    updateClock();

    $('#tableSearch').on('keyup', function() {
        var value = $(this).val().toLowerCase();
        $("#financialTable tbody tr").filter(function() {
            $(this).toggle($(this).text().toLowerCase().indexOf(value) > -1)
        });
    });

    async function downloadSingleFYPDF(title, from, to, status) {
        const btn = event.currentTarget;
        const originalHtml = btn.innerHTML;
        btn.innerHTML = '<i class="fas fa-spinner fa-spin"></i>';
        btn.disabled = true;

        const timestamp = new Date().toLocaleString();
        const statusColor = (status === 'Active') ? '#28a745' : '#6c757d';
        
        const content = '<div style="padding: 40px; font-family: sans-serif; color: #333;">' +
            '<div style="text-align: center; border-bottom: 2px solid #28a745; padding-bottom: 10px; margin-bottom: 30px;">' +
            '<h1 style="color: #28a745; margin: 0;">XAIN HOTEL</h1>' +
            '<p style="color: #666;">Financial Record Report</p>' +
            '</div>' +
            '<h3 style="border-left: 4px solid #28a745; padding-left: 10px;">Year Details: ' + title + '</h3>' +
            '<table style="width: 100%; border-collapse: collapse; margin-top: 20px;">' +
            '<tr style="background: #f8f9fa;"><td style="padding: 12px; border: 1px solid #ddd; font-weight: bold;">Title</td><td style="padding: 12px; border: 1px solid #ddd;">' + title + '</td></tr>' +
            '<tr><td style="padding: 12px; border: 1px solid #ddd; font-weight: bold;">From Date</td><td style="padding: 12px; border: 1px solid #ddd;">' + from + '</td></tr>' +
            '<tr style="background: #f8f9fa;"><td style="padding: 12px; border: 1px solid #ddd; font-weight: bold;">To Date</td><td style="padding: 12px; border: 1px solid #ddd;">' + to + '</td></tr>' +
            '<tr><td style="padding: 12px; border: 1px solid #ddd; font-weight: bold;">Status</td><td style="padding: 12px; border: 1px solid #ddd;"><span style="color:' + statusColor + '; font-weight: bold;">' + status + '</span></td></tr>' +
            '</table>' +
            '<div style="margin-top: 50px; text-align: right; font-size: 12px; color: #999;">' +
            '<p>Report Generated On: ' + timestamp + '</p>' +
            '<p>XainHotel Management System</p>' +
            '</div></div>';

        const opt = {
            margin: 0,
            filename: 'FY_' + title + '.pdf',
            image: { type: 'jpeg', quality: 0.98 },
            html2canvas: { scale: 3, useCORS: true },
            jsPDF: { unit: 'mm', format: 'a4', orientation: 'portrait' }
        };

        try {
            await html2pdf().set(opt).from(content).save();
        } catch (error) {
            console.error("PDF Generation failed", error);
        } finally {
            btn.innerHTML = originalHtml;
            btn.disabled = false;
        }
    }

    async function downloadTablePDF() {
        const element = document.getElementById('table-to-export');
        const opt = {
            margin: 10,
            filename: 'Full_Account_Report.pdf',
            html2canvas: { scale: 2, ignoreElements: function(el){ return el.classList.contains('no-export'); } },
            jsPDF: { unit: 'mm', format: 'a4', orientation: 'landscape' }
        };
        await html2pdf().set(opt).from(element).save();
    }

    // Day Close Scripts
    function downloadDayClosePDF() {
        const element = document.getElementById('day-close-content');
        const opt = {
            margin: 15,
            filename: 'XainHotel_Day_Close_Report.pdf',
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

    function logout() {
        if (confirm("Are you sure you want to logout?")) {
            sessionStorage.clear();
            localStorage.clear();
            window.location.replace("login.jsp");
        }
    }
</script>
</body>
</html>
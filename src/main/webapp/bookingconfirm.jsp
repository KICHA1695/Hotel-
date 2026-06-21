<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.UUID" %>
<%
    // Generate a random unique Receipt/Booking ID
    String bookingId = "BK-" + UUID.randomUUID().toString().substring(0, 8).toUpperCase();
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Booking Confirmation</title>

    <script src="https://cdnjs.cloudflare.com/ajax/libs/html2pdf.js/0.10.1/html2pdf.bundle.min.js"></script>

    <style>
        body {
            font-family: 'Segoe UI', Arial, sans-serif;
            background: #f4f6f9;
            display: flex;
            justify-content: center;
            padding: 50px;
        }

        .confirm-card {
            background: #ffffff;
            padding: 40px;
            border-radius: 12px;
            width: 650px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.1);
        }

        h2 {
            text-align: center;
            color: #198754;
            border-bottom: 3px solid #198754;
            padding-bottom: 10px;
        }

        .detail-row {
            display: flex;
            justify-content: space-between;
            padding: 12px 0;
            border-bottom: 1px solid #eaeaea;
        }

        .label {
            font-weight: 600;
            color: #555;
        }

        .value {
            color: #111;
        }

        .btn-group {
            margin-top: 30px;
            text-align: center;
        }

        button {
            padding: 12px 30px;
            border-radius: 6px;
            border: none;
            font-size: 16px;
            font-weight: bold;
            cursor: pointer;
            margin: 5px;
            transition: background 0.3s;
        }

        .btn-download {
            background: #198754;
            color: white;
            width: 100%;
        }

        .btn-download:hover {
            background: #146c43;
        }
        
        .id-highlight {
            color: #0d6efd;
            font-weight: bold;
        }
    </style>
</head>

<body>

<div class="confirm-card" id="receipt-content">
    <h2>Booking Confirmed</h2>

    <div class="detail-row">
        <span class="label">Receipt ID</span>
        <span class="value id-highlight"><%= bookingId %></span>
    </div>

    <div class="detail-row">
        <span class="label">Guest Name</span>
        <span class="value">${param.fullName}</span>
    </div>

    <div class="detail-row">
        <span class="label">Email</span>
        <span class="value">${param.email}</span>
    </div>

    <div class="detail-row">
        <span class="label">Phone</span>
        <span class="value">${param.phone}</span>
    </div>

    <div class="detail-row">
        <span class="label">Booking Date</span>
        <span class="value">${param.bookingDate}</span>
    </div>

    <div class="detail-row">
        <span class="label">Arrival Time</span>
        <span class="value">${param.bookingTime}</span>
    </div>

    <div class="detail-row">
        <span class="label">Room Type</span>
        <span class="value">${param.roomType}</span>
    </div>

    <div class="detail-row">
        <span class="label">Number of Rooms</span>
        <span class="value">${param.quantity}</span>
    </div>

    <div class="detail-row">
        <span class="label">Address</span>
        <span class="value">${param.address}</span>
    </div>

    <div class="detail-row">
        <span class="label">Additional Members</span>
        <span class="value">${param.members}</span>
    </div>

    <div class="btn-group">
        <button type="button" class="btn-download" onclick="downloadPDF()">Download Receipt (PDF)</button>
    </div>
</div>

<script>
    function downloadPDF() {
        // Select the element to be printed
        const element = document.getElementById('receipt-content');
        
        // Hide the download button from the PDF output
        const btn = document.querySelector('.btn-group');
        btn.style.display = 'none';

        // Set configuration options
        const opt = {
            margin:       10,
            filename:     'Receipt_<%= bookingId %>.pdf',
            image:        { type: 'jpeg', quality: 0.98 },
            html2canvas:  { scale: 2, useCORS: true },
            jsPDF:        { unit: 'mm', format: 'a4', orientation: 'portrait' }
        };

        // Generate and save the PDF
        html2pdf().set(opt).from(element).save().then(() => {
            // Restore the button visibility after download starts
            btn.style.display = 'block';
        });
    }
</script>

</body>
</html>
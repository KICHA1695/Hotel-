<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    // Prevent browser from caching this page
    response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate"); // HTTP 1.1
    response.setHeader("Pragma", "no-cache"); // HTTP 1.0
    response.setDateHeader("Expires", 0); // Proxies
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Xain Hotel :: Log In</title>
    <style>
        :root {
            --primary-color: #28a745;
            --primary-hover: #218838;
            --bg-color: #f4f7f6;
            --text-dark: #333;
            --text-light: #666;
            --white: #ffffff;
            --border-color: #ddd;
        }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: var(--bg-color);
            margin: 0;
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
            padding: 20px; /* Prevents card from touching edges on mobile */
        }

        .login-card {
            background: var(--white);
            padding: 30px;
            border-radius: 8px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.08);
            width: 100%;
            max-width: 400px; /* Limits width on desktop */
            text-align: center;
        }

        h3 { 
            color: var(--text-dark); 
            margin-bottom: 10px; 
            font-weight: 600; 
        }

        p {
            color: var(--text-light);
            font-size: 0.95rem;
            margin-bottom: 25px;
        }

        .input-group { 
            text-align: left; 
            margin-bottom: 18px; 
        }

        label { 
            display: block; 
            font-weight: 600; 
            margin-bottom: 6px; 
            font-size: 14px; 
            color: var(--text-dark);
        }

        input[type="email"], input[type="password"] {
            width: 100%;
            padding: 12px;
            border: 1.5px solid var(--border-color);
            border-radius: 6px;
            box-sizing: border-box;
            font-size: 16px; /* Prevents iOS zoom-on-focus */
            transition: border-color 0.3s ease;
        }

        input:focus {
            outline: none;
            border-color: var(--primary-color);
        }

        .btn-login {
            width: 100%;
            background-color: var(--primary-color);
            color: white;
            padding: 14px;
            border: none;
            border-radius: 6px;
            font-size: 16px;
            font-weight: bold;
            cursor: pointer;
            margin-top: 10px;
            transition: background 0.3s ease;
        }

        .btn-login:hover {
            background-color: var(--primary-hover);
        }

        .forgot-pass { 
            display: block; 
            text-align: right; 
            color: var(--primary-color); 
            text-decoration: none; 
            margin: 12px 0; 
            font-size: 14px; 
        }

        /* Table Responsive container */
        .table-container {
            width: 100%;
            overflow-x: auto; /* Adds horizontal scroll for small screens */
            margin-top: 30px;
        }

        table { 
            width: 100%; 
            border-collapse: collapse; 
            font-size: 13px; 
            border: 1px solid var(--border-color); 
        }

        th, td { 
            border: 1px solid var(--border-color); 
            padding: 10px; 
            text-align: left; 
        }

        th { background-color: #f8f9fa; color: var(--text-dark); }

        .error-msg { 
            background-color: #fce4e4;
            color: #cc0000; 
            padding: 10px;
            border-radius: 4px;
            font-size: 13px; 
            margin-bottom: 15px; 
            border: 1px solid #f1aeb5;
        }

        /* MEDIA QUERIES */
        @media (max-width: 480px) {
            .login-card {
                padding: 20px;
            }
            
            h3 { font-size: 1.5rem; }
            
            /* Stack table content if screen is very narrow */
            table, thead, tbody, th, td, tr { 
                display: block; 
            }
            
            thead tr { position: absolute; top: -9999px; left: -9999px; }
            
            tr { border-bottom: 1px solid #ccc; margin-bottom: 10px; }
            
            td { 
                border: none;
                position: relative;
                padding-left: 50%; 
            }
            
            td:before { 
                position: absolute;
                left: 10px;
                width: 45%; 
                padding-right: 10px; 
                white-space: nowrap;
                font-weight: bold;
                content: attr(data-label); /* Custom labels for mobile */
            }
        }
    </style>
</head>
<body>

<div class="login-card">
    <h3>Xain Hotel</h3>
    <p>Sign in using your email address</p>
    
    <% if(request.getAttribute("error") != null) { %>
        <div class="error-msg"><%= request.getAttribute("error") %></div>
    <% } %>

    <form action="login" method="POST">
        <div class="input-group">
            <label>Your email</label>
            <input type="email" name="email" placeholder="Email" required>
        </div>
        <div class="input-group">
            <label>Password</label>
            <input type="password" name="password" placeholder="Password" required>
        </div>

        <a href="#" class="forgot-pass">Forgot Password?</a>
        <button type="submit" class="btn-login">Log In</button>
    </form>

    <div class="table-container">
        <table>
            <thead>
                <tr><th>Email</th><th>Password</th><th>Role</th></tr>
            </thead>
            <tbody>
                <tr>
                    <td data-label="Email">admin@gmail.com</td>
                    <td data-label="Password">123456</td>
                    <td data-label="Role">Super Admin</td>
                </tr>
                <tr>
                    <td data-label="Email">abdul@gmail.com</td>
                    <td data-label="Password">12345</td>
                    <td data-label="Role">Cashier</td>
                </tr>
                <tr>
                    <td data-label="Email">zahurul@gmail.com</td>
                    <td data-label="Password">12345</td>
                    <td data-label="Role">Manager</td>
                </tr>
            </tbody>
        </table>
    </div>
</div>

</body>
</html>
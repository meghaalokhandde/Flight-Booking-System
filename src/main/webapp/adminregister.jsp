<%@ page import="com.ruchi.util.HtmlUtil" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Register - SkyRoute</title>
    <link rel="stylesheet" href="css/style.css?v=4">
</head>
<body class="theme-admin">
<div class="auth-shell">
    <div class="auth-showcase admin">
        <div>
            <a class="brand" href="index.jsp" style="color:#fff;">
                <span class="brand-mark admin">&#128737;</span> SkyRoute Admin
            </a>
            <h1>Register a new Administrator.</h1>
            <p>An invite secret code is required to keep flight and transaction controls protected.</p>
        </div>
        <a href="index.jsp" style="color:rgba(255,255,255,0.8); text-decoration:none; font-size:13.5px; font-weight:600;">&larr; Back to Home</a>
    </div>

    <div class="auth-form-panel">
        <div class="auth-switch">
            <a href="adminlogin.jsp">Admin Login</a>
            <a class="active" href="adminregister.jsp">Register</a>
        </div>

        <h2>Admin Registration</h2>
        <p class="muted" style="font-size:14px; margin-bottom:22px;">Enter your credentials and secret code.</p>

        <% String msg = (String) request.getAttribute("msg");
            if (msg != null) { %>
        <div class="alert alert-error"><%= HtmlUtil.esc(msg) %></div>
        <% } %>

        <form action="RegisterServlet" method="post">
            <input type="hidden" name="role" value="admin">
            <div class="form-group">
                <label class="form-label" for="username">Admin Email / Username</label>
                <input type="text" id="username" name="username" required placeholder="admin2@flight.com">
            </div>
            <div class="form-group">
                <label class="form-label" for="password">Password</label>
                <input type="password" id="password" name="password" required minlength="4" placeholder="At least 4 characters">
            </div>
            <div class="form-group">
                <label class="form-label" for="confirmPassword">Confirm Password</label>
                <input type="password" id="confirmPassword" name="confirmPassword" required minlength="4" placeholder="Re-enter password">
            </div>
            <div class="form-group">
                <label class="form-label" for="adminCode">Admin Secret Code</label>
                <input type="password" id="adminCode" name="adminCode" required placeholder="Enter secret code">
            </div>
            <button type="submit" class="btn btn-danger btn-block mt-12">Create Admin Account</button>
        </form>

        <div class="demo-box mt-16">
            <strong>Secret Code:</strong> <code>ADMIN@2026</code>
        </div>
    </div>
</div>
</body>
</html>
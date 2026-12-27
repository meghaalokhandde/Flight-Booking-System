<%@ page import="com.ruchi.util.HtmlUtil" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Login - SkyRoute</title>
    <link rel="stylesheet" href="css/style.css?v=4">
</head>
<body class="theme-admin">
<div class="auth-shell">
    <div class="auth-showcase admin">
        <div>
            <a class="brand" href="index.jsp" style="color:#fff;">
                <span class="brand-mark admin">&#128737;</span> SkyRoute Admin
            </a>
            <h1>Operations Command Center.</h1>
            <p>Manage routes, update seat inventory, delete schedules, and monitor every payment and refund in real time.</p>
            <div class="auth-perks">
                <div class="auth-perk"><span>&#10003;</span> Role-protected administrator access</div>
                <div class="auth-perk"><span>&#10003;</span> Full flight CRUD with safe history retention</div>
                <div class="auth-perk"><span>&#10003;</span> Complete booking &amp; transaction ledger</div>
            </div>
        </div>
        <a href="index.jsp" style="color:rgba(255,255,255,0.8); text-decoration:none; font-size:13.5px; font-weight:600;">&larr; Back to Home</a>
    </div>

    <div class="auth-form-panel">
        <div class="auth-switch">
            <a class="active" href="adminlogin.jsp">Admin Login</a>
            <a href="adminregister.jsp">Register</a>
        </div>

        <h2>Admin Sign In</h2>
        <p class="muted" style="font-size:14px; margin-bottom:22px;">Authorized administrators only.</p>

        <% String msg = (String) request.getAttribute("msg");
            if (msg != null) { %>
        <div class="alert alert-error"><%= HtmlUtil.esc(msg) %></div>
        <% } %>
        <% String success = (String) request.getAttribute("success");
            if (success != null) { %>
        <div class="alert alert-success"><%= HtmlUtil.esc(success) %></div>
        <% } %>

        <form action="LoginServlet" method="post">
            <input type="hidden" name="expectedRole" value="admin">
            <div class="form-group">
                <label class="form-label" for="username">Admin Email / Username</label>
                <input type="text" id="username" name="username" required placeholder="admin@flight.com">
            </div>
            <div class="form-group">
                <label class="form-label" for="password">Password</label>
                <input type="password" id="password" name="password" required placeholder="Enter admin password">
            </div>
            <button type="submit" class="btn btn-dark btn-block mt-12">Sign In as Admin &rarr;</button>
        </form>

        <div class="demo-box mt-16">
            <strong>Demo Admin:</strong> <code>admin@flight.com</code> / <code>admin123</code>
        </div>
        <p class="text-center mt-16" style="font-size:13px;">
            Customer? <a href="customerlogin.jsp" style="color:#0d9488; font-weight:700; text-decoration:none;">Customer Login &rarr;</a>
        </p>
    </div>
</div>
</body>
</html>
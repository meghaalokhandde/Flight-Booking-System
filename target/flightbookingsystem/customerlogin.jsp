<%@ page import="com.ruchi.util.HtmlUtil" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Customer Login - Flight Booking System</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body class="bg-login">
<div class="center-screen">
    <div class="card auth-card">
        <h2 class="text-center" style="color:#2563eb;">Customer Login</h2>
        <p class="subtitle text-center">Sign in to search &amp; book your flights</p>

        <% String msg = (String) request.getAttribute("msg");
            if (msg != null) { %>
        <div class="alert alert-error"><%= HtmlUtil.esc(msg) %></div>
        <% } %>

        <% String success = (String) request.getAttribute("success");
            if (success != null) { %>
        <div class="alert alert-success"><%= HtmlUtil.esc(success) %></div>
        <% } %>

        <form action="LoginServlet" method="post">
            <input type="hidden" name="expectedRole" value="customer">
            <div class="form-group">
                <label for="username">Email / Username</label>
                <input type="text" id="username" name="username" required placeholder="e.g. user@flight.com">
            </div>
            <div class="form-group">
                <label for="password">Password</label>
                <input type="password" id="password" name="password" required placeholder="Enter password">
            </div>
            <button type="submit" class="btn btn-primary btn-block">Login as Customer</button>
        </form>

        <p class="text-center mt-16" style="font-size: 14px;">
            New customer? <a href="customerregister.jsp" style="color: #16a34a; font-weight: bold;">Create Customer Account</a>
        </p>
        <p class="text-center" style="font-size: 13px;">
            <a href="index.jsp" style="color: #475569;">&larr; Back to Portal</a>
            &nbsp;|&nbsp;
            <a href="adminlogin.jsp" style="color: #dc2626;">Admin Login</a>
        </p>
        <%@ page import="com.ruchi.util.HtmlUtil" %>
        <%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
        <!DOCTYPE html>
        <html lang="en">
        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>Customer Login - SkyRoute</title>
            <link rel="stylesheet" href="css/style.css?v=4">
        </head>
        <body>
        <div class="auth-shell">
            <div class="auth-showcase">
                <div>
                    <a class="brand" href="index.jsp" style="color:#fff;">
                        <span class="brand-mark" style="background:rgba(255,255,255,0.2);">&#9992;</span> SkyRoute
                    </a>
                    <h1>Your next trip starts right here.</h1>
                    <p>Log in to explore routes across India, lock your seats in seconds, and access your boarding pass anytime.</p>
                    <div class="auth-perks">
                        <div class="auth-perk"><span>&#10003;</span> Live seat availability &amp; fare calculator</div>
                        <div class="auth-perk"><span>&#10003;</span> UPI QR, Card &amp; Net Banking checkout</div>
                        <div class="auth-perk"><span>&#10003;</span> One-click cancellation &amp; refund tracking</div>
                    </div>
                </div>
                <a href="index.jsp" style="color:rgba(255,255,255,0.8); text-decoration:none; font-size:13.5px; font-weight:600;">&larr; Back to Home</a>
            </div>

            <div class="auth-form-panel">
                <div class="auth-switch">
                    <a class="active" href="customerlogin.jsp">Login</a>
                    <a href="customerregister.jsp">Sign Up</a>
                </div>

                <h2>Customer Login</h2>
                <p class="muted" style="font-size:14px; margin-bottom:22px;">Welcome back! Enter your account details.</p>

                <% String msg = (String) request.getAttribute("msg");
                    if (msg != null) { %>
                <div class="alert alert-error"><%= HtmlUtil.esc(msg) %></div>
                <% } %>
                <% String success = (String) request.getAttribute("success");
                    if (success != null) { %>
                <div class="alert alert-success"><%= HtmlUtil.esc(success) %></div>
                <% } %>

                <form action="LoginServlet" method="post">
                    <input type="hidden" name="expectedRole" value="customer">
                    <div class="form-group">
                        <label class="form-label" for="username">Email / Username</label>
                        <input type="text" id="username" name="username" required placeholder="user@flight.com">
                    </div>
                    <div class="form-group">
                        <label class="form-label" for="password">Password</label>
                        <input type="password" id="password" name="password" required placeholder="Enter your password">
                    </div>
                    <button type="submit" class="btn btn-teal btn-block mt-12">Login to SkyRoute &rarr;</button>
                </form>

                <div class="demo-box mt-16">
                    <strong>Demo Customer:</strong> <code>user@flight.com</code> / <code>user123</code>
                </div>
                <p class="text-center mt-16" style="font-size:13px;">
                    Are you an admin? <a href="adminlogin.jsp" style="color:#e11d48; font-weight:700; text-decoration:none;">Admin Login &rarr;</a>
                </p>
            </div>
        </div>
        </body>
        </html>
        <div class="demo-box">
            <strong>Demo Customer:</strong> <code>user@flight.com</code> / <code>user123</code>
        </div>
    </div>
</div>
</body>
</html>
<%@ page import="com.ruchi.util.HtmlUtil,java.util.Map" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    Map<String, Object> t = (Map<String, Object>) session.getAttribute("lastTicket");
    if (t == null) {
        response.sendRedirect(request.getContextPath() + "/MyBookingsServlet");
        return;
    }
    double totalAmount = ((Number) t.get("totalAmount")).doubleValue();
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Ticket Confirmed - SkyRoute</title>
    <link rel="stylesheet" href="css/style.css?v=4">
</head>
<body>
<div class="nav-shell no-print">
    <nav class="navbar">
        <a class="brand" href="customersection.jsp"><span class="brand-mark">&#9992;</span> SkyRoute</a>
        <div class="nav-links">
            <a href="customersection.jsp">Home</a>
            <a href="SearchFlightServlet">Search</a>
            <a href="MyBookingsServlet">My Trips</a>
            <a href="TransactionsServlet">Transactions</a>
        </div>
        <div class="nav-actions">
            <span class="nav-user"><%= HtmlUtil.esc(session.getAttribute("user")) %></span>
            <a href="LogoutServlet" class="btn btn-ghost-danger btn-sm">Logout</a>
        </div>
        <button type="button" class="nav-toggle" onclick="toggleNavMenu()" aria-label="Menu">&#9776;</button>
    </nav>
    <div id="navDrawer" class="nav-drawer">
        <a href="customersection.jsp">Home</a>
        <a href="SearchFlightServlet">Search Flights</a>
        <a href="MyBookingsServlet">My Trips</a>
        <a href="TransactionsServlet">Transactions</a>
        <a class="logout-link" href="LogoutServlet">Logout</a>
    </div>
</div>

<main class="page-wrap">
    <div class="stepper reveal no-print">
        <div class="step done"><div class="step-dot">1</div><span>Search</span></div>
        <div class="step-line done"></div>
        <div class="step done"><div class="step-dot">2</div><span>Choose Flight</span></div>
        <div class="step-line done"></div>
        <div class="step done"><div class="step-dot">3</div><span>Details</span></div>
        <div class="step-line done"></div>
        <div class="step done"><div class="step-dot">4</div><span>Payment</span></div>
        <div class="step-line done"></div>
        <div class="step active"><div class="step-dot">&#10003;</div><span>Ticket</span></div>
    </div>

    <div class="panel reveal" style="max-width:740px; margin:0 auto;">
        <div class="text-center">
            <svg class="checkmark" viewBox="0 0 52 52">
                <circle class="checkmark-circle" cx="26" cy="26" r="25" fill="none"/>
                <path class="checkmark-check" fill="none" d="M14 27l7 7 16-16"/>
            </svg>
            <h2 style="color:#0f766e;">Booking Confirmed!</h2>
            <p class="muted">Your e-ticket is ready. Have a safe flight!</p>
        </div>

        <div class="boarding-pass">
            <div class="bp-header">
                <span>&#9992; <%= HtmlUtil.esc(t.get("fname")) %></span>
                <span class="badge badge-green">CONFIRMED</span>
            </div>
            <div class="bp-route">
                <div><small>FROM</small><strong><%= HtmlUtil.esc(t.get("depart")) %></strong></div>
                <div style="color:#0d9488; font-weight:800;">&mdash;&#9992;&mdash;</div>
                <div><small>TO</small><strong><%= HtmlUtil.esc(t.get("dest")) %></strong></div>
            </div>
            <div class="bp-grid">
                <div><small>PASSENGER</small><strong><%= HtmlUtil.esc(t.get("passengerName")) %></strong></div>
                <div><small>BOOKING ID</small><strong>#<%= HtmlUtil.esc(t.get("bid")) %></strong></div>
                <div><small>DATE</small><strong><%= HtmlUtil.esc(t.get("ddate")) %></strong></div>
                <div><small>TIME</small><strong><%= HtmlUtil.esc(t.get("dtime")) %></strong></div>
                <div><small>SEATS</small><strong><%= HtmlUtil.esc(t.get("seats")) %></strong></div>
                <div><small>AMOUNT PAID</small><strong>&#8377;<%= String.format("%.2f", totalAmount) %></strong></div>
                <div><small>PAYMENT</small><strong><%= HtmlUtil.esc(t.get("paymentLabel")) %></strong></div>
                <div><small>TXN REF</small><code><%= HtmlUtil.esc(t.get("txRef")) %></code></div>
            </div>
        </div>

        <div class="btn-row no-print mt-24" style="justify-content:center;">
            <button type="button" class="btn btn-dark" onclick="window.print()">&#128424; Print Ticket</button>
            <a href="MyBookingsServlet" class="btn btn-teal">My Trips</a>
            <a href="TransactionsServlet" class="btn btn-outline">Transactions</a>
        </div>
    </div>
</main>

<script src="js/app.js?v=4"></script>
</body>
</html>
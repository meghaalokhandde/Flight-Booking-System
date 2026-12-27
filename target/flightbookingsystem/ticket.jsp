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
    <title>Ticket Confirmed - Flight Booking System</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body class="bg-flights">
<div class="topnav no-print">
    <a class="brand" href="customersection.jsp">&#9992; Flight Booking</a>
    <div class="links">
        <span class="user-badge"><%= HtmlUtil.esc(session.getAttribute("user")) %></span>
        <a href="customersection.jsp">Home</a>
        <a href="SearchFlightServlet">Search</a>
        <a href="bookflightServlet">Book Ticket</a>
        <a href="MyBookingsServlet">My Bookings</a>
        <a href="TransactionsServlet">Transactions</a>
        <a class="logout" href="LogoutServlet">Logout</a>
    </div>
</div>

<div class="container">
    <div class="card" style="max-width: 720px; margin: 0 auto;">
        <div class="text-center">
            <svg class="checkmark" viewBox="0 0 52 52">
                <circle class="checkmark-circle" cx="26" cy="26" r="25" fill="none"/>
                <path class="checkmark-check" fill="none" d="M14 27l7 7 16-16"/>
            </svg>
            <h2 style="color:#16a34a;">Payment Successful &amp; Ticket Confirmed!</h2>
            <p class="subtitle">Your seat has been reserved. Keep this boarding pass for reference.</p>
        </div>

        <div class="boarding-pass">
            <div class="bp-header">
                <span>&#9992; <%= HtmlUtil.esc(t.get("fname")) %></span>
                <span class="badge badge-green">CONFIRMED</span>
            </div>
            <div class="bp-route">
                <div>
                    <small>FROM</small>
                    <strong><%= HtmlUtil.esc(t.get("depart")) %></strong>
                </div>
                <div class="bp-arrow">&mdash;&mdash; &#9992; &mdash;&mdash;</div>
                <div>
                    <small>TO</small>
                    <strong><%= HtmlUtil.esc(t.get("dest")) %></strong>
                </div>
            </div>
            <div class="bp-grid">
                <div><small>PASSENGER</small><div><%= HtmlUtil.esc(t.get("passengerName")) %></div></div>
                <div><small>BOOKING ID</small><div>#<%= HtmlUtil.esc(t.get("bid")) %></div></div>
                <div><small>DATE</small><div><%= HtmlUtil.esc(t.get("ddate")) %></div></div>
                <div><small>TIME</small><div><%= HtmlUtil.esc(t.get("dtime")) %></div></div>
                <div><small>SEATS</small><div><%= HtmlUtil.esc(t.get("seats")) %></div></div>
                <div><small>AMOUNT PAID</small><div><strong>&#8377;<%= String.format("%.2f", totalAmount) %></strong></div></div>
                <div><small>PAYMENT</small><div><%= HtmlUtil.esc(t.get("paymentLabel")) %></div></div>
                <div><small>TXN REF</small><div><code><%= HtmlUtil.esc(t.get("txRef")) %></code></div></div>
            </div>
        </div>

        <div class="btn-row no-print" style="justify-content:center; margin-top:24px;">
            <button type="button" class="btn btn-primary" onclick="window.print()">&#128424; Print Ticket</button>
            <a href="MyBookingsServlet" class="btn btn-success">My Bookings</a>
            <a href="TransactionsServlet" class="btn btn-secondary">Transactions</a>
        </div>
    </div>
</div>
</body>
</html>
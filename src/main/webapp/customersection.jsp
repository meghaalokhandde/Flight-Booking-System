<%@ page import="com.ruchi.util.HtmlUtil" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Customer Dashboard - Flight Booking System</title>
<link rel="stylesheet" href="css/style.css">
</head>
<body class="bg-dashboard">
  <div class="topnav">
    <a class="brand" href="customersection.jsp">Flight Booking</a>
    <div class="links">
      <span class="user-badge"><%= HtmlUtil.esc(session.getAttribute("user")) %></span>
      <a class="active" href="customersection.jsp">Home</a>
      <a href="SearchFlightServlet">Search Flights</a>
      <a href="bookflightServlet">Book Ticket</a>
      <a href="MyBookingsServlet">My Bookings</a>
      <a href="TransactionsServlet">Transactions</a>
      <a class="logout" href="LogoutServlet">Logout</a>
    </div>
  </div>

  <div class="container">
    <div class="card">
      <h2>Welcome, <%= HtmlUtil.esc(session.getAttribute("user")) %></h2>
      <p class="subtitle">Search flights, book tickets, cancel reservations, and track your transactions.</p>

      <div class="menu-grid">
        <a class="menu-tile" href="SearchFlightServlet">
          <strong>Search Flights</strong>
          <span>Find flights by departure city, destination, or date.</span>
        </a>
        <a class="menu-tile" href="bookflightServlet">
          <strong>Book a Ticket</strong>
          <span>Choose a flight, enter passenger details, and pay.</span>
        </a>
        <a class="menu-tile" href="MyBookingsServlet">
          <strong>My Bookings / Cancel</strong>
          <span>View your tickets and cancel anytime for a refund.</span>
        </a>
        <a class="menu-tile" href="TransactionsServlet">
          <strong>Transactions</strong>
          <span>Review all your payment and refund receipts.</span>
        </a>
      </div>
    </div>
  </div>
</body>
</html>
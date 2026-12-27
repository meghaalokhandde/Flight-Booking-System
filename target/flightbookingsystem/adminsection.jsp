<%@ page import="com.ruchi.util.HtmlUtil" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Admin Dashboard - Flight Booking System</title>
<link rel="stylesheet" href="css/style.css">
</head>
<body class="bg-dashboard">
  <div class="topnav">
    <a class="brand" href="adminsection.jsp">Flight Booking (Admin)</a>
    <div class="links">
      <span class="user-badge"><%= HtmlUtil.esc(session.getAttribute("user")) %></span>
      <a class="active" href="adminsection.jsp">Dashboard</a>
      <a href="amdflight.jsp">Manage Flights</a>
      <a href="GetAllFlightServlet">All Flights</a>
      <a href="SearchFlightServlet">Search</a>
      <a href="MyBookingsServlet">Bookings</a>
      <a href="TransactionsServlet">Transactions</a>
      <a class="logout" href="LogoutServlet">Logout</a>
    </div>
  </div>

  <div class="container">
    <div class="card">
      <h2>Admin Dashboard</h2>
      <p class="subtitle">Manage flights, monitor bookings, and review all payment/refund transactions.</p>

      <div class="menu-grid">
        <a class="menu-tile" href="amdflight.jsp">
          <strong>Add / Update / Delete Flight</strong>
          <span>Create new flights or modify/remove existing schedules.</span>
        </a>
        <a class="menu-tile" href="GetAllFlightServlet">
          <strong>All Flights</strong>
          <span>View every flight with a quick Delete button.</span>
        </a>
        <a class="menu-tile" href="SearchFlightServlet">
          <strong>Search Flights</strong>
          <span>Filter flights by departure, destination, or date.</span>
        </a>
        <a class="menu-tile" href="MyBookingsServlet">
          <strong>All Bookings</strong>
          <span>See booked tickets and cancel if needed.</span>
        </a>
        <a class="menu-tile" href="TransactionsServlet">
          <strong>Transactions</strong>
          <span>Inspect all payment and refund transactions.</span>
        </a>
      </div>
    </div>
  </div>
</body>
</html>
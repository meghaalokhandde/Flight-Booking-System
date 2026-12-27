<%@ page import="com.ruchi.pojo.Booking,com.ruchi.util.HtmlUtil,java.util.ArrayList" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
  boolean isAdmin = "admin".equalsIgnoreCase((String) session.getAttribute("role"));
  ArrayList<Booking> bookings = (ArrayList<Booking>) request.getAttribute("bookings");
  if (bookings == null) {
    response.sendRedirect(request.getContextPath() + "/MyBookingsServlet");
    return;
  }
%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title><%= isAdmin ? "All Bookings" : "My Trips" %> - SkyRoute</title>
  <link rel="stylesheet" href="css/style.css?v=4">
</head>
<body class="<%= isAdmin ? "theme-admin" : "" %>">
<div class="nav-shell">
  <nav class="navbar">
    <a class="brand" href="<%= isAdmin ? "adminsection.jsp" : "customersection.jsp" %>">
      <span class="brand-mark <%= isAdmin ? "admin" : "" %>">&#9992;</span> SkyRoute<%= isAdmin ? " Admin" : "" %>
    </a>
    <div class="nav-links">
      <a href="<%= isAdmin ? "adminsection.jsp" : "customersection.jsp" %>"><%= isAdmin ? "Dashboard" : "Home" %></a>
      <% if (isAdmin) { %><a href="amdflight.jsp">Manage Flights</a><% } %>
      <a href="SearchFlightServlet">Search</a>
      <a href="GetAllFlightServlet">All Flights</a>
      <% if (!isAdmin) { %><a href="bookflightServlet">Book</a><% } %>
      <a class="active" href="MyBookingsServlet"><%= isAdmin ? "Bookings" : "My Trips" %></a>
      <a href="TransactionsServlet">Transactions</a>
    </div>
    <div class="nav-actions">
      <span class="nav-user"><%= HtmlUtil.esc(session.getAttribute("user")) %></span>
      <a href="LogoutServlet" class="btn btn-ghost-danger btn-sm">Logout</a>
    </div>
    <button type="button" class="nav-toggle" onclick="toggleNavMenu()" aria-label="Menu">&#9776;</button>
  </nav>
  <div id="navDrawer" class="nav-drawer">
    <a href="<%= isAdmin ? "adminsection.jsp" : "customersection.jsp" %>"><%= isAdmin ? "Dashboard" : "Home" %></a>
    <% if (isAdmin) { %><a href="amdflight.jsp">Manage Flights</a><% } %>
    <a href="SearchFlightServlet">Search Flights</a>
    <a href="GetAllFlightServlet">All Flights</a>
    <% if (!isAdmin) { %><a href="bookflightServlet">Book Ticket</a><% } %>
    <a class="active" href="MyBookingsServlet"><%= isAdmin ? "Bookings" : "My Trips" %></a>
    <a href="TransactionsServlet">Transactions</a>
    <a class="logout-link" href="LogoutServlet">Logout</a>
  </div>
</div>

<main class="page-wrap">
  <div class="panel reveal">
    <h2 class="mb-0"><%= isAdmin ? "All Bookings" : "My Trips" %> <span class="badge badge-teal"><%= bookings.size() %></span></h2>
    <p class="muted mb-0" style="font-size:14px;">Cancel confirmed tickets anytime &mdash; seats are restored and a REFUND transaction is logged.</p>
  </div>

  <% String msg = (String) request.getAttribute("msg");
    if (msg != null) { %>
  <div class="alert alert-success"><%= HtmlUtil.esc(msg) %></div>
  <% } %>
  <% String error = (String) request.getAttribute("error");
    if (error != null) { %>
  <div class="alert alert-error"><%= HtmlUtil.esc(error) %></div>
  <% } %>

  <% if (bookings.isEmpty()) { %>
  <div class="panel empty-state">
    <div class="big-icon">&#128197;</div>
    <h3>No bookings yet</h3>
    <% if (!isAdmin) { %>
    <a href="SearchFlightServlet" class="btn btn-teal mt-12">Find a Flight</a>
    <% } %>
  </div>
  <% } else { %>
  <div class="flight-list">
    <% for (Booking b : bookings) {
      boolean confirmed = "CONFIRMED".equalsIgnoreCase(b.getStatus()); %>
    <div class="flight-card" style="grid-template-columns: 1.6fr 1fr 0.9fr auto;">
      <div>
        <div style="display:flex; align-items:center; gap:8px; margin-bottom:4px; flex-wrap:wrap;">
          <strong>Booking #<%= b.getBid() %></strong>
          <span class="badge <%= confirmed ? "badge-green" : "badge-red" %>"><%= HtmlUtil.esc(b.getStatus()) %></span>
        </div>
        <div style="font-size:14px; font-weight:600; color:#334155;"><%= HtmlUtil.esc(b.getFlightLabel()) %></div>
        <small class="muted">
          Passenger: <%= HtmlUtil.esc(b.getPassengerName()) %>
          <% if (isAdmin) { %> &bull; User: <%= HtmlUtil.esc(b.getUsername()) %><% } %>
        </small>
      </div>
      <div>
        <small class="muted" style="display:block;">Booked On</small>
        <strong><%= HtmlUtil.esc(b.getBookedAt()) %></strong>
        <div style="font-size:12.5px; color:#64748b;"><%= b.getSeatsBooked() %> seat(s)</div>
      </div>
      <div class="fc-price">
        <strong>&#8377;<%= String.format("%.2f", b.getTotalPrice()) %></strong>
        <span>Total Paid</span>
      </div>
      <div>
        <% if (confirmed) { %>
        <form action="CancelTicketServlet" method="post" onsubmit="return confirm('Cancel booking #<%= b.getBid() %> and issue refund?');">
          <input type="hidden" name="bid" value="<%= b.getBid() %>">
          <button type="submit" class="btn btn-danger btn-sm">Cancel Ticket</button>
        </form>
        <% } else { %>
        <span class="muted" style="font-size:12.5px; font-weight:600;">Refunded</span>
        <% } %>
      </div>
    </div>
    <% } %>
  </div>
  <% } %>
</main>

<script src="js/app.js?v=4"></script>
</body>
</html>
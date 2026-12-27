<%@ page import="com.ruchi.pojo.Flight,com.ruchi.util.HtmlUtil,java.util.ArrayList" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
  boolean isAdmin = "admin".equalsIgnoreCase((String) session.getAttribute("role"));
  ArrayList<Flight> list = (ArrayList<Flight>) request.getAttribute("allflights");
  if (list == null) {
    response.sendRedirect(request.getContextPath() + "/GetAllFlightServlet");
    return;
  }
%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>All Flights - SkyRoute</title>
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
      <a class="active" href="GetAllFlightServlet">All Flights</a>
      <% if (!isAdmin) { %><a href="bookflightServlet">Book</a><% } %>
      <a href="MyBookingsServlet"><%= isAdmin ? "Bookings" : "My Trips" %></a>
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
    <a class="active" href="GetAllFlightServlet">All Flights</a>
    <% if (!isAdmin) { %><a href="bookflightServlet">Book Ticket</a><% } %>
    <a href="MyBookingsServlet"><%= isAdmin ? "Bookings" : "My Trips" %></a>
    <a href="TransactionsServlet">Transactions</a>
    <a class="logout-link" href="LogoutServlet">Logout</a>
  </div>
</div>

<main class="page-wrap">
  <div class="panel reveal" style="display:flex; justify-content:space-between; align-items:center; flex-wrap:wrap; gap:12px;">
    <div>
      <h2 class="mb-0">All Scheduled Flights <span class="badge badge-teal"><%= list.size() %></span></h2>
      <p class="muted mb-0" style="font-size:14px;">Every route currently active in SkyRoute.</p>
    </div>
    <% if (isAdmin) { %>
    <a href="amdflight.jsp" class="btn btn-teal btn-sm">+ Add / Edit Flight</a>
    <% } else { %>
    <a href="SearchFlightServlet" class="btn btn-teal btn-sm">Filter Flights</a>
    <% } %>
  </div>

  <% String msg = (String) request.getAttribute("msg");
    if (msg != null) {
      boolean ok = msg.toLowerCase().contains("success"); %>
  <div class="alert <%= ok ? "alert-success" : "alert-error" %>"><%= HtmlUtil.esc(msg) %></div>
  <% } %>

  <% if (list.isEmpty()) { %>
  <div class="panel empty-state">
    <div class="big-icon">&#9992;</div>
    <h3>No flights scheduled</h3>
  </div>
  <% } else { %>
  <div class="flight-list">
    <% for (Flight f : list) {
      String fn = f.getFname() != null ? f.getFname().trim() : "FL";
      String code = fn.length() >= 2 ? fn.substring(0, 2).toUpperCase() : fn.toUpperCase(); %>
    <div class="flight-card">
      <div class="fc-airline">
        <div class="fc-logo"><%= HtmlUtil.esc(code) %></div>
        <div>
          <strong><%= HtmlUtil.esc(f.getFname()) %></strong>
          <small>Flight #<%= f.getFid() %></small>
        </div>
      </div>
      <div class="fc-route">
        <div class="fc-point">
          <strong><%= HtmlUtil.esc(f.getDtime()) %></strong>
          <span><%= HtmlUtil.esc(f.getDepart()) %></span>
        </div>
        <div class="fc-track">
          <small>&#9992; <%= HtmlUtil.esc(f.getDdate()) %></small>
          <div class="fc-track-line"></div>
        </div>
        <div class="fc-point" style="text-align:right;">
          <strong><%= HtmlUtil.esc(f.getDest()) %></strong>
          <span>Non-stop</span>
        </div>
      </div>
      <div class="fc-price">
        <strong>&#8377;<%= String.format("%.0f", f.getPrice()) %></strong>
        <span><%= f.getSeats() %> seats left</span>
      </div>
      <div>
        <% if (isAdmin) { %>
        <form action="AMDFlightServlet" method="post" onsubmit="return confirm('Delete flight #<%= f.getFid() %>?');">
          <input type="hidden" name="fid" value="<%= f.getFid() %>">
          <input type="hidden" name="amdf" value="Delete Flight">
          <input type="hidden" name="redirect" value="list">
          <button type="submit" class="btn btn-danger btn-sm">Delete</button>
        </form>
        <% } else if (f.getSeats() > 0) { %>
        <a class="btn btn-dark btn-sm" href="bookflightServlet?fid=<%= f.getFid() %>">Book &rarr;</a>
        <% } else { %>
        <span class="badge badge-red">Full</span>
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
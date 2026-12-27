<%@ page import="com.ruchi.util.HtmlUtil" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Manage Flights - SkyRoute Admin</title>
  <link rel="stylesheet" href="css/style.css?v=4">
</head>
<body class="theme-admin">
<div class="nav-shell">
  <nav class="navbar">
    <a class="brand" href="adminsection.jsp"><span class="brand-mark admin">&#128737;</span> SkyRoute Admin</a>
    <div class="nav-links">
      <a href="adminsection.jsp">Dashboard</a>
      <a class="active" href="amdflight.jsp">Manage Flights</a>
      <a href="GetAllFlightServlet">All Flights</a>
      <a href="SearchFlightServlet">Search</a>
      <a href="MyBookingsServlet">Bookings</a>
      <a href="TransactionsServlet">Transactions</a>
    </div>
    <div class="nav-actions">
      <span class="nav-user"><%= HtmlUtil.esc(session.getAttribute("user")) %></span>
      <a href="LogoutServlet" class="btn btn-ghost-danger btn-sm">Logout</a>
    </div>
    <button type="button" class="nav-toggle" onclick="toggleNavMenu()" aria-label="Menu">&#9776;</button>
  </nav>
  <div id="navDrawer" class="nav-drawer">
    <a href="adminsection.jsp">Dashboard</a>
    <a class="active" href="amdflight.jsp">Manage Flights</a>
    <a href="GetAllFlightServlet">All Flights</a>
    <a href="SearchFlightServlet">Search Flights</a>
    <a href="MyBookingsServlet">Bookings</a>
    <a href="TransactionsServlet">Transactions</a>
    <a class="logout-link" href="LogoutServlet">Logout</a>
  </div>
</div>

<main class="page-wrap">
  <div class="panel reveal">
    <h2>Add / Update / Delete Flight</h2>
    <p class="muted" style="font-size:14px; margin-bottom:22px;">Leave Flight ID blank when adding a new flight. Enter only Flight ID when deleting.</p>

    <% String msg = (String) request.getAttribute("msg");
      if (msg != null) {
        boolean ok = msg.toLowerCase().contains("success"); %>
    <div class="alert <%= ok ? "alert-success" : "alert-error" %>"><%= HtmlUtil.esc(msg) %></div>
    <% } %>

    <form action="AMDFlightServlet" method="post">
      <div class="form-grid">
        <div class="form-group">
          <label class="form-label" for="fid">Flight ID (Update / Delete)</label>
          <input type="number" id="fid" name="fid" min="1" placeholder="e.g. 1">
        </div>
        <div class="form-group">
          <label class="form-label" for="fname">Flight Name</label>
          <input type="text" id="fname" name="fname" placeholder="e.g. IndiGo 6E-105">
        </div>
        <div class="form-group">
          <label class="form-label" for="from">From (Departure)</label>
          <input type="text" id="from" name="from" placeholder="e.g. Delhi">
        </div>
        <div class="form-group">
          <label class="form-label" for="to">To (Destination)</label>
          <input type="text" id="to" name="to" placeholder="e.g. Mumbai">
        </div>
        <div class="form-group">
          <label class="form-label" for="ddate">Date</label>
          <input type="date" id="ddate" name="ddate">
        </div>
        <div class="form-group">
          <label class="form-label" for="dtime">Time</label>
          <input type="time" id="dtime" name="dtime">
        </div>
        <div class="form-group">
          <label class="form-label" for="seats">Available Seats</label>
          <input type="number" id="seats" name="seats" min="1" placeholder="e.g. 60">
        </div>
        <div class="form-group">
          <label class="form-label" for="price">Ticket Price (&#8377;)</label>
          <input type="number" id="price" name="price" min="1" step="0.01" placeholder="e.g. 4500">
        </div>
      </div>

      <div class="btn-row mt-16">
        <button type="submit" name="amdf" value="Add Flight" class="btn btn-teal">Add Flight</button>
        <button type="submit" name="amdf" value="Update Flight" class="btn btn-dark">Update Flight</button>
        <button type="submit" name="amdf" value="Delete Flight" class="btn btn-danger"
                onclick="return confirm('Delete the flight with this Flight ID?');">Delete Flight</button>
        <a href="GetAllFlightServlet" class="btn btn-outline">View All Flights</a>
      </div>
    </form>
  </div>
</main>

<script src="js/app.js?v=4"></script>
</body>
</html>
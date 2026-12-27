<%@ page import="com.ruchi.util.HtmlUtil" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Manage Flights - Flight Booking System</title>
<link rel="stylesheet" href="css/style.css">
</head>
<body class="bg-sunset">
  <div class="topnav">
    <a class="brand" href="adminsection.jsp">Flight Booking (Admin)</a>
    <div class="links">
      <span class="user-badge"><%= HtmlUtil.esc(session.getAttribute("user")) %></span>
      <a href="adminsection.jsp">Dashboard</a>
      <a class="active" href="amdflight.jsp">Manage Flights</a>
      <a href="GetAllFlightServlet">All Flights</a>
      <a href="SearchFlightServlet">Search</a>
      <a href="MyBookingsServlet">Bookings</a>
      <a href="TransactionsServlet">Transactions</a>
      <a class="logout" href="LogoutServlet">Logout</a>
    </div>
  </div>

  <div class="container">
    <div class="card">
      <h2>Add / Update / Delete Flight</h2>
      <p class="subtitle">Leave Flight ID empty when adding a new flight. Enter only Flight ID when deleting.</p>

      <% String msg = (String) request.getAttribute("msg");
         if (msg != null) {
           boolean ok = msg.toLowerCase().contains("success"); %>
        <div class="alert <%= ok ? "alert-success" : "alert-error" %>"><%= HtmlUtil.esc(msg) %></div>
      <% } %>

      <form action="AMDFlightServlet" method="post">
        <div class="form-grid">
          <div class="form-group">
            <label for="fid">Flight ID (Update / Delete)</label>
            <input type="number" id="fid" name="fid" min="1" placeholder="e.g. 1">
          </div>
          <div class="form-group">
            <label for="fname">Flight Name</label>
            <input type="text" id="fname" name="fname" placeholder="e.g. IndiGo 6E-105">
          </div>
          <div class="form-group">
            <label for="from">From (Departure)</label>
            <input type="text" id="from" name="from" placeholder="e.g. Delhi">
          </div>
          <div class="form-group">
            <label for="to">To (Destination)</label>
            <input type="text" id="to" name="to" placeholder="e.g. Mumbai">
          </div>
          <div class="form-group">
            <label for="ddate">Date</label>
            <input type="date" id="ddate" name="ddate">
          </div>
          <div class="form-group">
            <label for="dtime">Time</label>
            <input type="time" id="dtime" name="dtime">
          </div>
          <div class="form-group">
            <label for="seats">Available Seats</label>
            <input type="number" id="seats" name="seats" min="1" placeholder="e.g. 60">
          </div>
          <div class="form-group">
            <label for="price">Ticket Price (&#8377;)</label>
            <input type="number" id="price" name="price" min="1" step="0.01" placeholder="e.g. 4500">
          </div>
        </div>

        <div class="btn-row">
          <button type="submit" name="amdf" value="Add Flight" class="btn btn-success">Add Flight</button>
          <button type="submit" name="amdf" value="Update Flight" class="btn btn-primary">Update Flight</button>
          <button type="submit" name="amdf" value="Delete Flight" class="btn btn-danger"
                  onclick="return confirm('Delete the flight with this Flight ID?');">Delete Flight</button>
          <a href="GetAllFlightServlet" class="btn btn-secondary">View All Flights</a>
        </div>
      </form>
    </div>
  </div>
</body>
</html>
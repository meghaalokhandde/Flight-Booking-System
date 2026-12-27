<%@ page import="com.ruchi.pojo.Flight,com.ruchi.util.HtmlUtil,java.util.ArrayList" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
  ArrayList<Flight> flights = (ArrayList<Flight>) request.getAttribute("allflights");
  if (flights == null) {
    response.sendRedirect(request.getContextPath() + "/bookflightServlet");
    return;
  }
  String selectedFid = request.getAttribute("selectedFid") != null ? request.getAttribute("selectedFid").toString() : "";
%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Book Ticket - Flight Booking System</title>
  <link rel="stylesheet" href="css/style.css">
</head>
<body class="bg-sunset">
<div class="topnav">
  <a class="brand" href="customersection.jsp">&#9992; Flight Booking</a>
  <div class="links">
    <span class="user-badge"><%= HtmlUtil.esc(session.getAttribute("user")) %></span>
    <a href="customersection.jsp">Home</a>
    <a href="SearchFlightServlet">Search Flights</a>
    <a class="active" href="bookflightServlet">Book Ticket</a>
    <a href="MyBookingsServlet">My Bookings</a>
    <a href="TransactionsServlet">Transactions</a>
    <a class="logout" href="LogoutServlet">Logout</a>
  </div>
</div>

<div class="container">
  <div class="card">
    <h2>Book a Flight Ticket</h2>
    <p class="subtitle">Step 1 of 2: Choose your flight &amp; passenger details, then proceed to payment.</p>

    <% String error = (String) request.getAttribute("error");
      if (error != null) { %>
    <div class="alert alert-error"><%= HtmlUtil.esc(error) %></div>
    <% } %>

    <% if (flights.isEmpty()) { %>
    <div class="alert alert-error">No flights are currently available to book.</div>
    <% } else { %>
    <form action="bookflightServlet" method="post">
      <div class="form-group">
        <label for="fid">Select Flight</label>
        <select id="fid" name="fid" required onchange="updateFare()">
          <option value="" data-price="0" data-seats="0">-- Choose a flight --</option>
          <% for (Flight f : flights) {
            if (f.getSeats() > 0) {
              String sel = String.valueOf(f.getFid()).equals(selectedFid) ? "selected" : ""; %>
          <option value="<%= f.getFid() %>"
                  data-price="<%= f.getPrice() %>"
                  data-seats="<%= f.getSeats() %>" <%= sel %>>
            #<%= f.getFid() %> - <%= HtmlUtil.esc(f.getFname()) %> | <%= HtmlUtil.esc(f.getDepart()) %> &rarr; <%= HtmlUtil.esc(f.getDest()) %> | <%= HtmlUtil.esc(f.getDdate()) %> <%= HtmlUtil.esc(f.getDtime()) %> | &#8377;<%= String.format("%.2f", f.getPrice()) %> (<%= f.getSeats() %> seats left)
          </option>
          <%   }
          } %>
        </select>
      </div>

      <div class="form-grid">
        <div class="form-group">
          <label for="passengerName">Passenger Name</label>
          <input type="text" id="passengerName" name="passengerName" required placeholder="Full name">
        </div>
        <div class="form-group">
          <label for="seats">Number of Seats</label>
          <input type="number" id="seats" name="seats" min="1" max="10" value="1" required oninput="updateFare()">
        </div>
        <div class="form-group">
          <label for="paymentMethod">Payment Method</label>
          <select id="paymentMethod" name="paymentMethod" required>
            <option value="UPI">UPI (QR Code / UPI ID)</option>
            <option value="Credit Card">Credit Card</option>
            <option value="Debit Card">Debit Card</option>
            <option value="Net Banking">Net Banking</option>
          </select>
        </div>
      </div>

      <div class="demo-box" id="fareBox" style="font-size: 16px; display: none; margin-bottom: 16px;">
        Total Payable: <strong style="color:#16a34a; font-size: 20px;" id="fareTotal">&#8377;0.00</strong>
        <span id="fareNote" style="display:block; font-size:12px; color:#475569;"></span>
      </div>

      <div class="btn-row">
        <button type="submit" class="btn btn-success">Proceed to Payment &rarr;</button>
        <a href="SearchFlightServlet" class="btn btn-secondary">Search Flights</a>
      </div>
    </form>
    <% } %>
  </div>
</div>

<script>
  function updateFare() {
    var sel = document.getElementById('fid');
    var opt = sel.options[sel.selectedIndex];
    var price = parseFloat(opt.getAttribute('data-price') || '0');
    var maxSeats = parseInt(opt.getAttribute('data-seats') || '0', 10);
    var seatsInput = document.getElementById('seats');
    var seats = parseInt(seatsInput.value || '1', 10);
    var box = document.getElementById('fareBox');
    if (price > 0 && seats > 0) {
      if (maxSeats > 0) {
        seatsInput.max = Math.min(10, maxSeats);
      }
      var total = price * seats;
      document.getElementById('fareTotal').textContent = '\u20B9' + total.toFixed(2);
      document.getElementById('fareNote').textContent =
              '\u20B9' + price.toFixed(2) + ' \u00D7 ' + seats + ' seat(s) (' + maxSeats + ' available)';
      box.style.display = 'block';
    } else {
      box.style.display = 'none';
    }
  }
  updateFare();
</script>
</body>
</html>
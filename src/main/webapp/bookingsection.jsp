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
  <title>Passenger Details - SkyRoute</title>
  <link rel="stylesheet" href="css/style.css?v=4">
</head>
<body>
<div class="nav-shell">
  <nav class="navbar">
    <a class="brand" href="customersection.jsp"><span class="brand-mark">&#9992;</span> SkyRoute</a>
    <div class="nav-links">
      <a href="customersection.jsp">Home</a>
      <a href="SearchFlightServlet">Search</a>
      <a href="GetAllFlightServlet">All Flights</a>
      <a class="active" href="bookflightServlet">Book</a>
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
    <a href="GetAllFlightServlet">All Flights</a>
    <a class="active" href="bookflightServlet">Book Ticket</a>
    <a href="MyBookingsServlet">My Trips</a>
    <a href="TransactionsServlet">Transactions</a>
    <a class="logout-link" href="LogoutServlet">Logout</a>
  </div>
</div>

<main class="page-wrap">
  <div class="stepper reveal">
    <div class="step done"><div class="step-dot">1</div><span>Search</span></div>
    <div class="step-line done"></div>
    <div class="step done"><div class="step-dot">2</div><span>Choose Flight</span></div>
    <div class="step-line done"></div>
    <div class="step active"><div class="step-dot">3</div><span>Details</span></div>
    <div class="step-line"></div>
    <div class="step"><div class="step-dot">4</div><span>Payment</span></div>
    <div class="step-line"></div>
    <div class="step"><div class="step-dot">5</div><span>Ticket</span></div>
  </div>

  <div class="checkout-grid">
    <div class="panel reveal">
      <h2>Passenger Details</h2>
      <p class="muted" style="font-size:14px; margin-bottom:20px;">Select your flight, enter traveler info &amp; continue to checkout.</p>

      <% String error = (String) request.getAttribute("error");
        if (error != null) { %>
      <div class="alert alert-error"><%= HtmlUtil.esc(error) %></div>
      <% } %>

      <% if (flights.isEmpty()) { %>
      <div class="alert alert-error">No flights are currently available.</div>
      <% } else { %>
      <form action="bookflightServlet" method="post">
        <div class="form-group">
          <label class="form-label" for="fid">Select Flight</label>
          <select id="fid" name="fid" required onchange="updateFare()">
            <option value="" data-price="0" data-seats="0" data-route="Select a flight">-- Choose a flight --</option>
            <% for (Flight f : flights) {
              if (f.getSeats() > 0) {
                String sel = String.valueOf(f.getFid()).equals(selectedFid) ? "selected" : ""; %>
            <option value="<%= f.getFid() %>"
                    data-price="<%= f.getPrice() %>"
                    data-seats="<%= f.getSeats() %>"
                    data-route="<%= HtmlUtil.esc(f.getDepart()) %> &#8594; <%= HtmlUtil.esc(f.getDest()) %>"
                    data-name="<%= HtmlUtil.esc(f.getFname()) %>"
                    data-when="<%= HtmlUtil.esc(f.getDdate()) %> &bull; <%= HtmlUtil.esc(f.getDtime()) %>"
                    <%= sel %>>
              #<%= f.getFid() %> &bull; <%= HtmlUtil.esc(f.getFname()) %> | <%= HtmlUtil.esc(f.getDepart()) %> &rarr; <%= HtmlUtil.esc(f.getDest()) %> | <%= HtmlUtil.esc(f.getDdate()) %> | &#8377;<%= String.format("%.0f", f.getPrice()) %>
            </option>
            <%   }
            } %>
          </select>
        </div>

        <div class="form-grid">
          <div class="form-group">
            <label class="form-label" for="passengerName">Passenger Full Name</label>
            <input type="text" id="passengerName" name="passengerName" required placeholder="e.g. Megha Sharma">
          </div>
          <div class="form-group">
            <label class="form-label" for="seats">Seats</label>
            <input type="number" id="seats" name="seats" min="1" max="10" value="1" required oninput="updateFare()">
          </div>
          <div class="form-group">
            <label class="form-label" for="paymentMethod">Preferred Payment</label>
            <select id="paymentMethod" name="paymentMethod" required>
              <option value="UPI">UPI / QR Code</option>
              <option value="Credit Card">Credit Card</option>
              <option value="Debit Card">Debit Card</option>
              <option value="Net Banking">Net Banking</option>
            </select>
          </div>
        </div>

        <div class="btn-row mt-16">
          <button type="submit" class="btn btn-teal">Continue to Payment &rarr;</button>
          <a href="SearchFlightServlet" class="btn btn-outline">Change Flight</a>
        </div>
      </form>
      <% } %>
    </div>

    <aside class="panel reveal reveal-d1">
      <h3>Fare Summary</h3>
      <div class="summary-row"><span>Flight</span><strong id="sumName">&mdash;</strong></div>
      <div class="summary-row"><span>Route</span><strong id="sumRoute">&mdash;</strong></div>
      <div class="summary-row"><span>Schedule</span><strong id="sumWhen">&mdash;</strong></div>
      <div class="summary-row"><span>Seats left</span><strong id="sumSeats">&mdash;</strong></div>
      <hr style="border:none; border-top:1.5px dashed #e2e8f0; margin:14px 0;">
      <div class="summary-row summary-total">
        <span>Total Payable</span>
        <strong id="sumTotal">&#8377;0.00</strong>
      </div>
      <div class="demo-box mt-16">Next step shows live UPI QR code, Card details &amp; Net Banking checkout.</div>
    </aside>
  </div>
</main>

<script src="js/app.js?v=4"></script>
<script>
  function updateFare() {
    var sel = document.getElementById('fid');
    if (!sel) return;
    var opt = sel.options[sel.selectedIndex];
    var price = parseFloat(opt.getAttribute('data-price') || '0');
    var maxSeats = parseInt(opt.getAttribute('data-seats') || '0', 10);
    var seatsInput = document.getElementById('seats');
    var seats = Math.max(1, parseInt(seatsInput.value || '1', 10));
    if (maxSeats > 0) seatsInput.max = Math.min(10, maxSeats);

    document.getElementById('sumName').textContent = opt.getAttribute('data-name') || '—';
    document.getElementById('sumRoute').innerHTML = opt.getAttribute('data-route') || '—';
    document.getElementById('sumWhen').innerHTML = opt.getAttribute('data-when') || '—';
    document.getElementById('sumSeats').textContent = maxSeats > 0 ? maxSeats : '—';
    document.getElementById('sumTotal').textContent = price > 0 ? '\u20B9' + (price * seats).toFixed(2) : '\u20B90.00';
  }
  updateFare();
</script>
</body>
</html>
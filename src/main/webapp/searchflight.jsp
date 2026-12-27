<%@ page import="com.ruchi.pojo.Flight,com.ruchi.util.HtmlUtil,java.util.ArrayList" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
  boolean isAdmin = "admin".equalsIgnoreCase((String) session.getAttribute("role"));
  ArrayList<Flight> results = (ArrayList<Flight>) request.getAttribute("results");
  if (results == null) {
    response.sendRedirect(request.getContextPath() + "/SearchFlightServlet");
    return;
  }
  ArrayList<String> departures = (ArrayList<String>) request.getAttribute("departures");
  ArrayList<String> destinations = (ArrayList<String>) request.getAttribute("destinations");
  String depart = request.getAttribute("depart") != null ? request.getAttribute("depart").toString() : "";
  String dest = request.getAttribute("dest") != null ? request.getAttribute("dest").toString() : "";
  String ddate = request.getAttribute("ddate") != null ? request.getAttribute("ddate").toString() : "";
  String sortBy = request.getAttribute("sortBy") != null ? request.getAttribute("sortBy").toString() : "date_asc";
%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Search Flights - SkyRoute</title>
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
      <a class="active" href="SearchFlightServlet">Search</a>
      <a href="GetAllFlightServlet">All Flights</a>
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
    <a class="active" href="SearchFlightServlet">Search Flights</a>
    <a href="GetAllFlightServlet">All Flights</a>
    <% if (!isAdmin) { %><a href="bookflightServlet">Book Ticket</a><% } %>
    <a href="MyBookingsServlet"><%= isAdmin ? "Bookings" : "My Trips" %></a>
    <a href="TransactionsServlet">Transactions</a>
    <a class="logout-link" href="LogoutServlet">Logout</a>
  </div>
</div>

<main class="page-wrap">
  <% if (!isAdmin) { %>
  <div class="stepper reveal">
    <div class="step done"><div class="step-dot">1</div><span>Search</span></div>
    <div class="step-line done"></div>
    <div class="step active"><div class="step-dot">2</div><span>Choose Flight</span></div>
    <div class="step-line"></div>
    <div class="step"><div class="step-dot">3</div><span>Details</span></div>
    <div class="step-line"></div>
    <div class="step"><div class="step-dot">4</div><span>Payment</span></div>
    <div class="step-line"></div>
    <div class="step"><div class="step-dot">5</div><span>Ticket</span></div>
  </div>
  <% } %>

  <% String msg = (String) request.getAttribute("msg");
    if (msg != null) { %>
  <div class="alert alert-error"><%= HtmlUtil.esc(msg) %></div>
  <% } %>

  <form class="search-bar-card" action="SearchFlightServlet" method="get">
    <div class="search-bar-grid">
      <div class="field-pill">
        <label for="depart">From</label>
        <input type="text" id="depart" name="depart" list="departList" value="<%= HtmlUtil.esc(depart) %>" placeholder="Any city">
        <datalist id="departList">
          <% if (departures != null) { for (String c : departures) { %>
          <option value="<%= HtmlUtil.esc(c) %>"></option>
          <% } } %>
        </datalist>
      </div>
      <button type="button" class="swap-btn" onclick="swapCities('depart','dest',this)" title="Swap">&#8644;</button>
      <div class="field-pill">
        <label for="dest">To</label>
        <input type="text" id="dest" name="dest" list="destList" value="<%= HtmlUtil.esc(dest) %>" placeholder="Any city">
        <datalist id="destList">
          <% if (destinations != null) { for (String c : destinations) { %>
          <option value="<%= HtmlUtil.esc(c) %>"></option>
          <% } } %>
        </datalist>
      </div>
      <div class="field-pill">
        <label for="ddate">Date</label>
        <input type="date" id="ddate" name="ddate" value="<%= HtmlUtil.esc(ddate) %>">
      </div>
      <div class="field-pill">
        <label for="sortBy">Sort</label>
        <select id="sortBy" name="sortBy">
          <option value="date_asc" <%= "date_asc".equals(sortBy) ? "selected" : "" %>>Earliest Date</option>
          <option value="price_asc" <%= "price_asc".equals(sortBy) ? "selected" : "" %>>Lowest Price</option>
          <option value="price_desc" <%= "price_desc".equals(sortBy) ? "selected" : "" %>>Highest Price</option>
          <option value="time_asc" <%= "time_asc".equals(sortBy) ? "selected" : "" %>>Departure Time</option>
        </select>
      </div>
      <button type="submit" class="btn btn-teal">Find Flights</button>
    </div>
  </form>

  <div style="display:flex; justify-content:space-between; align-items:center; flex-wrap:wrap; gap:8px; margin-bottom:14px;">
    <h3 class="mb-0">Available Flights <span class="badge badge-teal"><%= results.size() %></span></h3>
    <% if (!depart.isEmpty() || !dest.isEmpty() || !ddate.isEmpty()) { %>
    <a href="SearchFlightServlet" class="btn btn-outline btn-sm">Clear Filters</a>
    <% } %>
  </div>

  <% if (results.isEmpty()) { %>
  <div class="panel empty-state">
    <div class="big-icon">&#9992;</div>
    <h3>No flights match your search</h3>
    <p class="muted">Try removing the date or choosing another city.</p>
    <a href="SearchFlightServlet" class="btn btn-teal mt-12">Show All Flights</a>
  </div>
  <% } else { %>
  <div class="flight-list">
    <% for (Flight f : results) {
      String fn = f.getFname() != null ? f.getFname().trim() : "FL";
      String code = fn.length() >= 2 ? fn.substring(0, 2).toUpperCase() : fn.toUpperCase(); %>
    <div class="flight-card">
      <div class="fc-airline">
        <div class="fc-logo"><%= HtmlUtil.esc(code) %></div>
        <div>
          <strong><%= HtmlUtil.esc(f.getFname()) %></strong>
          <small>Flight #<%= f.getFid() %> &bull; Direct</small>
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
        <span class="<%= f.getSeats() <= 10 ? "badge badge-red" : "" %>">
                <%= f.getSeats() %> seats left
              </span>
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
        <a class="btn btn-dark btn-sm" href="bookflightServlet?fid=<%= f.getFid() %>">Choose &rarr;</a>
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
<%@ page import="com.ruchi.util.HtmlUtil" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Home - SkyRoute</title>
  <link rel="stylesheet" href="css/style.css?v=4">
</head>
<body>
<div class="nav-shell">
  <nav class="navbar">
    <a class="brand" href="customersection.jsp">
      <span class="brand-mark">&#9992;</span> SkyRoute
    </a>
    <div class="nav-links">
      <a class="active" href="customersection.jsp">Home</a>
      <a href="SearchFlightServlet">Search</a>
      <a href="GetAllFlightServlet">All Flights</a>
      <a href="bookflightServlet">Book</a>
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
    <a class="active" href="customersection.jsp">Home</a>
    <a href="SearchFlightServlet">Search Flights</a>
    <a href="GetAllFlightServlet">All Flights</a>
    <a href="bookflightServlet">Book a Ticket</a>
    <a href="MyBookingsServlet">My Trips / Cancel</a>
    <a href="TransactionsServlet">Transactions</a>
    <a class="logout-link" href="LogoutServlet">Logout</a>
  </div>
</div>

<main class="page-wrap">
  <section class="panel reveal">
    <div class="hero-eyebrow">&#9992; Customer Dashboard</div>
    <h1 style="font-size: clamp(26px, 4vw, 36px); margin-bottom: 8px;">
      Where would you like to fly?
    </h1>
    <p class="muted mb-0">Welcome back, <strong><%= HtmlUtil.esc(session.getAttribute("user")) %></strong>. Search routes, compare fares, and book in minutes.</p>

    <form class="search-bar-card mt-24 mb-0" style="box-shadow:none; border:1.5px solid #e2e8f0;" action="SearchFlightServlet" method="get">
      <div class="search-bar-grid simple">
        <div class="field-pill">
          <label for="custFrom">From</label>
          <input type="text" id="custFrom" name="depart" placeholder="Delhi">
        </div>
        <button type="button" class="swap-btn" onclick="swapCities('custFrom','custTo',this)" title="Swap">&#8644;</button>
        <div class="field-pill">
          <label for="custTo">To</label>
          <input type="text" id="custTo" name="dest" placeholder="Mumbai">
        </div>
        <div class="field-pill">
          <label for="custDate">Departure Date</label>
          <input type="date" id="custDate" name="ddate">
        </div>
        <button type="submit" class="btn btn-teal">Search Flights</button>
      </div>
    </form>
  </section>

  <section class="dash-grid reveal reveal-d1">
    <a class="action-tile" href="SearchFlightServlet">
      <div class="icon-chip blue">&#128269;</div>
      <strong>Search Flights</strong>
      <span>Filter by departure, destination, date &amp; sort by lowest fare.</span>
    </a>
    <a class="action-tile" href="bookflightServlet">
      <div class="icon-chip">&#127915;</div>
      <strong>Book a Ticket</strong>
      <span>Pick a flight, add passenger details &amp; pay via UPI QR or card.</span>
    </a>
    <a class="action-tile" href="MyBookingsServlet">
      <div class="icon-chip violet">&#128197;</div>
      <strong>My Trips / Cancel</strong>
      <span>View confirmed tickets and cancel anytime with instant refund.</span>
    </a>
    <a class="action-tile" href="TransactionsServlet">
      <div class="icon-chip admin">&#128179;</div>
      <strong>Transactions</strong>
      <span>Track every payment and refund receipt with reference IDs.</span>
    </a>
  </section>
</main>

<script src="js/app.js?v=4"></script>
</body>
</html>
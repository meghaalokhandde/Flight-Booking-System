<%@ page import="com.ruchi.dbs.FlightDBService,com.ruchi.dbs.BookingDBService,com.ruchi.util.HtmlUtil" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
  FlightDBService fdb = new FlightDBService();
  BookingDBService bdb = new BookingDBService();
  int totalFlights = fdb.getAllFlights().size();
  int totalBookings = bdb.getAllBookings().size();
  int totalTx = bdb.getAllTransactions().size();
%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Admin Dashboard - SkyRoute</title>
  <link rel="stylesheet" href="css/style.css?v=4">
</head>
<body class="theme-admin">
<div class="nav-shell">
  <nav class="navbar">
    <a class="brand" href="adminsection.jsp">
      <span class="brand-mark admin">&#128737;</span> SkyRoute Admin
    </a>
    <div class="nav-links">
      <a class="active" href="adminsection.jsp">Dashboard</a>
      <a href="amdflight.jsp">Manage Flights</a>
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
    <a class="active" href="adminsection.jsp">Dashboard</a>
    <a href="amdflight.jsp">Manage Flights</a>
    <a href="GetAllFlightServlet">All Flights</a>
    <a href="SearchFlightServlet">Search Flights</a>
    <a href="MyBookingsServlet">All Bookings</a>
    <a href="TransactionsServlet">All Transactions</a>
    <a class="logout-link" href="LogoutServlet">Logout</a>
  </div>
</div>

<main class="page-wrap">
  <section class="panel reveal">
    <div class="hero-eyebrow" style="color:#e11d48; border-color:#fecdd3;">&#128737; Admin Operations</div>
    <h1 style="font-size: clamp(26px, 4vw, 34px); margin-bottom: 6px;">Admin Dashboard</h1>
    <p class="muted mb-0">Manage schedules, inspect bookings, delete flights, and audit payments &amp; refunds.</p>
  </section>

  <section class="kpi-grid reveal reveal-d1">
    <div class="kpi-card">
      <small>Active Flights</small>
      <strong><%= totalFlights %></strong>
    </div>
    <div class="kpi-card">
      <small>Total Bookings</small>
      <strong><%= totalBookings %></strong>
    </div>
    <div class="kpi-card">
      <small>Transactions</small>
      <strong><%= totalTx %></strong>
    </div>
  </section>

  <section class="dash-grid reveal reveal-d2">
    <a class="action-tile" href="amdflight.jsp">
      <div class="icon-chip admin">&#9998;</div>
      <strong>Add / Update / Delete</strong>
      <span>Create new routes or edit existing flight prices, seats &amp; timings.</span>
    </a>
    <a class="action-tile" href="GetAllFlightServlet">
      <div class="icon-chip blue">&#9992;</div>
      <strong>All Flights</strong>
      <span>Browse all scheduled flights with one-click Delete control.</span>
    </a>
    <a class="action-tile" href="SearchFlightServlet">
      <div class="icon-chip">&#128269;</div>
      <strong>Search Flights</strong>
      <span>Quickly locate flights by city, date, price, or departure time.</span>
    </a>
    <a class="action-tile" href="MyBookingsServlet">
      <div class="icon-chip violet">&#128197;</div>
      <strong>All Bookings</strong>
      <span>Monitor customer reservations and cancel tickets with auto-refund.</span>
    </a>
    <a class="action-tile" href="TransactionsServlet">
      <div class="icon-chip">&#128179;</div>
      <strong>Transactions Ledger</strong>
      <span>Inspect every PAYMENT and REFUND entry with unique references.</span>
    </a>
  </section>
</main>

<script src="js/app.js?v=4"></script>
</body>
</html>
<%@ page import="com.ruchi.pojo.Transaction,com.ruchi.util.HtmlUtil,java.util.ArrayList" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
  boolean isAdmin = "admin".equalsIgnoreCase((String) session.getAttribute("role"));
  ArrayList<Transaction> txList = (ArrayList<Transaction>) request.getAttribute("transactions");
  if (txList == null) {
    response.sendRedirect(request.getContextPath() + "/TransactionsServlet");
    return;
  }
%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Transactions - SkyRoute</title>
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
      <a href="MyBookingsServlet"><%= isAdmin ? "Bookings" : "My Trips" %></a>
      <a class="active" href="TransactionsServlet">Transactions</a>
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
    <a href="MyBookingsServlet"><%= isAdmin ? "Bookings" : "My Trips" %></a>
    <a class="active" href="TransactionsServlet">Transactions</a>
    <a class="logout-link" href="LogoutServlet">Logout</a>
  </div>
</div>

<main class="page-wrap">
  <div class="panel reveal">
    <h2 class="mb-0"><%= isAdmin ? "All Transactions" : "My Transactions" %> <span class="badge badge-teal"><%= txList.size() %></span></h2>
    <p class="muted mb-0" style="font-size:14px;">Every booking records a PAYMENT and every cancellation records a REFUND.</p>
  </div>

  <% if (txList.isEmpty()) { %>
  <div class="panel empty-state">
    <div class="big-icon">&#128179;</div>
    <h3>No transactions yet</h3>
  </div>
  <% } else { %>
  <!-- Desktop Table -->
  <div class="table-wrap desktop-table reveal reveal-d1">
    <table>
      <thead>
      <tr>
        <th>Ref #</th>
        <th>Booking</th>
        <% if (isAdmin) { %><th>User</th><% } %>
        <th>Flight</th>
        <th>Type</th>
        <th>Method</th>
        <th>Amount (&#8377;)</th>
        <th>Status</th>
        <th>Time</th>
      </tr>
      </thead>
      <tbody>
      <% for (Transaction t : txList) {
        boolean isPay = "PAYMENT".equalsIgnoreCase(t.getTxType()); %>
      <tr>
        <td><code><%= HtmlUtil.esc(t.getTxRef()) %></code></td>
        <td>#<%= t.getBid() %></td>
        <% if (isAdmin) { %><td><%= HtmlUtil.esc(t.getUsername()) %></td><% } %>
        <td><%= HtmlUtil.esc(t.getFlightLabel()) %></td>
        <td><span class="badge <%= isPay ? "badge-blue" : "badge-green" %>"><%= HtmlUtil.esc(t.getTxType()) %></span></td>
        <td><%= HtmlUtil.esc(t.getPaymentMethod()) %></td>
        <td><strong>&#8377;<%= String.format("%.2f", t.getAmount()) %></strong></td>
        <td><span class="badge badge-green"><%= HtmlUtil.esc(t.getStatus()) %></span></td>
        <td><%= HtmlUtil.esc(t.getTxTime()) %></td>
      </tr>
      <% } %>
      </tbody>
    </table>
  </div>

  <!-- Mobile Stacked Cards -->
  <div class="tx-cards">
    <% for (Transaction t : txList) {
      boolean isPay = "PAYMENT".equalsIgnoreCase(t.getTxType()); %>
    <div class="tx-card">
      <div class="tx-card-top">
        <span class="badge <%= isPay ? "badge-blue" : "badge-green" %>"><%= HtmlUtil.esc(t.getTxType()) %></span>
        <strong>&#8377;<%= String.format("%.2f", t.getAmount()) %></strong>
      </div>
      <div style="font-size:13.5px; font-weight:600;"><%= HtmlUtil.esc(t.getFlightLabel()) %></div>
      <small class="muted">
        Ref: <code><%= HtmlUtil.esc(t.getTxRef()) %></code> &bull; Booking #<%= t.getBid() %><br>
        <%= HtmlUtil.esc(t.getPaymentMethod()) %> &bull; <%= HtmlUtil.esc(t.getTxTime()) %>
        <% if (isAdmin) { %><br>User: <%= HtmlUtil.esc(t.getUsername()) %><% } %>
      </small>
    </div>
    <% } %>
  </div>
  <% } %>
</main>

<script src="js/app.js?v=4"></script>
</body>
</html>
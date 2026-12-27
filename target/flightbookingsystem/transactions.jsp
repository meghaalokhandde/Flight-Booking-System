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
<title>Transactions - Flight Booking System</title>
<link rel="stylesheet" href="css/style.css">
</head>
<body class="bg-dashboard">
  <div class="topnav">
    <a class="brand" href="<%= isAdmin ? "adminsection.jsp" : "customersection.jsp" %>">
      Flight Booking<%= isAdmin ? " (Admin)" : "" %>
    </a>
    <div class="links">
      <span class="user-badge"><%= HtmlUtil.esc(session.getAttribute("user")) %></span>
      <a href="<%= isAdmin ? "adminsection.jsp" : "customersection.jsp" %>"><%= isAdmin ? "Dashboard" : "Home" %></a>
      <% if (isAdmin) { %>
        <a href="amdflight.jsp">Manage Flights</a>
      <% } %>
      <a href="SearchFlightServlet">Search</a>
      <% if (!isAdmin) { %>
        <a href="bookflightServlet">Book Ticket</a>
      <% } %>
      <a href="MyBookingsServlet"><%= isAdmin ? "Bookings" : "My Bookings" %></a>
      <a class="active" href="TransactionsServlet">Transactions</a>
      <a class="logout" href="LogoutServlet">Logout</a>
    </div>
  </div>

  <div class="container">
    <div class="card">
      <h2><%= isAdmin ? "All Transactions" : "My Transactions" %></h2>
      <p class="subtitle">Every ticket booking logs a PAYMENT and every cancellation logs a REFUND.</p>

      <div class="table-wrap">
        <table>
          <thead>
            <tr>
              <th>Ref #</th>
              <th>Booking ID</th>
              <% if (isAdmin) { %><th>User</th><% } %>
              <th>Flight</th>
              <th>Type</th>
              <th>Method</th>
              <th>Amount (&#8377;)</th>
              <th>Status</th>
              <th>Date / Time</th>
            </tr>
          </thead>
          <tbody>
            <% if (txList.isEmpty()) { %>
              <tr><td colspan="<%= isAdmin ? 9 : 8 %>" class="text-center">No transactions recorded yet.</td></tr>
            <% } else {
                 for (Transaction t : txList) {
                   boolean isPayment = "PAYMENT".equalsIgnoreCase(t.getTxType()); %>
              <tr>
                <td><code><%= HtmlUtil.esc(t.getTxRef()) %></code></td>
                <td>#<%= t.getBid() %></td>
                <% if (isAdmin) { %><td><%= HtmlUtil.esc(t.getUsername()) %></td><% } %>
                <td><%= HtmlUtil.esc(t.getFlightLabel()) %></td>
                <td>
                  <span class="badge <%= isPayment ? "badge-blue" : "badge-green" %>">
                    <%= HtmlUtil.esc(t.getTxType()) %>
                  </span>
                </td>
                <td><%= HtmlUtil.esc(t.getPaymentMethod()) %></td>
                <td><%= String.format("%.2f", t.getAmount()) %></td>
                <td><span class="badge badge-green"><%= HtmlUtil.esc(t.getStatus()) %></span></td>
                <td><%= HtmlUtil.esc(t.getTxTime()) %></td>
              </tr>
            <%   }
               } %>
          </tbody>
        </table>
      </div>
    </div>
  </div>
</body>
</html>

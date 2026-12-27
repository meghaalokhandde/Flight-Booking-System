<%@ page import="com.ruchi.pojo.Booking,com.ruchi.util.HtmlUtil,java.util.ArrayList" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
  boolean isAdmin = "admin".equalsIgnoreCase((String) session.getAttribute("role"));
  ArrayList<Booking> bookings = (ArrayList<Booking>) request.getAttribute("bookings");
  if (bookings == null) {
    response.sendRedirect(request.getContextPath() + "/MyBookingsServlet");
    return;
  }
%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title><%= isAdmin ? "All Bookings" : "My Bookings" %> - Flight Booking System</title>
<link rel="stylesheet" href="css/style.css">
</head>
<body class="bg-flights">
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
      <a class="active" href="MyBookingsServlet"><%= isAdmin ? "Bookings" : "My Bookings" %></a>
      <a href="TransactionsServlet">Transactions</a>
      <a class="logout" href="LogoutServlet">Logout</a>
    </div>
  </div>

  <div class="container">
    <div class="card">
      <h2><%= isAdmin ? "All Bookings" : "My Bookings" %></h2>

      <% String msg = (String) request.getAttribute("msg");
         if (msg != null) { %>
        <div class="alert alert-success"><%= HtmlUtil.esc(msg) %></div>
      <% } %>
      <% String error = (String) request.getAttribute("error");
         if (error != null) { %>
        <div class="alert alert-error"><%= HtmlUtil.esc(error) %></div>
      <% } %>

      <div class="table-wrap">
        <table>
          <thead>
            <tr>
              <th>Booking ID</th>
              <% if (isAdmin) { %><th>User</th><% } %>
              <th>Flight</th>
              <th>Passenger</th>
              <th>Seats</th>
              <th>Total (&#8377;)</th>
              <th>Booked At</th>
              <th>Status</th>
              <th>Action</th>
            </tr>
          </thead>
          <tbody>
            <% if (bookings.isEmpty()) { %>
              <tr><td colspan="<%= isAdmin ? 9 : 8 %>" class="text-center">No bookings found.</td></tr>
            <% } else {
                 for (Booking b : bookings) {
                   boolean confirmed = "CONFIRMED".equalsIgnoreCase(b.getStatus()); %>
              <tr>
                <td>#<%= b.getBid() %></td>
                <% if (isAdmin) { %><td><%= HtmlUtil.esc(b.getUsername()) %></td><% } %>
                <td><%= HtmlUtil.esc(b.getFlightLabel()) %></td>
                <td><%= HtmlUtil.esc(b.getPassengerName()) %></td>
                <td><%= b.getSeatsBooked() %></td>
                <td><%= String.format("%.2f", b.getTotalPrice()) %></td>
                <td><%= HtmlUtil.esc(b.getBookedAt()) %></td>
                <td>
                  <span class="badge <%= confirmed ? "badge-green" : "badge-red" %>">
                    <%= HtmlUtil.esc(b.getStatus()) %>
                  </span>
                </td>
                <td>
                  <% if (confirmed) { %>
                    <form action="CancelTicketServlet" method="post" style="display:inline;"
                          onsubmit="return confirm('Cancel booking #<%= b.getBid() %> and issue refund?');">
                      <input type="hidden" name="bid" value="<%= b.getBid() %>">
                      <button type="submit" class="btn btn-danger btn-sm">Cancel Ticket</button>
                    </form>
                  <% } else { %>
                    <span style="color:#64748b; font-size:12px;">Cancelled</span>
                  <% } %>
                </td>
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

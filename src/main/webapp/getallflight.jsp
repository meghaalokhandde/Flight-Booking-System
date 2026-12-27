<%@ page import="com.ruchi.pojo.Flight,com.ruchi.util.HtmlUtil,java.util.ArrayList" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
  boolean isAdmin = "admin".equalsIgnoreCase((String) session.getAttribute("role"));
  ArrayList<Flight> list = (ArrayList<Flight>) request.getAttribute("allflights");
  if (list == null) {
    response.sendRedirect(request.getContextPath() + "/GetAllFlightServlet");
    return;
  }
%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>All Flights - Flight Booking System</title>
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
      <a class="active" href="GetAllFlightServlet">All Flights</a>
      <a href="SearchFlightServlet">Search</a>
      <% if (!isAdmin) { %>
        <a href="bookflightServlet">Book Ticket</a>
      <% } %>
      <a href="MyBookingsServlet"><%= isAdmin ? "Bookings" : "My Bookings" %></a>
      <a href="TransactionsServlet">Transactions</a>
      <a class="logout" href="LogoutServlet">Logout</a>
    </div>
  </div>

  <div class="container">
    <div class="card">
      <h2>All Flights</h2>

      <% String msg = (String) request.getAttribute("msg");
         if (msg != null) {
           boolean ok = msg.toLowerCase().contains("success"); %>
        <div class="alert <%= ok ? "alert-success" : "alert-error" %>"><%= HtmlUtil.esc(msg) %></div>
      <% } %>

      <div class="table-wrap">
        <table>
          <thead>
            <tr>
              <th>S.No</th>
              <th>Flight ID</th>
              <th>Flight Name</th>
              <th>Departure</th>
              <th>Destination</th>
              <th>Date</th>
              <th>Time</th>
              <th>Seats</th>
              <th>Price (&#8377;)</th>
              <th>Action</th>
            </tr>
          </thead>
          <tbody>
            <% if (list.isEmpty()) { %>
              <tr><td colspan="10" class="text-center">No flights found.</td></tr>
            <% } else {
                 for (int i = 0; i < list.size(); i++) {
                   Flight f = list.get(i); %>
              <tr>
                <td><%= i + 1 %></td>
                <td><%= f.getFid() %></td>
                <td><%= HtmlUtil.esc(f.getFname()) %></td>
                <td><%= HtmlUtil.esc(f.getDepart()) %></td>
                <td><%= HtmlUtil.esc(f.getDest()) %></td>
                <td><%= HtmlUtil.esc(f.getDdate()) %></td>
                <td><%= HtmlUtil.esc(f.getDtime()) %></td>
                <td><%= f.getSeats() %></td>
                <td><%= String.format("%.2f", f.getPrice()) %></td>
                <td>
                  <% if (isAdmin) { %>
                    <form action="AMDFlightServlet" method="post" style="display:inline;"
                          onsubmit="return confirm('Delete flight #<%= f.getFid() %>?');">
                      <input type="hidden" name="fid" value="<%= f.getFid() %>">
                      <input type="hidden" name="amdf" value="Delete Flight">
                      <input type="hidden" name="redirect" value="list">
                      <button type="submit" class="btn btn-danger btn-sm">Delete</button>
                    </form>
                  <% } else if (f.getSeats() > 0) { %>
                    <a class="btn btn-primary btn-sm" href="bookflightServlet?fid=<%= f.getFid() %>">Book</a>
                  <% } else { %>
                    <span class="badge badge-red">Full</span>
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
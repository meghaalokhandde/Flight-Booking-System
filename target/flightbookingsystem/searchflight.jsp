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
  <title>Search Flights - Flight Booking System</title>
  <link rel="stylesheet" href="css/style.css">
</head>
<body class="bg-flights">
<div class="topnav">
  <a class="brand" href="<%= isAdmin ? "adminsection.jsp" : "customersection.jsp" %>">
    &#9992; Flight Booking<%= isAdmin ? " (Admin)" : "" %>
  </a>
  <div class="links">
    <span class="user-badge"><%= HtmlUtil.esc(session.getAttribute("user")) %></span>
    <a href="<%= isAdmin ? "adminsection.jsp" : "customersection.jsp" %>"><%= isAdmin ? "Dashboard" : "Home" %></a>
    <% if (isAdmin) { %>
    <a href="amdflight.jsp">Manage Flights</a>
    <% } %>
    <a href="GetAllFlightServlet">All Flights</a>
    <a class="active" href="SearchFlightServlet">Search</a>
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
    <h2>Search Flights</h2>
    <p class="subtitle">Type or pick a city from suggestions, choose a date, and sort by price or time.</p>

    <% String msg = (String) request.getAttribute("msg");
      if (msg != null) { %>
    <div class="alert alert-error"><%= HtmlUtil.esc(msg) %></div>
    <% } %>

    <form action="SearchFlightServlet" method="get">
      <div class="form-grid">
        <div class="form-group">
          <label for="depart">From (Departure)</label>
          <input type="text" id="depart" name="depart" list="departList"
                 value="<%= HtmlUtil.esc(depart) %>" placeholder="e.g. Delhi">
          <datalist id="departList">
            <% if (departures != null) {
              for (String c : departures) { %>
            <option value="<%= HtmlUtil.esc(c) %>"></option>
            <%   }
            } %>
          </datalist>
        </div>
        <div class="form-group">
          <label for="dest">To (Destination)</label>
          <input type="text" id="dest" name="dest" list="destList"
                 value="<%= HtmlUtil.esc(dest) %>" placeholder="e.g. Mumbai">
          <datalist id="destList">
            <% if (destinations != null) {
              for (String c : destinations) { %>
            <option value="<%= HtmlUtil.esc(c) %>"></option>
            <%   }
            } %>
          </datalist>
        </div>
        <div class="form-group">
          <label for="ddate">Date</label>
          <input type="date" id="ddate" name="ddate" value="<%= HtmlUtil.esc(ddate) %>">
        </div>
        <div class="form-group">
          <label for="sortBy">Sort By</label>
          <select id="sortBy" name="sortBy">
            <option value="date_asc" <%= "date_asc".equals(sortBy) ? "selected" : "" %>>Earliest Date</option>
            <option value="price_asc" <%= "price_asc".equals(sortBy) ? "selected" : "" %>>Lowest Price</option>
            <option value="price_desc" <%= "price_desc".equals(sortBy) ? "selected" : "" %>>Highest Price</option>
            <option value="time_asc" <%= "time_asc".equals(sortBy) ? "selected" : "" %>>Departure Time</option>
          </select>
        </div>
      </div>
      <div class="btn-row">
        <button type="submit" class="btn btn-primary">Search Flights</button>
        <a href="SearchFlightServlet" class="btn btn-secondary">Clear</a>
      </div>
    </form>
  </div>

  <div class="card">
    <h3>Matching Flights (<%= results.size() %>)</h3>
    <div class="table-wrap">
      <table>
        <thead>
        <tr>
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
        <% if (results.isEmpty()) { %>
        <tr><td colspan="9" class="text-center">No matching flights found.</td></tr>
        <% } else {
          for (Flight f : results) { %>
        <tr>
          <td><%= f.getFid() %></td>
          <td><%= HtmlUtil.esc(f.getFname()) %></td>
          <td><%= HtmlUtil.esc(f.getDepart()) %></td>
          <td><%= HtmlUtil.esc(f.getDest()) %></td>
          <td><%= HtmlUtil.esc(f.getDdate()) %></td>
          <td><%= HtmlUtil.esc(f.getDtime()) %></td>
          <td><%= f.getSeats() %></td>
          <td><strong><%= String.format("%.2f", f.getPrice()) %></strong></td>
          <td>
            <% if (f.getSeats() > 0 && !isAdmin) { %>
            <a class="btn btn-success btn-sm" href="bookflightServlet?fid=<%= f.getFid() %>">Book Ticket</a>
            <% } else if (isAdmin) { %>
            <form action="AMDFlightServlet" method="post" style="display:inline;"
                  onsubmit="return confirm('Delete flight #<%= f.getFid() %>?');">
              <input type="hidden" name="fid" value="<%= f.getFid() %>">
              <input type="hidden" name="amdf" value="Delete Flight">
              <input type="hidden" name="redirect" value="list">
              <button type="submit" class="btn btn-danger btn-sm">Delete</button>
            </form>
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
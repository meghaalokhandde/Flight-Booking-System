package com.servlet;

import java.io.IOException;
import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.ruchi.dbs.BookingDBService;

@WebServlet("/CancelTicketServlet")
public class CancelTicketServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		HttpSession session = request.getSession(false);
		String username = (session != null) ? (String) session.getAttribute("user") : null;
		String role = (session != null) ? (String) session.getAttribute("role") : null;
		if (username == null) {
			response.sendRedirect(request.getContextPath() + "/login.jsp");
			return;
		}

		int bid;
		try {
			bid = Integer.parseInt(request.getParameter("bid"));
		} catch (Exception e) {
			response.sendRedirect(request.getContextPath() + "/MyBookingsServlet?err="
					+ URLEncoder.encode("Invalid booking ID.", StandardCharsets.UTF_8));
			return;
		}

		BookingDBService bdb = new BookingDBService();
		boolean isAdmin = "admin".equalsIgnoreCase(role);
		String err = bdb.cancelTicket(bid, username, isAdmin);
		if (err == null) {
			response.sendRedirect(request.getContextPath() + "/MyBookingsServlet?msg=cancelled");
		} else {
			response.sendRedirect(request.getContextPath() + "/MyBookingsServlet?err="
					+ URLEncoder.encode(err, StandardCharsets.UTF_8));
		}
	}
}

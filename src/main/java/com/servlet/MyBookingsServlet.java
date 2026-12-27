package com.servlet;

import java.io.IOException;
import java.util.ArrayList;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.ruchi.dbs.BookingDBService;
import com.ruchi.pojo.Booking;

@WebServlet("/MyBookingsServlet")
public class MyBookingsServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	@Override
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		HttpSession session = request.getSession(false);
		String username = (session != null) ? (String) session.getAttribute("user") : null;
		String role = (session != null) ? (String) session.getAttribute("role") : null;
		if (username == null) {
			response.sendRedirect(request.getContextPath() + "/login.jsp");
			return;
		}

		BookingDBService bdb = new BookingDBService();
		ArrayList<Booking> bookings = "admin".equalsIgnoreCase(role)
				? bdb.getAllBookings()
				: bdb.getBookingsByUser(username);

		String msgCode = request.getParameter("msg");
		if ("booked".equals(msgCode)) {
			request.setAttribute("msg", "Ticket booked successfully! Payment transaction recorded.");
		} else if ("cancelled".equals(msgCode)) {
			request.setAttribute("msg", "Ticket cancelled successfully! Seats restored and refund transaction recorded.");
		} else if (request.getParameter("err") != null) {
			request.setAttribute("error", request.getParameter("err"));
		}

		request.setAttribute("bookings", bookings);
		RequestDispatcher rd = request.getRequestDispatcher("/mybookings.jsp");
		rd.forward(request, response);
	}
}

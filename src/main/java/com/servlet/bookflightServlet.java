package com.servlet;

import java.io.IOException;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Map;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.ruchi.dbs.FlightDBService;
import com.ruchi.pojo.Flight;

@WebServlet("/bookflightServlet")
public class bookflightServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	@Override
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		loadBookingPage(request, response);
	}

	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		HttpSession session = request.getSession(false);
		String username = (session != null) ? (String) session.getAttribute("user") : null;
		if (username == null) {
			response.sendRedirect(request.getContextPath() + "/customerlogin.jsp");
			return;
		}

		String fidParam = request.getParameter("fid");
		String passengerName = request.getParameter("passengerName");
		String seatsParam = request.getParameter("seats");
		String paymentMethod = request.getParameter("paymentMethod");

		int fid;
		int seats;
		try {
			fid = Integer.parseInt(fidParam);
			seats = Integer.parseInt(seatsParam);
		} catch (Exception e) {
			request.setAttribute("error", "Please select a flight and enter a valid number of seats.");
			loadBookingPage(request, response);
			return;
		}

		if (seats <= 0 || seats > 10) {
			request.setAttribute("error", "Please select between 1 and 10 seats.");
			request.setAttribute("selectedFid", fidParam);
			loadBookingPage(request, response);
			return;
		}

		if (passengerName == null || passengerName.trim().isEmpty()) {
			request.setAttribute("error", "Passenger name is required.");
			request.setAttribute("selectedFid", fidParam);
			loadBookingPage(request, response);
			return;
		}

		FlightDBService fdb = new FlightDBService();
		Flight flight = fdb.getFlight(fid);
		if (flight == null) {
			request.setAttribute("error", "Selected flight was not found.");
			loadBookingPage(request, response);
			return;
		}

		if (flight.getSeats() < seats) {
			request.setAttribute("error", "Only " + flight.getSeats() + " seat(s) left on this flight.");
			request.setAttribute("selectedFid", fidParam);
			loadBookingPage(request, response);
			return;
		}

		double totalAmount = flight.getPrice() * seats;
		String safeMethod = (paymentMethod == null || paymentMethod.trim().isEmpty()) ? "UPI" : paymentMethod.trim();

		Map<String, Object> pending = new HashMap<>();
		pending.put("fid", flight.getFid());
		pending.put("fname", flight.getFname());
		pending.put("depart", flight.getDepart());
		pending.put("dest", flight.getDest());
		pending.put("ddate", flight.getDdate());
		pending.put("dtime", flight.getDtime());
		pending.put("unitPrice", flight.getPrice());
		pending.put("seats", seats);
		pending.put("totalAmount", totalAmount);
		pending.put("passengerName", passengerName.trim());
		pending.put("paymentMethod", safeMethod);
		pending.put("username", username);

		session.setAttribute("pendingBooking", pending);
		response.sendRedirect(request.getContextPath() + "/payment.jsp");
	}

	private void loadBookingPage(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		String depart = request.getParameter("depart");
		String dest = request.getParameter("dest");
		String ddate = request.getParameter("ddate");
		String selectedFid = request.getParameter("fid");

		FlightDBService fdb = new FlightDBService();
		ArrayList<Flight> flights = fdb.searchFlights(depart, dest, ddate);

		request.setAttribute("allflights", flights);
		if (selectedFid != null) {
			request.setAttribute("selectedFid", selectedFid);
		}
		RequestDispatcher rd = request.getRequestDispatcher("/bookingsection.jsp");
		rd.forward(request, response);
	}
}
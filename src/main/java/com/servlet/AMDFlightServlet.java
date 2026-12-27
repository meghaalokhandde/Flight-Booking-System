package com.servlet;

import java.io.IOException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.ruchi.dbs.FlightDBService;
import com.ruchi.pojo.Flight;

@WebServlet("/AMDFlightServlet")
public class AMDFlightServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	@Override
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		response.sendRedirect(request.getContextPath() + "/amdflight.jsp");
	}

	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		String action = request.getParameter("amdf");
		String redirectTo = request.getParameter("redirect");
		FlightDBService fdb = new FlightDBService();

		if (action == null || action.trim().isEmpty()) {
			request.setAttribute("msg", "Invalid action.");
			forward(request, response, "/amdflight.jsp");
			return;
		}

		try {
			if ("Delete Flight".equals(action)) {
				int fid = parsePositiveInt(request.getParameter("fid"), "Flight ID");
				if (fdb.deleteFlight(fid)) {
					request.setAttribute("msg", "Flight #" + fid + " deleted successfully.");
				} else {
					request.setAttribute("msg", "Flight #" + fid + " could not be deleted (not found).");
				}
				if ("list".equals(redirectTo)) {
					request.setAttribute("allflights", fdb.getAllFlights());
					forward(request, response, "/getallflight.jsp");
					return;
				}
			} else if ("Add Flight".equals(action)) {
				Flight f = readFlightFields(request);
				if (fdb.addFlight(f)) {
					request.setAttribute("msg", "Flight added successfully.");
				} else {
					request.setAttribute("msg", "Flight could not be added.");
				}
			} else if ("Update Flight".equals(action)) {
				int fid = parsePositiveInt(request.getParameter("fid"), "Flight ID");
				Flight f = readFlightFields(request);
				f.setFid(fid);
				if (fdb.updateFlight(f)) {
					request.setAttribute("msg", "Flight #" + fid + " updated successfully.");
				} else {
					request.setAttribute("msg", "Flight #" + fid + " could not be updated (not found).");
				}
			} else {
				request.setAttribute("msg", "Unknown action: " + action);
			}
		} catch (IllegalArgumentException e) {
			request.setAttribute("msg", e.getMessage());
			if ("list".equals(redirectTo)) {
				request.setAttribute("allflights", fdb.getAllFlights());
				forward(request, response, "/getallflight.jsp");
				return;
			}
		}

		forward(request, response, "/amdflight.jsp");
	}

	private Flight readFlightFields(HttpServletRequest request) {
		String fname = requireNonEmpty(request.getParameter("fname"), "Flight Name");
		String depart = requireNonEmpty(request.getParameter("from"), "From (Departure)");
		String dest = requireNonEmpty(request.getParameter("to"), "To (Destination)");
		String ddate = requireNonEmpty(request.getParameter("ddate"), "Date");
		String dtime = requireNonEmpty(request.getParameter("dtime"), "Time");
		int seats = parsePositiveInt(request.getParameter("seats"), "Seats");
		double price = parsePositiveDouble(request.getParameter("price"), "Price");

		Flight f = new Flight();
		f.setFname(fname);
		f.setDepart(depart);
		f.setDest(dest);
		f.setDdate(ddate);
		f.setDtime(dtime);
		f.setSeats(seats);
		f.setPrice(price);
		return f;
	}

	private String requireNonEmpty(String value, String label) {
		if (value == null || value.trim().isEmpty()) {
			throw new IllegalArgumentException(label + " is required.");
		}
		return value.trim();
	}

	private int parsePositiveInt(String value, String label) {
		try {
			int n = Integer.parseInt(requireNonEmpty(value, label));
			if (n <= 0) {
				throw new IllegalArgumentException(label + " must be greater than 0.");
			}
			return n;
		} catch (NumberFormatException e) {
			throw new IllegalArgumentException(label + " must be a valid number.");
		}
	}

	private double parsePositiveDouble(String value, String label) {
		try {
			double d = Double.parseDouble(requireNonEmpty(value, label));
			if (d <= 0) {
				throw new IllegalArgumentException(label + " must be greater than 0.");
			}
			return d;
		} catch (NumberFormatException e) {
			throw new IllegalArgumentException(label + " must be a valid amount.");
		}
	}

	private void forward(HttpServletRequest request, HttpServletResponse response, String target)
			throws ServletException, IOException {
		RequestDispatcher rd = request.getRequestDispatcher(target);
		rd.forward(request, response);
	}
}

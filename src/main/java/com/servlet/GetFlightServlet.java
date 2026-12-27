package com.servlet;

import java.io.IOException;
import java.util.ArrayList;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.ruchi.dbs.FlightDBService;
import com.ruchi.pojo.Flight;

@WebServlet("/GetFlightServlet")
public class GetFlightServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	@Override
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		doPost(request, response);
	}

	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		String fidParam = request.getParameter("fid");
		FlightDBService fdb = new FlightDBService();
		ArrayList<Flight> results = new ArrayList<>();

		if (fidParam != null && !fidParam.trim().isEmpty()) {
			try {
				int fid = Integer.parseInt(fidParam.trim());
				Flight f = fdb.getFlight(fid);
				if (f != null) {
					results.add(f);
				} else {
					request.setAttribute("msg", "No flight found with ID #" + fid);
				}
			} catch (NumberFormatException e) {
				request.setAttribute("msg", "Flight ID must be a number.");
			}
		} else {
			results = fdb.getAllFlights();
		}

		request.setAttribute("results", results);
		RequestDispatcher rd = request.getRequestDispatcher("/searchflight.jsp");
		rd.forward(request, response);
	}
}

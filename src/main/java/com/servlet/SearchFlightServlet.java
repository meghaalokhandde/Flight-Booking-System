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

@WebServlet("/SearchFlightServlet")
public class SearchFlightServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	@Override
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		handleSearch(request, response);
	}

	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		handleSearch(request, response);
	}

	private void handleSearch(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		String depart = request.getParameter("depart");
		String dest = request.getParameter("dest");
		String ddate = request.getParameter("ddate");
		String sortBy = request.getParameter("sortBy");

		FlightDBService fdb = new FlightDBService();
		ArrayList<Flight> results = fdb.searchFlights(depart, dest, ddate, sortBy);

		request.setAttribute("results", results);
		request.setAttribute("departures", fdb.getDistinctDepartures());
		request.setAttribute("destinations", fdb.getDistinctDestinations());
		request.setAttribute("depart", depart != null ? depart : "");
		request.setAttribute("dest", dest != null ? dest : "");
		request.setAttribute("ddate", ddate != null ? ddate : "");
		request.setAttribute("sortBy", sortBy != null ? sortBy : "date_asc");

		RequestDispatcher rd = request.getRequestDispatcher("/searchflight.jsp");
		rd.forward(request, response);
	}
}
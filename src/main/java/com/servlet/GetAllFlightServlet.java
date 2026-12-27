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

@WebServlet("/GetAllFlightServlet")
public class GetAllFlightServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	@Override
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		FlightDBService fdb = new FlightDBService();
		ArrayList<Flight> list = fdb.getAllFlights();
		request.setAttribute("allflights", list);
		RequestDispatcher rd = request.getRequestDispatcher("/getallflight.jsp");
		rd.forward(request, response);
	}
}

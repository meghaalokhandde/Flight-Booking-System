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
import com.ruchi.pojo.Transaction;

@WebServlet("/TransactionsServlet")
public class TransactionsServlet extends HttpServlet {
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
		ArrayList<Transaction> txList = "admin".equalsIgnoreCase(role)
				? bdb.getAllTransactions()
				: bdb.getTransactionsByUser(username);

		request.setAttribute("transactions", txList);
		RequestDispatcher rd = request.getRequestDispatcher("/transactions.jsp");
		rd.forward(request, response);
	}
}

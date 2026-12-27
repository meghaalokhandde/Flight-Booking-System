package com.servlet;

import java.io.IOException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.ruchi.dbs.DBService;

@WebServlet("/RegisterServlet")
public class RegisterServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
	private static final String ADMIN_SECRET = System.getenv().getOrDefault("ADMIN_SECRET", "ADMIN@2026");

	@Override
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		response.sendRedirect(request.getContextPath() + "/index.jsp");
	}

	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		String role = "admin".equalsIgnoreCase(request.getParameter("role")) ? "admin" : "customer";
		String regPage = "admin".equals(role) ? "/adminregister.jsp" : "/customerregister.jsp";
		String loginPage = "admin".equals(role) ? "/adminlogin.jsp" : "/customerlogin.jsp";

		String username = request.getParameter("username");
		String password = request.getParameter("password");
		String confirm = request.getParameter("confirmPassword");
		String adminCode = request.getParameter("adminCode");

		if (username == null || username.trim().isEmpty()
				|| password == null || password.length() < 4) {
			request.setAttribute("msg", "Username is required and password must be at least 4 characters.");
			forward(request, response, regPage);
			return;
		}

		if (confirm == null || !password.equals(confirm)) {
			request.setAttribute("msg", "Passwords do not match.");
			forward(request, response, regPage);
			return;
		}

		if ("admin".equals(role) && (adminCode == null || !ADMIN_SECRET.equals(adminCode.trim()))) {
			request.setAttribute("msg", "Invalid Admin Secret Code.");
			forward(request, response, regPage);
			return;
		}

		DBService db = new DBService();
		if (db.usernameExists(username)) {
			request.setAttribute("msg", "That username/email is already registered.");
			forward(request, response, regPage);
			return;
		}

		if (db.registerUser(username, password, role)) {
			request.setAttribute("success",
					("admin".equals(role) ? "Admin" : "Customer") + " account created successfully! Please login.");
			forward(request, response, loginPage);
		} else {
			request.setAttribute("msg", "Could not create account. Please try again.");
			forward(request, response, regPage);
		}
	}

	private void forward(HttpServletRequest request, HttpServletResponse response, String page)
			throws ServletException, IOException {
		RequestDispatcher rd = request.getRequestDispatcher(page);
		rd.forward(request, response);
	}
}
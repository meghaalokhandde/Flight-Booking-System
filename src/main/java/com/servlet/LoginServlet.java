package com.servlet;

import java.io.IOException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.ruchi.dbs.DBService;
import com.ruchi.pojo.UserInfo;

@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	@Override
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		response.sendRedirect(request.getContextPath() + "/index.jsp");
	}

	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		String username = request.getParameter("username");
		String password = request.getParameter("password");
		String expectedRole = request.getParameter("expectedRole");
		String returnPage = "admin".equalsIgnoreCase(expectedRole)
				? "/adminlogin.jsp"
				: "/customerlogin.jsp";

		if (username == null || username.trim().isEmpty() || password == null || password.isEmpty()) {
			request.setAttribute("msg", "Please enter both email/username and password.");
			RequestDispatcher rd = request.getRequestDispatcher(returnPage);
			rd.forward(request, response);
			return;
		}

		UserInfo probe = new UserInfo();
		probe.setUsername(username.trim());
		probe.setPassword(password);

		DBService db = new DBService();
		UserInfo user = db.checkUserCredential(probe);

		if (user != null && user.getRole() != null) {
			String actualRole = user.getRole().toLowerCase();

			if (expectedRole != null && !expectedRole.trim().isEmpty()
					&& !actualRole.equalsIgnoreCase(expectedRole.trim())) {
				String wrongMsg = "admin".equalsIgnoreCase(expectedRole)
						? "This is a Customer account. Please use Customer Login."
						: "This is an Admin account. Please use Admin Login.";
				request.setAttribute("msg", wrongMsg);
				RequestDispatcher rd = request.getRequestDispatcher(returnPage);
				rd.forward(request, response);
				return;
			}

			HttpSession oldSession = request.getSession(false);
			if (oldSession != null) {
				oldSession.invalidate();
			}
			HttpSession session = request.getSession(true);
			session.setAttribute("user", user.getUsername());
			session.setAttribute("role", actualRole);

			if ("admin".equals(actualRole)) {
				response.sendRedirect(request.getContextPath() + "/adminsection.jsp");
			} else {
				response.sendRedirect(request.getContextPath() + "/customersection.jsp");
			}
			return;
		}

		request.setAttribute("msg", "Invalid Username / Password");
		RequestDispatcher rd = request.getRequestDispatcher(returnPage);
		rd.forward(request, response);
	}
}
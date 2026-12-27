package com.servlet;

import java.io.IOException;
import java.util.Set;

import javax.servlet.Filter;
import javax.servlet.FilterChain;
import javax.servlet.ServletException;
import javax.servlet.ServletRequest;
import javax.servlet.ServletResponse;
import javax.servlet.annotation.WebFilter;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebFilter("/*")
public class AuthFilter implements Filter {

	private static final Set<String> ADMIN_PATHS = Set.of(
			"/adminsection.jsp",
			"/amdflight.jsp",
			"/AMDFlightServlet"
	);

	private static final Set<String> AUTH_PATHS = Set.of(
			"/customersection.jsp",
			"/bookingsection.jsp",
			"/bookflightServlet",
			"/payment.jsp",
			"/ConfirmPaymentServlet",
			"/ticket.jsp",
			"/mybookings.jsp",
			"/MyBookingsServlet",
			"/CancelTicketServlet",
			"/transactions.jsp",
			"/TransactionsServlet",
			"/getallflight.jsp",
			"/GetAllFlightServlet",
			"/searchflight.jsp",
			"/SearchFlightServlet",
			"/GetFlightServlet"
	);

	@Override
	public void doFilter(ServletRequest req, ServletResponse res, FilterChain chain)
			throws IOException, ServletException {
		HttpServletRequest request = (HttpServletRequest) req;
		HttpServletResponse response = (HttpServletResponse) res;

		String ctx = request.getContextPath();
		String path = request.getRequestURI().substring(ctx.length());

		boolean requiresAdmin = ADMIN_PATHS.contains(path);
		boolean requiresAuth = requiresAdmin || AUTH_PATHS.contains(path);

		if (!requiresAuth) {
			chain.doFilter(req, res);
			return;
		}

		HttpSession session = request.getSession(false);
		String user = (session != null) ? (String) session.getAttribute("user") : null;
		String role = (session != null) ? (String) session.getAttribute("role") : null;

		if (user == null || role == null) {
			response.sendRedirect(ctx + (requiresAdmin ? "/adminlogin.jsp" : "/customerlogin.jsp"));
			return;
		}

		if (requiresAdmin && !"admin".equalsIgnoreCase(role)) {
			response.sendRedirect(ctx + "/customersection.jsp");
			return;
		}

		chain.doFilter(req, res);
	}
}
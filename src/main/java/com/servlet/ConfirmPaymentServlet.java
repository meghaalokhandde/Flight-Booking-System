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

import com.ruchi.dbs.BookingDBService;
import com.ruchi.pojo.Booking;
import com.ruchi.pojo.Transaction;

@WebServlet("/ConfirmPaymentServlet")
public class ConfirmPaymentServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.sendRedirect(request.getContextPath() + "/payment.jsp");
    }

    @Override
    @SuppressWarnings("unchecked")
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        String username = (session != null) ? (String) session.getAttribute("user") : null;
        if (username == null) {
            response.sendRedirect(request.getContextPath() + "/customerlogin.jsp");
            return;
        }

        Map<String, Object> pending = (Map<String, Object>) session.getAttribute("pendingBooking");
        if (pending == null) {
            response.sendRedirect(request.getContextPath() + "/bookflightServlet");
            return;
        }

        String method = request.getParameter("paymentMethod");
        if (method == null || method.trim().isEmpty()) {
            method = (String) pending.get("paymentMethod");
        }
        method = method.trim();

        String maskedPaymentLabel;
        try {
            if ("UPI".equalsIgnoreCase(method)) {
                String upiId = trimSafe(request.getParameter("upiId"));
                String paidViaQr = request.getParameter("paidViaQr");
                if (!upiId.isEmpty()) {
                    if (!upiId.matches("^[a-zA-Z0-9._-]+@[a-zA-Z0-9.-]+$")) {
                        throw new IllegalArgumentException("Please enter a valid UPI ID (e.g. name@okaxis).");
                    }
                    maskedPaymentLabel = "UPI (" + upiId + ")";
                } else if ("on".equals(paidViaQr) || "true".equals(paidViaQr)) {
                    maskedPaymentLabel = "UPI (QR Scan)";
                } else {
                    throw new IllegalArgumentException("Enter your UPI ID or confirm that you scanned the QR code.");
                }
            } else if ("Credit Card".equalsIgnoreCase(method) || "Debit Card".equalsIgnoreCase(method)) {
                String cardName = trimSafe(request.getParameter("cardName"));
                String rawNumber = trimSafe(request.getParameter("cardNumber")).replaceAll("\\s+", "");
                String expiry = trimSafe(request.getParameter("expiry"));
                String cvv = trimSafe(request.getParameter("cvv"));

                if (cardName.isEmpty()) {
                    throw new IllegalArgumentException("Cardholder name is required.");
                }
                if (!rawNumber.matches("^\\d{16}$")) {
                    throw new IllegalArgumentException("Card number must be 16 digits.");
                }
                if (!expiry.matches("^(0[1-9]|1[0-2])/\\d{2}$")) {
                    throw new IllegalArgumentException("Expiry must be in MM/YY format.");
                }
                if (!cvv.matches("^\\d{3,4}$")) {
                    throw new IllegalArgumentException("CVV must be 3 or 4 digits.");
                }
                // Never store full card number or CVV!
                String last4 = rawNumber.substring(12);
                maskedPaymentLabel = method + " (**** " + last4 + ")";
            } else if ("Net Banking".equalsIgnoreCase(method)) {
                String bankName = trimSafe(request.getParameter("bankName"));
                String bankVerified = request.getParameter("bankVerified");
                if (bankName.isEmpty()) {
                    throw new IllegalArgumentException("Please choose a bank.");
                }
                if (!"on".equals(bankVerified) && !"true".equals(bankVerified)) {
                    throw new IllegalArgumentException("Please confirm the Net Banking payment checkbox.");
                }
                maskedPaymentLabel = "Net Banking (" + bankName + ")";
            } else {
                throw new IllegalArgumentException("Invalid payment method selected.");
            }
        } catch (IllegalArgumentException e) {
            request.setAttribute("error", e.getMessage());
            RequestDispatcher rd = request.getRequestDispatcher("/payment.jsp");
            rd.forward(request, response);
            return;
        }

        if (maskedPaymentLabel.length() > 75) {
            maskedPaymentLabel = maskedPaymentLabel.substring(0, 75);
        }

        int fid = (Integer) pending.get("fid");
        int seats = (Integer) pending.get("seats");
        String passengerName = (String) pending.get("passengerName");

        BookingDBService bdb = new BookingDBService();
        String err = bdb.bookTicket(fid, username, passengerName, seats, maskedPaymentLabel);
        if (err != null) {
            request.setAttribute("error", err);
            RequestDispatcher rd = request.getRequestDispatcher("/payment.jsp");
            rd.forward(request, response);
            return;
        }

        // Grab the newly created booking & transaction reference for ticket.jsp
        ArrayList<Booking> userBookings = bdb.getBookingsByUser(username);
        ArrayList<Transaction> userTx = bdb.getTransactionsByUser(username);

        Map<String, Object> ticket = new HashMap<>(pending);
        ticket.put("paymentLabel", maskedPaymentLabel);
        if (!userBookings.isEmpty()) {
            Booking latest = userBookings.get(0);
            ticket.put("bid", latest.getBid());
            ticket.put("bookedAt", latest.getBookedAt());
            ticket.put("status", latest.getStatus());
        }
        if (!userTx.isEmpty()) {
            ticket.put("txRef", userTx.get(0).getTxRef());
        }

        session.removeAttribute("pendingBooking");
        session.setAttribute("lastTicket", ticket);
        response.sendRedirect(request.getContextPath() + "/ticket.jsp");
    }

    private String trimSafe(String s) {
        return s == null ? "" : s.trim();
    }
}
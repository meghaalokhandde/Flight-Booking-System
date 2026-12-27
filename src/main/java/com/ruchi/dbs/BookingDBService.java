package com.ruchi.dbs;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.sql.Timestamp;
import java.util.ArrayList;
import java.util.UUID;

import com.ruchi.pojo.Booking;
import com.ruchi.pojo.Transaction;

public class BookingDBService {

	private String generateTxRef(String prefix) {
		return prefix + "-" + UUID.randomUUID().toString().substring(0, 8).toUpperCase();
	}

	/**
	 * Atomically books seats on a flight, creates a booking record,
	 * and logs a PAYMENT transaction in a single DB transaction.
	 * Returns null on success, or an error message on failure.
	 */
	public String bookTicket(int fid, String username, String passengerName, int seatsToBook, String paymentMethod) {
		if (seatsToBook <= 0) {
			return "Number of seats must be at least 1.";
		}
		String selectFlightSql = "SELECT fname, depart, dest, ddate, dtime, seats, price FROM flights WHERE fid = ? FOR UPDATE";
		String updateSeatsSql = "UPDATE flights SET seats = seats - ? WHERE fid = ? AND seats >= ?";
		String insertBookingSql = "INSERT INTO bookings (fid, flight_label, username, passenger_name, seats_booked, total_price, status) VALUES (?, ?, ?, ?, ?, ?, 'CONFIRMED')";
		String insertTxSql = "INSERT INTO transactions (bid, username, tx_type, amount, payment_method, status, tx_ref) VALUES (?, ?, 'PAYMENT', ?, ?, 'SUCCESS', ?)";

		Connection con = null;
		try {
			con = DBConnection.getConnection();
			con.setAutoCommit(false);

			String flightLabel;
			double price;
			int availableSeats;

			try (PreparedStatement ps = con.prepareStatement(selectFlightSql)) {
				ps.setInt(1, fid);
				try (ResultSet rs = ps.executeQuery()) {
					if (!rs.next()) {
						con.rollback();
						return "Selected flight was not found.";
					}
					flightLabel = rs.getString("fname") + " (" + rs.getString("depart") + " -> " + rs.getString("dest")
							+ ", " + rs.getDate("ddate") + " " + rs.getTime("dtime").toString().substring(0, 5) + ")";
					availableSeats = rs.getInt("seats");
					price = rs.getDouble("price");
				}
			}

			if (availableSeats < seatsToBook) {
				con.rollback();
				return "Only " + availableSeats + " seat(s) left on this flight.";
			}

			try (PreparedStatement ps = con.prepareStatement(updateSeatsSql)) {
				ps.setInt(1, seatsToBook);
				ps.setInt(2, fid);
				ps.setInt(3, seatsToBook);
				if (ps.executeUpdate() == 0) {
					con.rollback();
					return "Not enough seats available. Please try again.";
				}
			}

			double totalPrice = price * seatsToBook;
			int bookingId;

			try (PreparedStatement ps = con.prepareStatement(insertBookingSql, Statement.RETURN_GENERATED_KEYS)) {
				ps.setInt(1, fid);
				ps.setString(2, flightLabel);
				ps.setString(3, username);
				ps.setString(4, passengerName.trim());
				ps.setInt(5, seatsToBook);
				ps.setDouble(6, totalPrice);
				ps.executeUpdate();
				try (ResultSet keys = ps.getGeneratedKeys()) {
					if (!keys.next()) {
						con.rollback();
						return "Could not create booking record.";
					}
					bookingId = keys.getInt(1);
				}
			}

			String method = (paymentMethod == null || paymentMethod.trim().isEmpty()) ? "UPI" : paymentMethod.trim();
			try (PreparedStatement ps = con.prepareStatement(insertTxSql)) {
				ps.setInt(1, bookingId);
				ps.setString(2, username);
				ps.setDouble(3, totalPrice);
				ps.setString(4, method);
				ps.setString(5, generateTxRef("PAY"));
				ps.executeUpdate();
			}

			con.commit();
			return null;
		} catch (SQLException e) {
			rollbackQuietly(con);
			System.err.println("Error booking ticket: " + e.getMessage());
			return "Database error while booking ticket.";
		} finally {
			closeQuietly(con);
		}
	}

	/**
	 * Atomically cancels a confirmed booking, restores seats if the flight still exists,
	 * and records a REFUND transaction.
	 * Returns null on success, or an error message on failure.
	 */
	public String cancelTicket(int bid, String username, boolean isAdmin) {
		String selectSql = isAdmin
				? "SELECT bid, fid, username, seats_booked, total_price, status FROM bookings WHERE bid = ? FOR UPDATE"
				: "SELECT bid, fid, username, seats_booked, total_price, status FROM bookings WHERE bid = ? AND username = ? FOR UPDATE";
		String updateBookingSql = "UPDATE bookings SET status = 'CANCELLED' WHERE bid = ?";
		String restoreSeatsSql = "UPDATE flights SET seats = seats + ? WHERE fid = ?";
		String insertRefundSql = "INSERT INTO transactions (bid, username, tx_type, amount, payment_method, status, tx_ref) VALUES (?, ?, 'REFUND', ?, 'Original Method', 'SUCCESS', ?)";

		Connection con = null;
		try {
			con = DBConnection.getConnection();
			con.setAutoCommit(false);

			Integer fid;
			String bookingUser;
			int seatsBooked;
			double totalPrice;
			String status;

			try (PreparedStatement ps = con.prepareStatement(selectSql)) {
				ps.setInt(1, bid);
				if (!isAdmin) {
					ps.setString(2, username);
				}
				try (ResultSet rs = ps.executeQuery()) {
					if (!rs.next()) {
						con.rollback();
						return "Booking not found.";
					}
					int rawFid = rs.getInt("fid");
					fid = rs.wasNull() ? null : rawFid;
					bookingUser = rs.getString("username");
					seatsBooked = rs.getInt("seats_booked");
					totalPrice = rs.getDouble("total_price");
					status = rs.getString("status");
				}
			}

			if ("CANCELLED".equalsIgnoreCase(status)) {
				con.rollback();
				return "This ticket is already cancelled.";
			}

			try (PreparedStatement ps = con.prepareStatement(updateBookingSql)) {
				ps.setInt(1, bid);
				ps.executeUpdate();
			}

			if (fid != null) {
				try (PreparedStatement ps = con.prepareStatement(restoreSeatsSql)) {
					ps.setInt(1, seatsBooked);
					ps.setInt(2, fid);
					ps.executeUpdate();
				}
			}

			try (PreparedStatement ps = con.prepareStatement(insertRefundSql)) {
				ps.setInt(1, bid);
				ps.setString(2, bookingUser);
				ps.setDouble(3, totalPrice);
				ps.setString(4, generateTxRef("REF"));
				ps.executeUpdate();
			}

			con.commit();
			return null;
		} catch (SQLException e) {
			rollbackQuietly(con);
			System.err.println("Error cancelling ticket: " + e.getMessage());
			return "Database error while cancelling ticket.";
		} finally {
			closeQuietly(con);
		}
	}

	public ArrayList<Booking> getBookingsByUser(String username) {
		ArrayList<Booking> list = new ArrayList<>();
		String sql = "SELECT * FROM bookings WHERE username = ? ORDER BY booked_at DESC, bid DESC";
		try (Connection con = DBConnection.getConnection();
		     PreparedStatement ps = con.prepareStatement(sql)) {
			ps.setString(1, username);
			try (ResultSet rs = ps.executeQuery()) {
				while (rs.next()) {
					list.add(mapBooking(rs));
				}
			}
		} catch (SQLException e) {
			System.err.println("Error fetching user bookings: " + e.getMessage());
		}
		return list;
	}

	public ArrayList<Booking> getAllBookings() {
		ArrayList<Booking> list = new ArrayList<>();
		String sql = "SELECT * FROM bookings ORDER BY booked_at DESC, bid DESC";
		try (Connection con = DBConnection.getConnection();
		     PreparedStatement ps = con.prepareStatement(sql);
		     ResultSet rs = ps.executeQuery()) {
			while (rs.next()) {
				list.add(mapBooking(rs));
			}
		} catch (SQLException e) {
			System.err.println("Error fetching all bookings: " + e.getMessage());
		}
		return list;
	}

	public ArrayList<Transaction> getTransactionsByUser(String username) {
		ArrayList<Transaction> list = new ArrayList<>();
		String sql = "SELECT t.*, b.flight_label FROM transactions t "
				+ "JOIN bookings b ON t.bid = b.bid "
				+ "WHERE t.username = ? ORDER BY t.tx_time DESC, t.tid DESC";
		try (Connection con = DBConnection.getConnection();
		     PreparedStatement ps = con.prepareStatement(sql)) {
			ps.setString(1, username);
			try (ResultSet rs = ps.executeQuery()) {
				while (rs.next()) {
					list.add(mapTransaction(rs));
				}
			}
		} catch (SQLException e) {
			System.err.println("Error fetching user transactions: " + e.getMessage());
		}
		return list;
	}

	public ArrayList<Transaction> getAllTransactions() {
		ArrayList<Transaction> list = new ArrayList<>();
		String sql = "SELECT t.*, b.flight_label FROM transactions t "
				+ "JOIN bookings b ON t.bid = b.bid "
				+ "ORDER BY t.tx_time DESC, t.tid DESC";
		try (Connection con = DBConnection.getConnection();
		     PreparedStatement ps = con.prepareStatement(sql);
		     ResultSet rs = ps.executeQuery()) {
			while (rs.next()) {
				list.add(mapTransaction(rs));
			}
		} catch (SQLException e) {
			System.err.println("Error fetching all transactions: " + e.getMessage());
		}
		return list;
	}

	private Booking mapBooking(ResultSet rs) throws SQLException {
		Booking b = new Booking();
		b.setBid(rs.getInt("bid"));
		int rawFid = rs.getInt("fid");
		b.setFid(rs.wasNull() ? null : rawFid);
		b.setFlightLabel(rs.getString("flight_label"));
		b.setUsername(rs.getString("username"));
		b.setPassengerName(rs.getString("passenger_name"));
		b.setSeatsBooked(rs.getInt("seats_booked"));
		b.setTotalPrice(rs.getDouble("total_price"));
		b.setStatus(rs.getString("status"));
		Timestamp ts = rs.getTimestamp("booked_at");
		b.setBookedAt(ts != null ? ts.toString().substring(0, 16) : "");
		return b;
	}

	private Transaction mapTransaction(ResultSet rs) throws SQLException {
		Transaction t = new Transaction();
		t.setTid(rs.getInt("tid"));
		t.setBid(rs.getInt("bid"));
		t.setUsername(rs.getString("username"));
		t.setTxType(rs.getString("tx_type"));
		t.setAmount(rs.getDouble("amount"));
		t.setPaymentMethod(rs.getString("payment_method"));
		t.setStatus(rs.getString("status"));
		t.setTxRef(rs.getString("tx_ref"));
		Timestamp ts = rs.getTimestamp("tx_time");
		t.setTxTime(ts != null ? ts.toString().substring(0, 16) : "");
		t.setFlightLabel(rs.getString("flight_label"));
		return t;
	}

	private void rollbackQuietly(Connection con) {
		if (con != null) {
			try {
				con.rollback();
			} catch (SQLException ignored) {
			}
		}
	}

	private void closeQuietly(Connection con) {
		if (con != null) {
			try {
				con.setAutoCommit(true);
				con.close();
			} catch (SQLException ignored) {
			}
		}
	}
}

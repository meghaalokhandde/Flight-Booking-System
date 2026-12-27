package com.ruchi.dbs;

import java.sql.Connection;
import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Time;
import java.util.ArrayList;
import java.util.List;

import com.ruchi.pojo.Flight;

public class FlightDBService {

	private Flight mapRow(ResultSet rs) throws SQLException {
		Flight f = new Flight();
		f.setFid(rs.getInt("fid"));
		f.setFname(rs.getString("fname"));
		f.setDepart(rs.getString("depart"));
		f.setDest(rs.getString("dest"));
		Date d = rs.getDate("ddate");
		f.setDdate(d != null ? d.toString() : "");
		Time t = rs.getTime("dtime");
		String timeStr = t != null ? t.toString() : "";
		if (timeStr.length() >= 5) {
			timeStr = timeStr.substring(0, 5);
		}
		f.setDtime(timeStr);
		f.setSeats(rs.getInt("seats"));
		f.setPrice(rs.getDouble("price"));
		return f;
	}

	private Time parseSqlTime(String dtime) {
		String normalized = dtime.trim();
		if (normalized.length() == 5) {
			normalized = normalized + ":00";
		}
		return Time.valueOf(normalized);
	}

	public boolean addFlight(Flight f) {
		String sql = "INSERT INTO flights (fname, depart, dest, ddate, dtime, seats, price) VALUES (?, ?, ?, ?, ?, ?, ?)";
		try (Connection con = DBConnection.getConnection();
		     PreparedStatement ps = con.prepareStatement(sql)) {
			ps.setString(1, f.getFname());
			ps.setString(2, f.getDepart());
			ps.setString(3, f.getDest());
			ps.setDate(4, Date.valueOf(f.getDdate()));
			ps.setTime(5, parseSqlTime(f.getDtime()));
			ps.setInt(6, f.getSeats());
			ps.setDouble(7, f.getPrice());
			return ps.executeUpdate() > 0;
		} catch (Exception e) {
			System.err.println("Error adding flight: " + e.getMessage());
		}
		return false;
	}

	public boolean updateFlight(Flight f) {
		String sql = "UPDATE flights SET fname = ?, depart = ?, dest = ?, ddate = ?, dtime = ?, seats = ?, price = ? WHERE fid = ?";
		try (Connection con = DBConnection.getConnection();
		     PreparedStatement ps = con.prepareStatement(sql)) {
			ps.setString(1, f.getFname());
			ps.setString(2, f.getDepart());
			ps.setString(3, f.getDest());
			ps.setDate(4, Date.valueOf(f.getDdate()));
			ps.setTime(5, parseSqlTime(f.getDtime()));
			ps.setInt(6, f.getSeats());
			ps.setDouble(7, f.getPrice());
			ps.setInt(8, f.getFid());
			return ps.executeUpdate() > 0;
		} catch (Exception e) {
			System.err.println("Error updating flight: " + e.getMessage());
		}
		return false;
	}

	public boolean deleteFlight(int fid) {
		String sql = "DELETE FROM flights WHERE fid = ?";
		try (Connection con = DBConnection.getConnection();
		     PreparedStatement ps = con.prepareStatement(sql)) {
			ps.setInt(1, fid);
			return ps.executeUpdate() > 0;
		} catch (SQLException e) {
			System.err.println("Error deleting flight: " + e.getMessage());
		}
		return false;
	}

	public ArrayList<Flight> getAllFlights() {
		ArrayList<Flight> list = new ArrayList<>();
		String sql = "SELECT * FROM flights ORDER BY ddate, dtime, fid";
		try (Connection con = DBConnection.getConnection();
		     PreparedStatement ps = con.prepareStatement(sql);
		     ResultSet rs = ps.executeQuery()) {
			while (rs.next()) {
				list.add(mapRow(rs));
			}
		} catch (SQLException e) {
			System.err.println("Error fetching flights: " + e.getMessage());
		}
		return list;
	}

	public Flight getFlight(int fid) {
		String sql = "SELECT * FROM flights WHERE fid = ?";
		try (Connection con = DBConnection.getConnection();
		     PreparedStatement ps = con.prepareStatement(sql)) {
			ps.setInt(1, fid);
			try (ResultSet rs = ps.executeQuery()) {
				if (rs.next()) {
					return mapRow(rs);
				}
			}
		} catch (SQLException e) {
			System.err.println("Error fetching flight: " + e.getMessage());
		}
		return null;
	}

	public ArrayList<String> getDistinctDepartures() {
		return getDistinctColumn("depart");
	}

	public ArrayList<String> getDistinctDestinations() {
		return getDistinctColumn("dest");
	}

	private ArrayList<String> getDistinctColumn(String col) {
		ArrayList<String> list = new ArrayList<>();
		String sql = "SELECT DISTINCT " + col + " FROM flights ORDER BY " + col;
		try (Connection con = DBConnection.getConnection();
		     PreparedStatement ps = con.prepareStatement(sql);
		     ResultSet rs = ps.executeQuery()) {
			while (rs.next()) {
				list.add(rs.getString(1));
			}
		} catch (SQLException e) {
			System.err.println("Error fetching distinct cities: " + e.getMessage());
		}
		return list;
	}

	public ArrayList<Flight> searchFlights(String depart, String dest, String ddate) {
		return searchFlights(depart, dest, ddate, "date_asc");
	}

	public ArrayList<Flight> searchFlights(String depart, String dest, String ddate, String sortBy) {
		ArrayList<Flight> list = new ArrayList<>();
		StringBuilder sql = new StringBuilder("SELECT * FROM flights WHERE 1=1");
		List<Object> params = new ArrayList<>();

		if (depart != null && !depart.trim().isEmpty()) {
			sql.append(" AND LOWER(depart) LIKE ?");
			params.add("%" + depart.trim().toLowerCase() + "%");
		}
		if (dest != null && !dest.trim().isEmpty()) {
			sql.append(" AND LOWER(dest) LIKE ?");
			params.add("%" + dest.trim().toLowerCase() + "%");
		}
		if (ddate != null && !ddate.trim().isEmpty()) {
			try {
				params.add(Date.valueOf(ddate.trim()));
				sql.append(" AND ddate = ?");
			} catch (IllegalArgumentException ignored) {
			}
		}

		String orderClause;
		if ("price_asc".equals(sortBy)) {
			orderClause = " ORDER BY price ASC, ddate, dtime";
		} else if ("price_desc".equals(sortBy)) {
			orderClause = " ORDER BY price DESC, ddate, dtime";
		} else if ("time_asc".equals(sortBy)) {
			orderClause = " ORDER BY dtime ASC, ddate";
		} else {
			orderClause = " ORDER BY ddate, dtime, fid";
		}
		sql.append(orderClause);

		try (Connection con = DBConnection.getConnection();
		     PreparedStatement ps = con.prepareStatement(sql.toString())) {
			for (int i = 0; i < params.size(); i++) {
				Object p = params.get(i);
				if (p instanceof Date) {
					ps.setDate(i + 1, (Date) p);
				} else {
					ps.setString(i + 1, p.toString());
				}
			}
			try (ResultSet rs = ps.executeQuery()) {
				while (rs.next()) {
					list.add(mapRow(rs));
				}
			}
		} catch (SQLException e) {
			System.err.println("Error searching flights: " + e.getMessage());
		}
		return list;
	}
}
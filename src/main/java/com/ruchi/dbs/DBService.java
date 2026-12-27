package com.ruchi.dbs;

import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import com.ruchi.pojo.UserInfo;

public class DBService {

	public static String hashPassword(String plainPassword) {
		if (plainPassword == null) {
			return "";
		}
		try {
			MessageDigest md = MessageDigest.getInstance("SHA-256");
			byte[] hash = md.digest(plainPassword.getBytes(StandardCharsets.UTF_8));
			StringBuilder hex = new StringBuilder(hash.length * 2);
			for (byte b : hash) {
				hex.append(String.format("%02x", b));
			}
			return hex.toString();
		} catch (NoSuchAlgorithmException e) {
			throw new RuntimeException("SHA-256 algorithm not available", e);
		}
	}

	public UserInfo checkUserCredential(UserInfo u) {
		if (u == null || u.getUsername() == null || u.getPassword() == null) {
			return null;
		}
		String sql = "SELECT username, password, role FROM userinfo WHERE username = ? AND password = ?";
		try (Connection con = DBConnection.getConnection();
		     PreparedStatement ps = con.prepareStatement(sql)) {
			ps.setString(1, u.getUsername().trim());
			ps.setString(2, hashPassword(u.getPassword()));
			try (ResultSet rs = ps.executeQuery()) {
				if (rs.next()) {
					return new UserInfo(
							rs.getString("username"),
							rs.getString("password"),
							rs.getString("role"));
				}
			}
		} catch (SQLException e) {
			System.err.println("Database error during login: " + e.getMessage());
		}
		return null;
	}

	public boolean usernameExists(String username) {
		String sql = "SELECT 1 FROM userinfo WHERE username = ?";
		try (Connection con = DBConnection.getConnection();
		     PreparedStatement ps = con.prepareStatement(sql)) {
			ps.setString(1, username.trim());
			try (ResultSet rs = ps.executeQuery()) {
				return rs.next();
			}
		} catch (SQLException e) {
			System.err.println("Database error checking username: " + e.getMessage());
		}
		return false;
	}

	public boolean registerUser(String username, String plainPassword, String role) {
		String safeRole = "admin".equalsIgnoreCase(role) ? "admin" : "customer";
		String sql = "INSERT INTO userinfo (username, password, role) VALUES (?, ?, ?)";
		try (Connection con = DBConnection.getConnection();
		     PreparedStatement ps = con.prepareStatement(sql)) {
			ps.setString(1, username.trim());
			ps.setString(2, hashPassword(plainPassword));
			ps.setString(3, safeRole);
			return ps.executeUpdate() > 0;
		} catch (SQLException e) {
			System.err.println("Database error registering user: " + e.getMessage());
		}
		return false;
	}

	public boolean registerCustomer(String username, String plainPassword) {
		return registerUser(username, plainPassword, "customer");
	}
}
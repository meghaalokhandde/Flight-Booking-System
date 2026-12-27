package com.ruchi.pojo;

public class Booking {
	private int bid;
	private Integer fid;
	private String flightLabel;
	private String username;
	private String passengerName;
	private int seatsBooked;
	private double totalPrice;
	private String status;
	private String bookedAt;

	public Booking() {
		super();
	}

	public int getBid() {
		return bid;
	}

	public void setBid(int bid) {
		this.bid = bid;
	}

	public Integer getFid() {
		return fid;
	}

	public void setFid(Integer fid) {
		this.fid = fid;
	}

	public String getFlightLabel() {
		return flightLabel;
	}

	public void setFlightLabel(String flightLabel) {
		this.flightLabel = flightLabel;
	}

	public String getUsername() {
		return username;
	}

	public void setUsername(String username) {
		this.username = username;
	}

	public String getPassengerName() {
		return passengerName;
	}

	public void setPassengerName(String passengerName) {
		this.passengerName = passengerName;
	}

	public int getSeatsBooked() {
		return seatsBooked;
	}

	public void setSeatsBooked(int seatsBooked) {
		this.seatsBooked = seatsBooked;
	}

	public double getTotalPrice() {
		return totalPrice;
	}

	public void setTotalPrice(double totalPrice) {
		this.totalPrice = totalPrice;
	}

	public String getStatus() {
		return status;
	}

	public void setStatus(String status) {
		this.status = status;
	}

	public String getBookedAt() {
		return bookedAt;
	}

	public void setBookedAt(String bookedAt) {
		this.bookedAt = bookedAt;
	}
}

package com.ruchi.pojo;

public class Flight {
	private int fid;
	private String fname;
	private String depart;
	private String dest;
	private String ddate;
	private String dtime;
	private int seats;
	private double price;

	public Flight() {
		super();
	}

	public Flight(int fid, String fname, String depart, String dest, String ddate, String dtime, int seats, double price) {
		super();
		this.fid = fid;
		this.fname = fname;
		this.depart = depart;
		this.dest = dest;
		this.ddate = ddate;
		this.dtime = dtime;
		this.seats = seats;
		this.price = price;
	}

	public int getFid() {
		return fid;
	}

	public void setFid(int fid) {
		this.fid = fid;
	}

	public String getFname() {
		return fname;
	}

	public void setFname(String fname) {
		this.fname = fname;
	}

	public String getDepart() {
		return depart;
	}

	public void setDepart(String depart) {
		this.depart = depart;
	}

	public String getDest() {
		return dest;
	}

	public void setDest(String dest) {
		this.dest = dest;
	}

	public String getDdate() {
		return ddate;
	}

	public void setDdate(String ddate) {
		this.ddate = ddate;
	}

	public String getDtime() {
		return dtime;
	}

	public void setDtime(String dtime) {
		this.dtime = dtime;
	}

	public int getSeats() {
		return seats;
	}

	public void setSeats(int seats) {
		this.seats = seats;
	}

	public double getPrice() {
		return price;
	}

	public void setPrice(double price) {
		this.price = price;
	}
}

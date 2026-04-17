package com.GreenCart.Model;

import java.sql.Date;

public class RegisterModel {

	private String fullname;
	private String email;
	private String mobile;
	private String username;
	private String password;
	private java.sql.Date dob;
	private String govtid;
	private String usertype;
																
	public RegisterModel() {

	}

	public RegisterModel(String fullname, String email, String mobile, String username, String password, Date dob,
			String govtid, String usertype) {
		this.fullname = fullname;
		this.email = email;
		this.mobile = mobile;
		this.username = username;
		this.password = password;
		this.dob = dob;
		this.govtid = govtid;
		this.usertype = usertype;
	}

	public String getFullname() {
		return fullname;
	}

	public void setFullname(String fullname) {
		this.fullname = fullname;
	}

	public String getEmail() {
		return email;
	}

	public void setEmail(String email) {
		this.email = email;
	}

	public String getMobile() {
		return mobile;
	}

	public void setMobile(String mobile) {
		this.mobile = mobile;
	}

	public String getUsername() {
		return username;
	}

	public void setUsername(String username) {
		this.username = username;
	}

	public String getPassword() {
		return password;
	}

	public void setPassword(String password) {
		this.password = password;
	}

	public java.sql.Date getDob() {
	    return dob;
	}

	public void setDob(java.sql.Date dob) {
	    this.dob = dob;
	}

	public String getGovtid() {
		return govtid;
	}

	public void setGovtid(String govtid) {
		this.govtid = govtid;
	}

	public String getUsertype() {
		return usertype;
	}

	public void setUsertype(String usertype) {
		this.usertype = usertype;
	}
}

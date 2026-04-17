package com.GreenCart.DAO;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.GreenCart.Model.LoginModel;
import com.GreenCart.Model.RegisterModel;
import com.GreenCart.Utilities.DBConnection;

public class DAO {

	public String insertDetails(RegisterModel rm) {
		String status = "fail";
		Connection con = DBConnection.getConnection();

		try {
			String sql = "";
			PreparedStatement ps = null;

			if ("Farmer".equalsIgnoreCase(rm.getUsertype())) {
				sql = "INSERT INTO unapproved_farmer (name, mobile_no, email, username, password, dob, gov_id) VALUES(?,?,?,?,?,?,?)";
				ps = con.prepareStatement(sql);
				ps.setString(1, rm.getFullname());
				ps.setString(2, rm.getMobile());
				ps.setString(3, rm.getEmail());
				ps.setString(4, rm.getUsername());
				ps.setString(5, rm.getPassword());
				ps.setDate(6, rm.getDob());
				ps.setString(7, rm.getGovtid());
			} else if ("Customer".equalsIgnoreCase(rm.getUsertype())) {
				sql = "INSERT INTO customer (cname, mobile_no, email_id, username, password, dob, reg_date, address) VALUES(?,?,?,?,?,?,CURDATE(),?)";
				ps = con.prepareStatement(sql);
				ps.setString(1, rm.getFullname());
				ps.setString(2, rm.getMobile());
				ps.setString(3, rm.getEmail());
				ps.setString(4, rm.getUsername());
				ps.setString(5, rm.getPassword());
				ps.setDate(6, rm.getDob());
				ps.setString(7, "Address to be updated");
			}

			if (ps != null) {
				int n = ps.executeUpdate();
				if (n > 0) {
					status = "success";
				}
				ps.close();
			}
		} catch (Exception e) {
			e.printStackTrace();
		} finally {
			try {
				if (con != null)
					con.close();
			} catch (Exception e) {
				e.printStackTrace();
			}
		}

		return status;
	}

	public LoginModel authenticateUser(LoginModel lm) {
		LoginModel result = null;
		try {
			Connection con = DBConnection.getConnection();
			String sql = "";

			switch (lm.getUserType()) {
			case "admin":
				sql = "SELECT * FROM admin WHERE username = ? AND password = ?";
				break;
			case "farmer":
				sql = "SELECT * FROM farmer WHERE username = ? AND password = ?";
				break;
			case "customer":
				sql = "SELECT * FROM customer WHERE username = ? AND password = ?";
				break;
			}

			PreparedStatement ps = con.prepareStatement(sql);
			ps.setString(1, lm.getUsername());
			ps.setString(2, lm.getPassword());
			ResultSet rs = ps.executeQuery();

			if (rs.next()) {
				result = new LoginModel();
				result.setUsername(rs.getString("username"));
				result.setPassword(rs.getString("password"));
				result.setUserType(lm.getUserType());
			}

		} catch (Exception e) {
			e.printStackTrace();
		}
		return result;
	}

	public String checkFarmerStatus(RegisterModel rm) {
		String status = "not_found";
		String farmerName = "";

		Connection con = DBConnection.getConnection();

		try {
			PreparedStatement ps = con
					.prepareStatement("SELECT name, is_approved FROM unapproved_farmer WHERE username = ?");
			ps.setString(1, rm.getUsername());
			ResultSet rs = ps.executeQuery();

			if (rs.next()) {
				farmerName = rs.getString("name");
				String isApproved = rs.getString("is_approved");
				if ("approved".equalsIgnoreCase(isApproved)) {
					status = "approved";
				} else if ("rejected".equalsIgnoreCase(isApproved)) {
					status = "rejected";
				} else {
					status = "pending";
				}
			}

			rs.close();
			ps.close();
		} catch (Exception e) {
			e.printStackTrace();
			status = "error";
		}

		rm.setFullname(farmerName);
		return status;
	}

}

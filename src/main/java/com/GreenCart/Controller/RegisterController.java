package com.GreenCart.Controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.text.ParseException;
import java.text.SimpleDateFormat;

import com.GreenCart.Model.RegisterModel;
import com.GreenCart.DAO.DAO;

@WebServlet("/register")
public class RegisterController extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		String fullname = request.getParameter("fullname");
		String email = request.getParameter("email");
		String mobile = request.getParameter("mobile");
		String dobStr = request.getParameter("dob");
		String govtid = request.getParameter("govtid");
		String username = request.getParameter("username");
		String password = request.getParameter("password");
		String confirmPassword = request.getParameter("confirmPassword");
		String usertype = request.getParameter("role");

		if (!password.equals(confirmPassword)) {
			request.setAttribute("error", "Passwords do not match.");
			request.getRequestDispatcher("register.jsp").forward(request, response);
			return;
		}

		SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
		java.util.Date utilDate = null;
		try {
			utilDate = sdf.parse(dobStr);
		} catch (ParseException e) {
			request.setAttribute("error", "Invalid date format");
			request.getRequestDispatcher("register.jsp").forward(request, response);
			return;
		}
		java.sql.Date sqlDate = new java.sql.Date(utilDate.getTime());

		RegisterModel rm = new RegisterModel();
		rm.setFullname(fullname);
		rm.setEmail(email);
		rm.setMobile(mobile);
		rm.setDob(sqlDate);
		rm.setGovtid(govtid);
		rm.setUsername(username);
		rm.setPassword(password);
		rm.setUsertype(usertype);

		if (usertype == null || usertype.trim().isEmpty()) {
			request.setAttribute("error", "Please select a role");
			request.getRequestDispatcher("register.jsp").forward(request, response);
			return;
		}
		
		DAO dao = new DAO();
		String status = dao.insertDetails(rm);
		
		if (status.equals("success")) {
			if ("Farmer".equalsIgnoreCase(usertype)) {
				response.sendRedirect("waitpage.jsp");
			} else {
				response.sendRedirect("login.jsp");
			}
		} else {
			request.setAttribute("error", "Registration failed. Please try again.");
			request.getRequestDispatcher("register.jsp").forward(request, response);
		}

	}

}

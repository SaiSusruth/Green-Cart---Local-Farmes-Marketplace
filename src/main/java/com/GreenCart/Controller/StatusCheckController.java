package com.GreenCart.Controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

import com.GreenCart.DAO.DAO;
import com.GreenCart.Model.RegisterModel;

@WebServlet("/checkstatus")
public class StatusCheckController extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		
		String username = request.getParameter("username");
		
		if (username == null || username.trim().isEmpty()) {
			request.setAttribute("error", "Please enter a username");
			request.getRequestDispatcher("checkstatus.jsp").forward(request, response);
			return;
		}
		
		// Create model and DAO
		RegisterModel rm = new RegisterModel();
		rm.setUsername(username.trim());
		
		DAO dao = new DAO();
		String status = dao.checkFarmerStatus(rm);
		
		// Set the result in request attributes
		request.setAttribute("username", username);
		request.setAttribute("status", status);
		request.setAttribute("farmerName", rm.getFullname());
		
		// Forward back to the JSP
		request.getRequestDispatcher("checkstatus.jsp").forward(request, response);
	}
} 
package com.GreenCart.Controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.util.List;

import com.GreenCart.DAO.FarmerDAO;
import com.GreenCart.Model.Order;

@WebServlet("/farmerorderitems")
public class FarmerOrderItemsController extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		
		HttpSession session = request.getSession();
		String username = (String) session.getAttribute("username");
		String userType = (String) session.getAttribute("userType");
		
		// Check if user is logged in and is a farmer
		if (username == null || !"farmer".equals(userType)) {
			response.sendRedirect("login.jsp");
			return;
		}
		
		try {
			FarmerDAO dao = new FarmerDAO();
			List<Order> deliveredOrders = dao.getDeliveredOrdersByFarmer(username);
			
			request.setAttribute("deliveredOrders", deliveredOrders);
			request.setAttribute("farmerUsername", username);
			
			// Forward to the farmer dashboard with order data
			request.getRequestDispatcher("farmerdashboard.jsp").forward(request, response);
			
		} catch (Exception e) {
			e.printStackTrace();
			request.setAttribute("error", "An error occurred while fetching order data.");
			request.getRequestDispatcher("farmerdashboard.jsp").forward(request, response);
		}
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		doGet(request, response);
	}
}

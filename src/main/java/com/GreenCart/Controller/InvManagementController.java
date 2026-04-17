package com.GreenCart.Controller;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.util.List;

import com.GreenCart.DAO.FarmerDAO;
import com.GreenCart.Model.InvManagementModel;

@WebServlet("/InvManagementController")
public class InvManagementController extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        handleRequest(request, response);
    }
	
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        handleRequest(request, response);
    }
	
	private void handleRequest(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        String username = (String) session.getAttribute("username");
        String userType = (String) session.getAttribute("userType");
        
        // Check if user is logged in and is a farmer or admin
        if (username == null || (!userType.equals("admin") && !userType.equals("farmer"))) {
            response.sendRedirect("login.jsp");
            return;
        }
        
        FarmerDAO dao = new FarmerDAO();
        List<InvManagementModel> inventoryList;
        
        if (userType.equals("farmer")) {
            // For farmers, only show their own products
            inventoryList = dao.getInventoryListByFarmer(username);
        } else {
            // For admins, show all products
            inventoryList = dao.getInventoryList();
        }

        request.setAttribute("inventoryList", inventoryList);
        
        // Check if there are any messages to display (from other controllers)
        String message = (String) request.getParameter("message");
        String messageType = (String) request.getParameter("messageType");
        
        if (message != null && !message.trim().isEmpty()) {
            request.setAttribute("message", message);
            request.setAttribute("messageType", messageType != null ? messageType : "info");
        }
        
        RequestDispatcher dispatcher = request.getRequestDispatcher("invmanagement.jsp");
        dispatcher.forward(request, response);
    }
}
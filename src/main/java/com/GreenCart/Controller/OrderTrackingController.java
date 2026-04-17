package com.GreenCart.Controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.io.PrintWriter;
import java.util.*;
import com.GreenCart.DAO.CustomerDAO;
import com.GreenCart.Model.Order;
import com.google.gson.Gson;

@WebServlet("/OrderTrackingController")
public class OrderTrackingController extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private Gson gson = new Gson();
    private CustomerDAO customerDAO = new CustomerDAO();
    
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");
        
        PrintWriter out = response.getWriter();
        HttpSession session = request.getSession(false);
        
        try {
            // Check if user is logged in
            if (session == null || session.getAttribute("username") == null) {
                response.setStatus(HttpServletResponse.SC_UNAUTHORIZED);
                out.println(gson.toJson(Map.of("error", "User not logged in")));
                return;
            }
            
            // Get username from query parameter (since this is called from JavaScript)
            String username = request.getParameter("username");
            if (username == null || username.trim().isEmpty()) {
                response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
                out.println(gson.toJson(Map.of("error", "Username parameter is required")));
                return;
            }
            
            // Get customer ID from username
            int customerId = customerDAO.getCustomerId(username);
            if (customerId == -1) {
                response.setStatus(HttpServletResponse.SC_NOT_FOUND);
                out.println(gson.toJson(Map.of("error", "Customer not found")));
                return;
            }
            
            // Get orders for this customer
            List<Order> orders = customerDAO.getCustomerOrders(customerId);
            
            // Debug logging
            System.out.println("Username: " + username);
            System.out.println("Customer ID: " + customerId);
            System.out.println("Orders found: " + (orders != null ? orders.size() : "null"));
            if (orders != null && !orders.isEmpty()) {
                System.out.println("First order: " + orders.get(0));
            }
            
            // Create response
            Map<String, Object> responseData = new HashMap<>();
            responseData.put("orders", orders);
            
            String jsonResponse = gson.toJson(responseData);
            System.out.println("JSON Response: " + jsonResponse);
            out.println(jsonResponse);
            
        } catch (Exception e) {
            e.printStackTrace();
            response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
            out.println(gson.toJson(Map.of("error", "Internal server error")));
        }
    }
    
}


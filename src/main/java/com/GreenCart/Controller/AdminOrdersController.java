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
import java.util.Collections;
import com.GreenCart.DAO.AdminDAO;
import com.GreenCart.Model.Order;
import com.google.gson.Gson;

@WebServlet("/AdminOrdersController")
public class AdminOrdersController extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private Gson gson = new Gson();
    private AdminDAO adminDAO = new AdminDAO();
    
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");
        
        PrintWriter out = response.getWriter();
        HttpSession session = request.getSession(false);
        
        try {
            // Check if user is logged in as admin
            if (session == null || session.getAttribute("username") == null || !"admin".equals(session.getAttribute("userType"))) {
                response.setStatus(HttpServletResponse.SC_UNAUTHORIZED);
                out.println(gson.toJson(Map.of("error", "Admin access required")));
                return;
            }
            
            // Optional status filtering
            String statusesParam = request.getParameter("statuses"); // comma-separated statuses
            List<Order> orders;
            if (statusesParam != null && !statusesParam.trim().isEmpty()) {
                String[] parts = statusesParam.split(",");
                List<String> statuses = new ArrayList<>();
                for (String p : parts) {
                    String s = p.trim();
                    if (!s.isEmpty()) statuses.add(s);
                }
                if (!statuses.isEmpty()) {
                    orders = adminDAO.getOrdersByStatuses(statuses);
                } else {
                    orders = adminDAO.getAllOrders();
                }
            } else {
                orders = adminDAO.getAllOrders();
            }
            
            // Debug logging
            System.out.println("Admin requested all orders. Found: " + (orders != null ? orders.size() : "null"));
            
            // Create response
            Map<String, Object> responseData = new HashMap<>();
            responseData.put("orders", orders);
            
            String jsonResponse = gson.toJson(responseData);
            System.out.println("Admin orders JSON Response: " + jsonResponse);
            out.println(jsonResponse);
            
        } catch (Exception e) {
            e.printStackTrace();
            response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
            out.println(gson.toJson(Map.of("error", "Internal server error")));
        }
    }
    
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");
        
        PrintWriter out = response.getWriter();
        HttpSession session = request.getSession(false);
        
        try {
            // Check if user is logged in as admin
            if (session == null || session.getAttribute("username") == null || !"admin".equals(session.getAttribute("userType"))) {
                response.setStatus(HttpServletResponse.SC_UNAUTHORIZED);
                out.println(gson.toJson(Map.of("error", "Admin access required")));
                return;
            }
            
            // Get parameters
            String orderIdStr = request.getParameter("orderId");
            String newStatus = request.getParameter("status");
            
            // Debug logging
            System.out.println("Received parameters - orderId: '" + orderIdStr + "', status: '" + newStatus + "'");
            System.out.println("All parameters: " + Collections.list(request.getParameterNames()));
            
            if (orderIdStr == null || newStatus == null) {
                response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
                out.println(gson.toJson(Map.of("error", "Order ID and status are required")));
                return;
            }
            
            int orderId = Integer.parseInt(orderIdStr);
            
            // Update delivery status
            boolean success = adminDAO.updateDeliveryStatus(orderId, newStatus);
            
            if (success) {
                Map<String, Object> responseData = new HashMap<>();
                responseData.put("success", true);
                responseData.put("message", "Order status updated successfully");
                out.println(gson.toJson(responseData));
            } else {
                response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
                out.println(gson.toJson(Map.of("error", "Failed to update order status")));
            }
            
        } catch (NumberFormatException e) {
            response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
            out.println(gson.toJson(Map.of("error", "Invalid order ID format")));
        } catch (Exception e) {
            e.printStackTrace();
            response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
            out.println(gson.toJson(Map.of("error", "Internal server error")));
        }
    }
}

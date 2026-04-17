package com.GreenCart.Controller;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

import java.util.ArrayList;
import java.util.List;

import com.GreenCart.Model.CartItem;
import com.GreenCart.Model.AddressModel;
import com.GreenCart.DAO.CustomerDAO;

@WebServlet("/checkout")
public class CheckoutController extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private CustomerDAO customerDAO = new CustomerDAO();

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        String username = (String) session.getAttribute("username");
        String userType = (String) session.getAttribute("userType");
        
        if (username == null || !"customer".equals(userType)) {
            response.sendRedirect("login.jsp");
            return;
        }
        
        try {
            // Get customer ID
            int customerId = customerDAO.getCustomerId(username);
            if (customerId == -1) {
                request.setAttribute("error", "Customer not found. Please login again.");
                request.getRequestDispatcher("login.jsp").forward(request, response);
                return;
            }
            
            // Check if customer has a valid address
            if (!customerDAO.hasValidAddress(customerId)) {
                request.setAttribute("error", "Please add a delivery address before proceeding with checkout.");
                response.sendRedirect("checkout.jsp");
                return;
            }
            
            // Get customer address for order details
            AddressModel customerAddress = customerDAO.getCustomerAddress(customerId);
            if (customerAddress == null) {
                request.setAttribute("error", "Delivery address not found. Please update your address.");
                response.sendRedirect("checkout.jsp");
                return;
            }
            
            // Get cart items from request parameters
            String[] productIds = request.getParameterValues("productId");
            String[] quantities = request.getParameterValues("quantity");
            String[] prices = request.getParameterValues("price");
            String[] farmerNames = request.getParameterValues("farmerName");
            String[] productNames = request.getParameterValues("productName");
            
            if (productIds == null || productIds.length == 0) {
                request.setAttribute("error", "No items in cart to checkout.");
                request.getRequestDispatcher("cart.jsp").forward(request, response);
                return;
            }
            
            // Get payment mode (default to COD if not specified)
            String paymentMode = request.getParameter("paymentMode");
            if (paymentMode == null || paymentMode.trim().isEmpty()) {
                paymentMode = "COD";
            }
            
            // Process the order
            List<CartItem> orderItems = new ArrayList<>();
            double totalAmount = 0.0;
            
            for (int i = 0; i < productIds.length; i++) {
                int productId = Integer.parseInt(productIds[i]);
                int quantity = Integer.parseInt(quantities[i]);
                double price = Double.parseDouble(prices[i]);
                String farmerName = farmerNames[i];
                String productName = productNames[i];
                
                // Create order item
                CartItem orderItem = new CartItem();
                orderItem.setProductId(productId);
                orderItem.setQuantity(quantity);
                orderItem.setPrice(price);
                orderItem.setFarmerName(farmerName);
                orderItem.setProductName(productName);
                orderItem.setTotalPrice(price * quantity);
                
                orderItems.add(orderItem);
                totalAmount += (price * quantity);
            }
            
            // Store order in database
            int orderId = customerDAO.storeOrder(customerId, totalAmount, paymentMode, orderItems);
            
            if (orderId > 0) {
                // Success - redirect to order confirmation
                request.setAttribute("orderId", orderId);
                request.setAttribute("orderItems", orderItems);
                request.setAttribute("totalAmount", totalAmount);
                request.setAttribute("paymentMode", paymentMode);
                request.setAttribute("orderDate", java.time.LocalDate.now().toString());
                
                RequestDispatcher dispatcher = request.getRequestDispatcher("orderConfirmation.jsp");
                dispatcher.forward(request, response);
            } else {
                request.setAttribute("error", "Failed to process order. Please try again.");
                request.getRequestDispatcher("cart.jsp").forward(request, response);
            }
            
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "An error occurred during checkout: " + e.getMessage());
            request.getRequestDispatcher("cart.jsp").forward(request, response);
        }
    }
    

    

    
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Redirect GET requests to cart
        response.sendRedirect("cart.jsp");
    }
}

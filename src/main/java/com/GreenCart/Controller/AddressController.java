package com.GreenCart.Controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

import com.GreenCart.Model.AddressModel;
import com.GreenCart.DAO.CustomerDAO;

@WebServlet("/address")
public class AddressController extends HttpServlet {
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
        
        String action = request.getParameter("action");
        
        try {
            int customerId = customerDAO.getCustomerId(username);
            if (customerId == -1) {
                request.setAttribute("error", "Customer not found. Please login again.");
                request.getRequestDispatcher("login.jsp").forward(request, response);
                return;
            }
            
            if ("update".equals(action) || "add".equals(action)) {
                // Validate required fields
                String streetAddress = request.getParameter("streetAddress");
                String city = request.getParameter("city");
                String state = request.getParameter("state");
                String postalCode = request.getParameter("postalCode");
                String country = request.getParameter("country");
                
                // Check for required fields
                if (streetAddress == null || streetAddress.trim().isEmpty() ||
                    city == null || city.trim().isEmpty() ||
                    state == null || state.trim().isEmpty() ||
                    postalCode == null || postalCode.trim().isEmpty() ||
                    country == null || country.trim().isEmpty()) {
                    
                    request.setAttribute("error", "All address fields are required.");
                    response.sendRedirect("checkout.jsp");
                    return;
                }
                
                // Validate postal code format (basic validation)
                if (!postalCode.matches("\\d{6}")) {
                    request.setAttribute("error", "Postal code must be 6 digits.");
                    response.sendRedirect("checkout.jsp");
                    return;
                }
                
                // Create address model
                AddressModel address = new AddressModel();
                address.setStreetAddress(streetAddress.trim());
                address.setCity(city.trim());
                address.setState(state.trim());
                address.setPostalCode(postalCode.trim());
                address.setCountry(country.trim());
                address.setCustomerId(customerId);
                
                boolean success = customerDAO.updateCustomerAddress(customerId, address);
                
                if (success) {
                    String message = "add".equals(action) ? "Address added successfully!" : "Address updated successfully!";
                    request.setAttribute("success", message);
                } else {
                    request.setAttribute("error", "Failed to save address. Please try again.");
                }
                
                // Redirect back to checkout
                response.sendRedirect("checkout.jsp");
                
            } else if ("delete".equals(action)) {
                // Handle address deletion if needed
                boolean success = customerDAO.deleteCustomerAddress(customerId);
                
                if (success) {
                    request.setAttribute("success", "Address removed successfully!");
                } else {
                    request.setAttribute("error", "Failed to remove address. Please try again.");
                }
                
                response.sendRedirect("checkout.jsp");
                
            } else {
                response.sendRedirect("checkout.jsp");
            }
            
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "An error occurred: " + e.getMessage());
            response.sendRedirect("checkout.jsp");
        }
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Redirect GET requests to checkout
        response.sendRedirect("checkout.jsp");
    }
}

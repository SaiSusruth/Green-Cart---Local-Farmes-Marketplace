package com.GreenCart.Controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

import com.GreenCart.DAO.FarmerDAO;

@WebServlet("/DeleteProductController")
public class DeleteProductController extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Check if user is logged in and is farmer
        HttpSession session = request.getSession();
        String userType = (String) session.getAttribute("userType");
        String username = (String) session.getAttribute("username");
        
        if (userType == null || !userType.equals("farmer")) {
            response.sendRedirect("login.jsp");
            return;
        }

        String pidStr = request.getParameter("pid");
        
        if (pidStr != null && !pidStr.trim().isEmpty()) {
            try {
                int pid = Integer.parseInt(pidStr);
                
                FarmerDAO farmerDAO = new FarmerDAO();
                int farmerId = farmerDAO.getFarmerIdByUsername(username);
                
                if (farmerId == -1) {
                    request.setAttribute("message", "Farmer not found or not approved.");
                    request.setAttribute("messageType", "error");
                } else {
                    // Check if the product belongs to this farmer
                    boolean isOwner = farmerDAO.isProductOwner(pid, farmerId);
                    
                    if (!isOwner) {
                        request.setAttribute("message", "You can only delete your own products.");
                        request.setAttribute("messageType", "error");
                    } else {
                        boolean success = farmerDAO.deleteProduct(pid);
                        
                        if (success) {
                            request.setAttribute("message", "Product deleted successfully!");
                            request.setAttribute("messageType", "success");
                        } else {
                            request.setAttribute("message", "Failed to delete product. Please try again.");
                            request.setAttribute("messageType", "error");
                        }
                    }
                }
                
            } catch (NumberFormatException e) {
                request.setAttribute("message", "Invalid product ID.");
                request.setAttribute("messageType", "error");
            } catch (Exception e) {
                request.setAttribute("message", "An error occurred. Please try again.");
                request.setAttribute("messageType", "error");
                e.printStackTrace();
            }
        } else {
            request.setAttribute("message", "Product ID is required.");
            request.setAttribute("messageType", "error");
        }

        // Redirect back to inventory management
        response.sendRedirect("InvManagementController");
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        doGet(request, response);
    }
} 
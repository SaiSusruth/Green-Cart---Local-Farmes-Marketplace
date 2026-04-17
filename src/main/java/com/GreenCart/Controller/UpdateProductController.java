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

@WebServlet("/UpdateProductController")
public class UpdateProductController extends HttpServlet {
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
                    response.sendRedirect("InvManagementController");
                    return;
                }
                
                // Check if the product belongs to this farmer
                boolean isOwner = farmerDAO.isProductOwner(pid, farmerId);
                
                if (!isOwner) {
                    request.setAttribute("message", "You can only update your own products.");
                    request.setAttribute("messageType", "error");
                    response.sendRedirect("InvManagementController");
                    return;
                }
                
                // Get the product details
                InvManagementModel product = farmerDAO.getProductById(pid);
                
                if (product == null) {
                    request.setAttribute("message", "Product not found.");
                    request.setAttribute("messageType", "error");
                    response.sendRedirect("InvManagementController");
                    return;
                }
                
                // Get categories for the form
                List<String> categories = farmerDAO.getAllCategories();
                
                request.setAttribute("product", product);
                request.setAttribute("categories", categories);
                
                RequestDispatcher dispatcher = request.getRequestDispatcher("updateproduct.jsp");
                dispatcher.forward(request, response);
                
            } catch (NumberFormatException e) {
                request.setAttribute("message", "Invalid product ID.");
                request.setAttribute("messageType", "error");
                response.sendRedirect("InvManagementController");
            } catch (Exception e) {
                request.setAttribute("message", "An error occurred. Please try again.");
                request.setAttribute("messageType", "error");
                e.printStackTrace();
                response.sendRedirect("InvManagementController");
            }
        } else {
            request.setAttribute("message", "Product ID is required.");
            request.setAttribute("messageType", "error");
            response.sendRedirect("InvManagementController");
        }
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Check if user is logged in and is farmer
        HttpSession session = request.getSession();
        String userType = (String) session.getAttribute("userType");
        String username = (String) session.getAttribute("username");
        
        if (userType == null || !userType.equals("farmer")) {
            response.sendRedirect("login.jsp");
            return;
        }

        String pidStr = request.getParameter("pid");
        String productName = request.getParameter("productName");
        String quantityStr = request.getParameter("quantity");
        String priceStr = request.getParameter("price");
        String categoryName = request.getParameter("category");

        if (pidStr != null && !pidStr.trim().isEmpty() &&
            productName != null && !productName.trim().isEmpty() && 
            quantityStr != null && !quantityStr.trim().isEmpty() &&
            priceStr != null && !priceStr.trim().isEmpty() &&
            categoryName != null && !categoryName.trim().isEmpty()) {
            
            try {
                int pid = Integer.parseInt(pidStr);
                double quantity = Double.parseDouble(quantityStr);
                double price = Double.parseDouble(priceStr);
                
                FarmerDAO farmerDAO = new FarmerDAO();
                int farmerId = farmerDAO.getFarmerIdByUsername(username);
                
                if (farmerId == -1) {
                    request.setAttribute("message", "Farmer not found or not approved.");
                    request.setAttribute("messageType", "error");
                } else {
                    // Check if the product belongs to this farmer
                    boolean isOwner = farmerDAO.isProductOwner(pid, farmerId);
                    
                    if (!isOwner) {
                        request.setAttribute("message", "You can only update your own products.");
                        request.setAttribute("messageType", "error");
                    } else {
                        // Get the category ID from the category name
                        int categoryId = farmerDAO.getCategoryIdByName(categoryName);
                        
                        InvManagementModel product = new InvManagementModel();
                        product.setPid(pid);
                        product.setProdName(productName);
                        product.setQuantityAdded(quantity);
                        product.setPrice(price);
                        product.setCategoryId(categoryId);
                        product.setFid(farmerId);
                        
                        boolean success = farmerDAO.updateProduct(product);
                        
                        if (success) {
                            request.setAttribute("message", "Product updated successfully!");
                            request.setAttribute("messageType", "success");
                        } else {
                            request.setAttribute("message", "Failed to update product. Please try again.");
                            request.setAttribute("messageType", "error");
                        }
                    }
                }
                
            } catch (NumberFormatException e) {
                request.setAttribute("message", "Please enter valid numbers for quantity and price.");
                request.setAttribute("messageType", "error");
            } catch (Exception e) {
                request.setAttribute("message", "An error occurred. Please try again.");
                request.setAttribute("messageType", "error");
                e.printStackTrace();
            }
        } else {
            request.setAttribute("message", "Please fill in all required fields.");
            request.setAttribute("messageType", "error");
        }

        // Redirect back to inventory management
        response.sendRedirect("InvManagementController");
    }
} 
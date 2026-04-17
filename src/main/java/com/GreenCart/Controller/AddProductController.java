package com.GreenCart.Controller;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

import com.GreenCart.DAO.FarmerDAO;
import com.GreenCart.Model.ProductModel;
import com.GreenCart.Utilities.ProductList;

@WebServlet("/AddProductController")
public class AddProductController extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        String userType = (String) session.getAttribute("userType");
        
        if (userType == null || !userType.equals("farmer")) {
            response.sendRedirect("login.jsp");
            return;
        }
        
        RequestDispatcher dispatcher = request.getRequestDispatcher("addproduct.jsp");
        dispatcher.forward(request, response);
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        String userType = (String) session.getAttribute("userType");
        String username = (String) session.getAttribute("username");
        
        if (userType == null || !userType.equals("farmer")) {
            response.sendRedirect("login.jsp");
            return;
        }

        String productName = request.getParameter("productName");
        String quantityStr = request.getParameter("quantity");
        String priceStr = request.getParameter("price");
        String category = request.getParameter("category");
        String description = request.getParameter("description");

        if (productName != null && !productName.trim().isEmpty() && 
            quantityStr != null && !quantityStr.trim().isEmpty() &&
            priceStr != null && !priceStr.trim().isEmpty() &&
            category != null && !category.trim().isEmpty()) {
            
            try {
                if (!ProductList.isValidProduct(productName)) {
                    request.setAttribute("message", "Invalid product selected. Please choose from the predefined list.");
                    request.setAttribute("messageType", "error");
                    RequestDispatcher dispatcher = request.getRequestDispatcher("addproduct.jsp");
                    dispatcher.forward(request, response);
                    return;
                }
                
                int quantity = Integer.parseInt(quantityStr);
                double price = Double.parseDouble(priceStr);
                
                FarmerDAO farmerDAO = new FarmerDAO();
                int farmerId = farmerDAO.getFarmerIdByUsername(username);
                
                if (farmerId == -1) {
                    request.setAttribute("message", "Farmer not found or not approved.");
                    request.setAttribute("messageType", "error");
                } else {
                    ProductModel productModel = new ProductModel();
                    productModel.setFarmerId(farmerId);
                    productModel.setProductName(productName);
                    productModel.setQuantity(quantity);
                    productModel.setPrice(price);
                    productModel.setCategory(category);
                    productModel.setDescription(description);
                    
                    boolean success = farmerDAO.addProducts(productModel);
                    
                    if (success) {
                        request.setAttribute("message", "Product '" + productName + "' added successfully!");
                        request.setAttribute("messageType", "success");
                    } else {
                        request.setAttribute("message", "Failed to add product. Please try again.");
                        request.setAttribute("messageType", "error");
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

        RequestDispatcher dispatcher = request.getRequestDispatcher("addproduct.jsp");
        dispatcher.forward(request, response);
    }
} 
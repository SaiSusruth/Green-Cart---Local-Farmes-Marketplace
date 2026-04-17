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

import com.GreenCart.DAO.AdminDAO;
import com.GreenCart.Model.FarmerApprovalModel;

@WebServlet("/farmeraction")
public class FarmerActionController extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Check if user is logged in and is admin
        HttpSession session = request.getSession();
        String userType = (String) session.getAttribute("userType");
        if (userType == null || !userType.equals("admin")) {
            response.sendRedirect("login.jsp");
            return;
        }
        
        String action = request.getParameter("action");
        String farmerIdStr = request.getParameter("farmerId");
        
        if (action != null && farmerIdStr != null) {
            try {
                int farmerId = Integer.parseInt(farmerIdStr);
                AdminDAO dao = new AdminDAO();
                boolean success = false;
                
                if ("approve".equals(action)) {
                    int adminId = 1;
                    success = dao.approveFarmer(farmerId, adminId);
                    if (success) {
                        request.setAttribute("message", "Farmer approved successfully!");
                        request.setAttribute("messageType", "success");
                    } else {
                        request.setAttribute("message", "Failed to approve farmer. Please try again.");
                        request.setAttribute("messageType", "error");
                    }
                } else if ("reject".equals(action)) {
                    success = dao.rejectFarmer(farmerId);
                    if (success) {
                        request.setAttribute("message", "Farmer rejected successfully!");
                        request.setAttribute("messageType", "success");
                    } else {
                        request.setAttribute("message", "Failed to reject farmer. Please try again.");
                        request.setAttribute("messageType", "error");
                    }
                }
                
            } catch (NumberFormatException e) {
                request.setAttribute("message", "Invalid farmer ID.");
                request.setAttribute("messageType", "error");
            } catch (Exception e) {
                request.setAttribute("message", "An error occurred. Please try again.");
                request.setAttribute("messageType", "error");
                e.printStackTrace();
            }
        }
        
        AdminDAO dao = new AdminDAO();
        List<FarmerApprovalModel> farmers = dao.approvalfarmer();
        request.setAttribute("unapprovedFarmers", farmers);
        
        RequestDispatcher dispatcher = request.getRequestDispatcher("farmerapproval.jsp");
        dispatcher.forward(request, response);
    }
} 
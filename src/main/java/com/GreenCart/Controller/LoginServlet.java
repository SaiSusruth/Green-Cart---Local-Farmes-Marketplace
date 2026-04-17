package com.GreenCart.Controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

import com.GreenCart.Model.LoginModel;
import com.GreenCart.DAO.DAO;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String username = request.getParameter("username");
        String password = request.getParameter("password");
        String userType = request.getParameter("usertype");
        
        if (username == null || username.trim().isEmpty() || 
            password == null || password.trim().isEmpty() || 
            userType == null || userType.trim().isEmpty()) {
            request.setAttribute("error", "Please fill in all fields.");
            request.getRequestDispatcher("login.jsp").forward(request, response);
            return;
        }
        
        LoginModel loginModel = new LoginModel();
        loginModel.setUsername(username);
        loginModel.setPassword(password);
        loginModel.setUserType(userType);
        
        try {
            DAO dao = new DAO();
            LoginModel lm = dao.authenticateUser(loginModel);
            
            if (lm != null) {
                HttpSession session = request.getSession();
                session.setAttribute("username", lm.getUsername());
                session.setAttribute("userType", lm.getUserType());
                
                switch (userType) {
                    case "admin":
                        response.sendRedirect("admindashboard.jsp");
                        break;
                    case "farmer":
                        response.sendRedirect("farmerdashboard.jsp");
                        break;
                    case "customer":
                        response.sendRedirect("ProductController");
                        break;
                }
            } else {
                // Login failed
                request.setAttribute("error", "Invalid username or password for " + userType + ". Please check your credentials.");
                request.getRequestDispatcher("login.jsp").forward(request, response);
            }
            
        } catch (Exception e) {
            e.printStackTrace();
            String errorMessage = "An error occurred during login. ";
            request.setAttribute("error", errorMessage);
            request.getRequestDispatcher("login.jsp").forward(request, response);
        }
        
    }
} 
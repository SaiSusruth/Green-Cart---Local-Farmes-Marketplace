package com.GreenCart.Controller;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.List;

import com.GreenCart.DAO.AdminDAO;
import com.GreenCart.Model.FarmerApprovalModel;

@WebServlet("/farmerapproval")
public class FarmerApproval extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        AdminDAO dao = new AdminDAO();
        List<FarmerApprovalModel> farmers = dao.approvalfarmer();

        request.setAttribute("unapprovedFarmers", farmers);
        RequestDispatcher dispatcher = request.getRequestDispatcher("farmerapproval.jsp");
        dispatcher.forward(request, response);
    }

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		AdminDAO dao = new AdminDAO();
        List<FarmerApprovalModel> farmers = dao.approvalfarmer();

        request.setAttribute("unapprovedFarmers", farmers);
        RequestDispatcher dispatcher = request.getRequestDispatcher("farmerapproval.jsp");
        dispatcher.forward(request, response);
    }
}


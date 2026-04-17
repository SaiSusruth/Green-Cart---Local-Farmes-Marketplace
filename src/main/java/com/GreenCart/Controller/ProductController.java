package com.GreenCart.Controller;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;
import java.util.Map;
import java.util.HashMap;

import com.GreenCart.DAO.CustomerDAO;
import com.GreenCart.Model.ProductModel;

@WebServlet("/ProductController")
public class ProductController extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		try {
			CustomerDAO dao = new CustomerDAO();
			Map<String, List<ProductModel>> groupedProducts = dao.getProductsGroupedByName();
			request.setAttribute("groupedProducts", groupedProducts);
			RequestDispatcher dispatcher = request.getRequestDispatcher("products.jsp");
			dispatcher.forward(request, response);
		} catch (Exception e) {
			request.setAttribute("groupedProducts", new HashMap<>());
			RequestDispatcher dispatcher = request.getRequestDispatcher("products.jsp");
			dispatcher.forward(request, response);
		}
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		doGet(request, response);
	}
}

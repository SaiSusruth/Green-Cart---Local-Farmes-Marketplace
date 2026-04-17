<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.GreenCart.Model.CartItem" %>
<%@ page import="com.GreenCart.Model.AddressModel" %>
<%@ page import="com.GreenCart.DAO.CustomerDAO" %>
<%@ page import="java.util.List" %>
<%
    // Check if user is logged in and is a customer
    String username = (String) session.getAttribute("username");
    String userType = (String) session.getAttribute("userType");
    
    if (username == null || !"customer".equals(userType)) {
        response.sendRedirect("login.jsp");
        return;
    }
    
    // Get order details from request attributes
    Integer orderId = (Integer) request.getAttribute("orderId");
	@SuppressWarnings("unchecked")
    List<CartItem> orderItems = (List<CartItem>) request.getAttribute("orderItems");
    Double totalAmount = (Double) request.getAttribute("totalAmount");
    String paymentMode = (String) request.getAttribute("paymentMode");
    String orderDate = (String) request.getAttribute("orderDate");
    
    if (orderId == null || orderItems == null) {
        response.sendRedirect("cart.jsp");
        return;
    }
    
    // Get customer address for delivery
    CustomerDAO customerDAO = new CustomerDAO();
    AddressModel deliveryAddress = null;
    if (username != null) {
        int customerId = customerDAO.getCustomerId(username);
        if (customerId != -1) {
            deliveryAddress = customerDAO.getCustomerAddress(customerId);
        }
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Order Confirmation - GreenCart</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #f8f9fa;
            margin: 0;
            padding: 0;
            line-height: 1.6;
        }
        
        /* Simple Modern Navbar Styles */
        .navbar {
            background: linear-gradient(135deg, #1e5c1e 0%, #2e7d32 50%, #388e3c 100%);
            box-shadow: 0 4px 12px rgba(46, 125, 50, 0.15);
            padding: 1rem 0;
            position: sticky;
            top: 0;
            z-index: 1000;
            border-bottom: 1px solid rgba(255, 255, 255, 0.1);
        }

        .navbar-brand {
            color: white !important;
            font-weight: 700;
            font-size: 1.6rem;
            text-decoration: none;
            letter-spacing: -0.3px;
        }

        .navbar-brand:hover {
            color: #e8f5e8 !important;
        }

        .navbar-brand img {
            filter: brightness(0) invert(1);
            margin-right: 12px;
        }

        .nav-link {
            color: rgba(255, 255, 255, 0.95) !important;
            font-weight: 500;
            font-size: 0.95rem;
            padding: 0.6rem 1.2rem !important;
            margin: 0 0.3rem;
            border-radius: 6px;
            text-transform: uppercase;
            letter-spacing: 0.3px;
        }

        .nav-link:hover {
            color: white !important;
            background-color: rgba(255, 255, 255, 0.1);
        }

        .nav-link.active {
            background-color: rgba(255, 255, 255, 0.2);
            color: white !important;
        }

        .navbar-toggler {
            border: none;
            padding: 0.5rem;
            border-radius: 6px;
            background: rgba(255, 255, 255, 0.1);
        }

        .navbar-toggler:focus {
            box-shadow: none;
        }

        .navbar-toggler-icon {
            background-image: url("data:image/svg+xml,%3csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 30 30'%3e%3cpath stroke='rgba%28255, 255, 255, 0.9%29' stroke-linecap='round' stroke-miterlimit='10' stroke-width='2' d='M4 7h22M4 15h22M4 23h22'/%3e%3c/svg%3e");
        }

        /* Order Confirmation Styles */
        .confirmation-header {
            background: linear-gradient(135deg, #28a745 0%, #20c997 100%);
            color: white;
            padding: 3rem 0;
            text-align: center;
            margin-bottom: 2rem;
        }

        .confirmation-card {
            background: white;
            border-radius: 15px;
            box-shadow: 0 4px 20px rgba(0, 0, 0, 0.1);
            margin-bottom: 2rem;
            overflow: hidden;
        }

        .confirmation-card-header {
            background: linear-gradient(135deg, #1e5c1e 0%, #2e7d32 100%);
            color: white;
            padding: 1.5rem;
            text-align: center;
        }

        .order-item {
            border: 1px solid #e9ecef;
            border-radius: 10px;
            padding: 1rem;
            margin-bottom: 1rem;
            background-color: #f8f9fa;
            transition: all 0.2s ease;
        }

        .order-item:hover {
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
            border-color: #2e7d32;
        }

        .payment-badge {
            background-color: #28a745;
            color: white;
            padding: 0.5rem 1rem;
            border-radius: 25px;
            font-weight: 600;
            display: inline-block;
        }

        .success-icon {
            font-size: 4rem;
            color: #28a745;
            margin-bottom: 1rem;
        }

        .order-details {
            background-color: #f8f9fa;
            border-radius: 10px;
            padding: 1.5rem;
            margin-bottom: 1rem;
        }

        .action-buttons {
            text-align: center;
            padding: 2rem 0;
        }

        .btn-action {
            margin: 0.5rem;
            padding: 0.75rem 2rem;
            border-radius: 25px;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }
    </style>
</head>
<body>
    <!-- Enhanced Modern Navbar -->
    <nav class="navbar navbar-expand-lg">
        <div class="container">
            <a class="navbar-brand d-flex align-items-center" href="index.jsp">
                <img src="images/cartIcon.png" width="40" height="40" style="margin-right: 15px;" alt="GreenCart Logo" />
                <span>GreenCart</span>
            </a>
            
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarContent" aria-controls="navbarContent" aria-expanded="false" aria-label="Toggle navigation">
                <span class="navbar-toggler-icon"></span>
            </button>

            <div class="collapse navbar-collapse" id="navbarContent">
                <ul class="navbar-nav ms-auto mb-2 mb-lg-0">
                    <li class="nav-item">
                        <a class="nav-link" href="index.jsp">
                            Home
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="ProductController">
                            Products
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="cart.jsp">
                            Cart
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="logout.jsp">
                            Logout
                        </a>
                    </li>
                </ul>
            </div>
        </div>
    </nav>

    <!-- Order Confirmation Header -->
    <div class="confirmation-header">
        <div class="container">
            <div class="success-icon">
                <i class="fas fa-check-circle"></i>
            </div>
            <h1 class="display-4 fw-bold">Order Confirmed!</h1>
            <p class="lead">Thank you for your order. Your order has been successfully placed.</p>
        </div>
    </div>

    <!-- Order Details -->
    <div class="container">
        <div class="row justify-content-center">
            <div class="col-lg-8">
                <!-- Order Information Card -->
                <div class="confirmation-card">
                    <div class="confirmation-card-header">
                        <h3 class="mb-0">
                            <i class="fas fa-receipt me-2"></i>
                            Order #<%= orderId %>
                        </h3>
                    </div>
                    <div class="card-body p-4">
                        <div class="row mb-4">
                            <div class="col-md-6">
                                <h6 class="text-muted mb-2">Order Date</h6>
                                <p class="fw-bold"><%= orderDate %></p>
                            </div>
                            <div class="col-md-6">
                                <h6 class="text-muted mb-2">Payment Mode</h6>
                                <span class="payment-badge">
                                    <i class="fas fa-<%= "COD".equals(paymentMode) ? "money-bill-wave" : "credit-card" %> me-2"></i>
                                    <%= paymentMode %>
                                </span>
                            </div>
                        </div>
                        
                        <hr>
                        
                        <!-- Order Items -->
                        <h5 class="text-success mb-3">
                            <i class="fas fa-shopping-bag me-2"></i>
                            Items Ordered
                        </h5>
                        
                        <% for (CartItem item : orderItems) { %>
                        <div class="order-item">
                            <div class="row align-items-center">
                                <div class="col-md-4">
                                    <h6 class="fw-bold text-success mb-1"><%= item.getProductName() %></h6>
                                    <small class="text-muted">
                                        <i class="fas fa-user-tie me-1"></i>
                                        <%= item.getFarmerName() %>
                                    </small>
                                </div>
                                <div class="col-md-2 text-center">
                                    <span class="badge bg-primary fs-6"><%= item.getQuantity() %></span>
                                    <small class="text-muted d-block">Quantity</small>
                                </div>
                                <div class="col-md-3 text-center">
                                    <span class="fw-bold">₹<%= String.format("%.2f", item.getPrice()) %></span>
                                    <small class="text-muted d-block">per unit</small>
                                </div>
                                <div class="col-md-3 text-end">
                                    <span class="fw-bold text-success fs-5">₹<%= String.format("%.2f", item.getTotalPrice()) %></span>
                                </div>
                            </div>
                        </div>
                        <% } %>
                        
                        <hr>
                        
                        <!-- Total Amount -->
                        <div class="text-end">
                            <h4 class="text-success">
                                Total Amount: ₹<%= String.format("%.2f", totalAmount) %>
                            </h4>
                        </div>
                    </div>
                </div>
                
                <!-- Order Status Information -->
                <div class="confirmation-card">
                    <div class="card-body p-4">
                        <h5 class="text-success mb-3">
                            <i class="fas fa-info-circle me-2"></i>
                            What's Next?
                        </h5>
                        
                        <div class="row">
                            <div class="col-md-4 text-center mb-3">
                                <div class="bg-light rounded p-3">
                                    <i class="fas fa-clock fa-2x text-warning mb-2"></i>
                                    <h6>Order Processing</h6>
                                    <small class="text-muted">We're preparing your order</small>
                                </div>
                            </div>
                            <div class="col-md-4 text-center mb-3">
                                <div class="bg-light rounded p-3">
                                    <i class="fas fa-truck fa-2x text-info mb-2"></i>
                                    <h6>Out for Delivery</h6>
                                    <small class="text-muted">Your order will be delivered soon</small>
                                </div>
                            </div>
                            <div class="col-md-4 text-center mb-3">
                                <div class="bg-light rounded p-3">
                                    <i class="fas fa-home fa-2x text-success mb-2"></i>
                                    <h6>Delivered</h6>
                                    <small class="text-muted">Enjoy your fresh products!</small>
                                </div>
                            </div>
                        </div>
                        
                        <% if ("COD".equals(paymentMode)) { %>
                        <div class="alert alert-info mt-3">
                            <i class="fas fa-info-circle me-2"></i>
                            <strong>Cash on Delivery:</strong> Please keep the exact amount ready when your order arrives.
                        </div>
                        <% } else { %>
                        <div class="alert alert-success mt-3">
                            <i class="fas fa-check-circle me-2"></i>
                            <strong>Payment Complete:</strong> Your payment has been processed successfully.
                        </div>
                        <% } %>
                    </div>
                </div>
                
                <!-- Action Buttons -->
                <div class="action-buttons">
                    <a href="ProductController" class="btn btn-success btn-action">
                        <i class="fas fa-shopping-cart me-2"></i>
                        Continue Shopping
                    </a>
                    <a href="cart.jsp" class="btn btn-outline-primary btn-action">
                        <i class="fas fa-list me-2"></i>
                        View Cart
                    </a>
                    <button onclick="window.print()" class="btn btn-outline-secondary btn-action">
                        <i class="fas fa-print me-2"></i>
                        Print Receipt
                    </button>
                </div>
            </div>
        </div>
    </div>

    <!-- Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    
    <script>
        // Clear cart after successful order
        document.addEventListener('DOMContentLoaded', function() {
            // Clear the cart from localStorage
            localStorage.removeItem('cart');
            
            // Show success message
            console.log('Order placed successfully! Order ID: <%= orderId %>');
        });
    </script>
</body>
</html>


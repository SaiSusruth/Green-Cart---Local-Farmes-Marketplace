<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*" %>
<%@ page import="com.GreenCart.Model.Order" %>
<%@ page import="com.GreenCart.Model.OrderItem" %>
<%
    String farmerName = (String) session.getAttribute("username");
    String userType = (String) session.getAttribute("userType");
    
    if (farmerName == null || !"farmer".equals(userType)) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Farmer Dashboard - GreenCart</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <!-- Bootstrap CSS + Google Fonts -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap" rel="stylesheet">

    <style>
        body {
            background-color: #f8f9fa;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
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

        /* Responsive Design */
        @media (max-width: 768px) {
            .navbar-brand {
                font-size: 1.4rem;
            }
            
            .nav-link {
                padding: 0.75rem 1rem !important;
                margin: 0.2rem 0;
                text-align: center;
            }

            .navbar {
                padding: 0.8rem 0;
            }
            
            .dashboard-section .col-md-3 {
                margin-bottom: 1rem;
            }
            
            .dashboard-section .card {
                margin-bottom: 1rem;
            }
        }
        
        @media (max-width: 576px) {
            .dashboard-section .col-md-3 {
                width: 100%;
            }
            
            .table-responsive {
                font-size: 0.85rem;
            }
            
            .table th,
            .table td {
                padding: 8px 4px;
            }
            
            .badge {
                font-size: 0.7rem;
                padding: 4px 6px;
            }
        }
        
        /* Order Items Table Styling */
        .table-responsive {
            border-radius: 10px;
            overflow: hidden;
        }
        
        .table {
            margin-bottom: 0;
        }
        
        .table th {
            background-color: #343a40;
            color: white;
            border: none;
            padding: 12px 8px;
            font-weight: 600;
            text-align: center;
        }
        
        .table td {
            padding: 12px 8px;
            vertical-align: middle;
            border-bottom: 1px solid #dee2e6;
        }
        
        .table tbody tr:hover {
            background-color: #f8f9fa;
        }
        
        .badge {
            font-size: 0.8rem;
            padding: 6px 10px;
        }
        
        .card-header {
            border-bottom: none;
            padding: 20px;
        }
        
        .card-header h4 {
            margin: 0;
            font-weight: 600;
        }
        
        /* Summary Cards */
        .summary-card {
            transition: transform 0.2s ease;
        }
        
        .summary-card:hover {
            transform: translateY(-3px);
        }
        
        .summary-card .card-title {
            font-size: 0.9rem;
            color: #6c757d;
            margin-bottom: 10px;
        }
        
        .summary-card h3 {
            margin: 0;
            font-weight: 700;
        }
        
        /* Customer name tooltip styling */
        .customer-name {
            cursor: help;
            border-bottom: 1px dotted #007bff;
            color: #007bff;
            font-weight: 500;
        }
        
        .customer-name:hover {
            color: #0056b3;
        }
        
        /* Order ID styling */
        .order-id {
            font-family: 'Courier New', monospace;
            background-color: #f8f9fa;
            padding: 4px 8px;
            border-radius: 4px;
            border: 1px solid #dee2e6;
        }
        
        /* Product name styling */
        .product-name {
            font-weight: 500;
            color: #495057;
        }
        
        /* Price styling */
        .price {
            font-family: 'Courier New', monospace;
            font-weight: 600;
        }
        
        .total-price {
            color: #28a745;
            font-weight: 700;
        }

        /* Container Styling */
        .container {
            padding: 0 20px;
        }

        .dashboard-header {
            background: linear-gradient(135deg, #1e5c1e 0%, #2e7d32 50%, #388e3c 100%);
            color: white;
            padding: 30px 20px;
            text-align: center;
            border-radius: 0 0 25px 25px;
            box-shadow: 0 4px 10px rgba(0,0,0,0.1);
        }
        .dashboard-header h1 {
            font-weight: 600;
            margin-bottom: 10px;
        }
        .card {
            border: none;
            border-radius: 20px;
            transition: transform 0.2s ease;
        }
        .card:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 20px rgba(0, 128, 0, 0.15);
        }
        .card-title {
            font-weight: 600;
        }
        .dashboard-section {
            padding: 40px 20px;
        }
    </style>
</head>
<body>

    <!-- Enhanced Modern Navbar -->
    <nav class="navbar navbar-expand-lg">
        <div class="container">
            <a class="navbar-brand d-flex align-items-center" href="farmerdashboard.jsp">
                <img src="images/cartIcon.png" width="40" height="40" style="margin-right: 15px;" alt="GreenCart Logo" />
                <span>GreenCart</span>
            </a>
            
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarContent" aria-controls="navbarContent" aria-expanded="false" aria-label="Toggle navigation">
                <span class="navbar-toggler-icon"></span>
            </button>

            <div class="collapse navbar-collapse" id="navbarContent">
                <ul class="navbar-nav ms-auto mb-2 mb-lg-0">
                    <li class="nav-item">
                        <a class="nav-link active" href="farmerdashboard.jsp">
                            Dashboard
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="AddProductController">
                            Add Product
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="InvManagementController">
                            Inventory
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="CheckRatingController">
                            Ratings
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

    <div class="dashboard-header">
        <h1>Welcome, <%= farmerName %> 👨‍🌾</h1>
        <p>Your GreenCart Farmer Dashboard</p>
    </div>

    <div class="container dashboard-section">
        <div class="row g-4">

            <!-- Add Product -->
            <div class="col-md-3">
                <div class="card h-100 text-center p-4 bg-white">
                    <div class="card-body">
                        <h5 class="card-title">Add Product</h5>
                        <p class="card-text">Easily list fresh farm products for sale.</p>
                        <a href="AddProductController" class="btn btn-success">Go to Add Product</a>
                    </div>
                </div>
            </div>

            <!-- Inventory Management -->
            <div class="col-md-3">
                <div class="card h-100 text-center p-4 bg-white">
                    <div class="card-body">
                        <h5 class="card-title">Inventory Management</h5>
                        <p class="card-text">View, update, and manage your product stock.</p>
                        <a href="InvManagementController" class="btn btn-success">Manage Inventory</a>
                    </div>
                </div>
            </div>

            <!-- View Ratings -->
            <div class="col-md-3">
                <div class="card h-100 text-center p-4 bg-white">
                    <div class="card-body">
                        <h5 class="card-title">View Ratings</h5>
                        <p class="card-text">Check customer feedback and ratings on your products.</p>
                        <a href="CheckRatingController" class="btn btn-success">View Ratings</a>
                    </div>
                </div>
            </div>

            <!-- Order Items -->
            <div class="col-md-3">
                <div class="card h-100 text-center p-4 bg-white">
                    <div class="card-body">
                        <h5 class="card-title">Order Items</h5>
                        <p class="card-text">View delivered orders and customer purchases of your products.</p>
                        <a href="farmerorderitems" class="btn btn-success">View Orders</a>
                    </div>
                </div>
            </div>

        </div>
    </div>

    <!-- Order Items Section -->
    <%
   		@SuppressWarnings("unchecked")
        List<Order> deliveredOrders = (List<Order>) request.getAttribute("deliveredOrders");
        if (deliveredOrders != null && !deliveredOrders.isEmpty()) {
    %>
    <div class="container mt-5">
        <div class="card">
            <div class="card-header bg-success text-white d-flex justify-content-between align-items-center">
                <h4 class="mb-0">
                    <i class="fas fa-shopping-bag me-2"></i>
                    Delivered Orders - Your Products Sold
                </h4>
                <button class="btn btn-light btn-sm" onclick="refreshOrders()" title="Refresh Orders">
                    <i class="fas fa-sync-alt"></i>
                </button>
            </div>
            <div class="card-body">
                <div class="table-responsive">
                    <table class="table table-striped table-hover">
                        <thead class="table-dark">
                            <tr>
                                <th>Order ID</th>
                                <th>Customer</th>
                                <th>Product Name</th>
                                <th>Quantity</th>
                                <th>Price Per Unit</th>
                                <th>Total Price</th>
                                <th>Order Date &amp; Time</th>
                                <th>Payment Mode</th>
                            </tr>
                        </thead>
                        <tbody>
                            <%
                                for (Order order : deliveredOrders) {
                                    if (order.getOrderItems() != null) {
                                        for (OrderItem item : order.getOrderItems()) {
                            %>
                            <tr>
                                <td><strong class="order-id">#<%= order.getOrderId() %></strong></td>
                                <td>
                                    <span title="Customer ID: <%= order.getCustomerId() %>">
                                        <span class="customer-name"><%= order.getCustomerName() != null ? order.getCustomerName() : "Customer #" + order.getCustomerId() %></span>
                                    </span>
                                </td>
                                <td><span class="product-name"><%= item.getProductName() %></span></td>
                                <td><%= item.getQuantity() %></td>
                                <td><span class="price">₹<%= String.format("%.2f", item.getPricePerUnit()) %></span></td>
                                <td><strong class="total-price">₹<%= String.format("%.2f", item.getTotalPrice()) %></strong></td>
                                <td>
                                    <%
                                        if (order.getOrderDate() != null) {
                                            java.text.SimpleDateFormat sdf = new java.text.SimpleDateFormat("dd/MM/yyyy HH:mm");
                                            out.print(sdf.format(order.getOrderDate()));
                                        } else {
                                            out.print("N/A");
                                        }
                                    %>
                                </td>
                                <td>
                                    <span class="badge bg-info"><%= order.getPaymentMode() != null ? order.getPaymentMode() : "N/A" %></span>
                                </td>
                            </tr>
                            <%
                                        }
                                    }
                                }
                            %>
                        </tbody>
                    </table>
                </div>
                
                <!-- Product-wise Summary -->
                <div class="mt-4">
                    <h5 class="mb-3">
                        <i class="fas fa-chart-bar me-2"></i>
                        Product Performance Summary
                    </h5>
                    <div class="row">
                        <%
                            // Create a map to store product-wise statistics
                            java.util.Map<String, java.util.Map<String, Object>> productStats = new java.util.HashMap<>();
                            
                            for (Order order : deliveredOrders) {
                                if (order.getOrderItems() != null) {
                                    for (OrderItem item : order.getOrderItems()) {
                                        String productName = item.getProductName();
                                        if (!productStats.containsKey(productName)) {
                                            java.util.Map<String, Object> stats = new java.util.HashMap<>();
                                            stats.put("totalQuantity", 0);
                                            stats.put("totalRevenue", 0.0);
                                            stats.put("orderCount", 0);
                                            productStats.put(productName, stats);
                                        }
                                        
                                        java.util.Map<String, Object> stats = productStats.get(productName);
                                        stats.put("totalQuantity", (Integer) stats.get("totalQuantity") + item.getQuantity());
                                        stats.put("totalRevenue", (Double) stats.get("totalRevenue") + item.getTotalPrice());
                                        stats.put("orderCount", (Integer) stats.get("orderCount") + 1);
                                    }
                                }
                            }
                            
                            for (java.util.Map.Entry<String, java.util.Map<String, Object>> entry : productStats.entrySet()) {
                                String productName = entry.getKey();
                                java.util.Map<String, Object> stats = entry.getValue();
                        %>
                        <div class="col-md-6 col-lg-4 mb-3">
                            <div class="card h-100 border-success">
                                <div class="card-body">
                                    <h6 class="card-title text-success">
                                        <i class="fas fa-box me-2"></i>
                                        <%= productName %>
                                    </h6>
                                    <div class="row text-center">
                                        <div class="col-4">
                                            <small class="text-muted">Quantity</small>
                                            <div class="fw-bold text-primary"><%= stats.get("totalQuantity") %></div>
                                        </div>
                                        <div class="col-4">
                                            <small class="text-muted">Orders</small>
                                            <div class="fw-bold text-info"><%= stats.get("orderCount") %></div>
                                        </div>
                                        <div class="col-4">
                                            <small class="text-muted">Revenue</small>
                                            <div class="fw-bold text-success">₹<%= String.format("%.2f", stats.get("totalRevenue")) %></div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <%
                            }
                        %>
                    </div>
                </div>
                
                <!-- Summary -->
                <div class="row mt-4">
                    <div class="col-md-6">
                        <div class="card bg-light summary-card">
                            <div class="card-body text-center">
                                <h5 class="card-title">Total Orders</h5>
                                <h3 class="text-success"><%= deliveredOrders.size() %></h3>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-6">
                        <div class="card bg-light summary-card">
                            <div class="card-body text-center">
                                <h5 class="card-title">Total Revenue</h5>
                                <h3 class="text-success">
                                    ₹<%
                                        double totalRevenue = 0;
                                        for (Order order : deliveredOrders) {
                                            if (order.getOrderItems() != null) {
                                                for (OrderItem item : order.getOrderItems()) {
                                                    totalRevenue += item.getTotalPrice();
                                                }
                                            }
                                        }
                                        out.print(String.format("%.2f", totalRevenue));
                                    %>
                                </h3>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
    <%
        } else if (deliveredOrders != null && deliveredOrders.isEmpty()) {
    %>
    <div class="container mt-5">
        <div class="card">
            <div class="card-header bg-info text-white">
                <h4 class="mb-0">
                    <i class="fas fa-info-circle me-2"></i>
                    Order Items
                </h4>
            </div>
            <div class="card-body text-center">
                <i class="fas fa-shopping-bag" style="font-size: 3rem; color: #17a2b8; margin-bottom: 20px;"></i>
                <h5>No Delivered Orders Yet</h5>
                <p>You haven't received any delivered orders for your products yet. Keep adding quality products and they will start selling!</p>
            </div>
        </div>
    </div>
    <%
        }
    %>

    <!-- Optional Logout -->
    <div class="text-center mb-5">
        <a href="logout.jsp" class="btn btn-outline-danger">Logout</a>
    </div>

    <!-- Include Sticky Help Component -->
    <jsp:include page="sticky-help.jsp" />

    <!-- Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    
    <script>
        // Function to refresh orders by reloading the page
        function refreshOrders() {
            console.log('Refreshing orders...');
            location.reload();
        }
        
        // Auto-refresh orders every 60 seconds to show real-time status updates
        setInterval(function() {
            console.log('Auto-refreshing orders for real-time status updates...');
            refreshOrders();
        }, 60000); // 60 seconds
    </script>

</body>
</html>
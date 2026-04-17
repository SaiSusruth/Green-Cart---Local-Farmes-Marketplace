<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.GreenCart.Model.InvManagementModel" %>
<%@ page import="java.util.List" %>
<%@ page import="com.GreenCart.DAO.FarmerDAO" %>

<%
    String userType = (String) session.getAttribute("userType");
    String username = (String) session.getAttribute("username");
    if (userType == null || (!userType.equals("admin") && !userType.equals("farmer"))) {
        response.sendRedirect("login.jsp");
        return;
    }
    
    // Get FarmerDAO instance for category operations
    FarmerDAO farmerDAO = new FarmerDAO();
%>
<!DOCTYPE html>
<html>
<head>
    <title>Inventory Management - GreenCart</title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">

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
        }

        /* Container Styling */
        .container {
            padding: 0 20px;
            margin-top: 30px;
            margin-bottom: 30px;
        }

        .card {
            border: none;
            border-radius: 15px;
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
            background-color: white;
        }

        .card-header {
            background-color: #2e7d32;
            color: white;
            border-radius: 15px 15px 0 0 !important;
            font-weight: bold;
        }

        .table {
            margin-bottom: 0;
        }

        .table th {
            background-color: #f8f9fa;
            border-top: none;
            font-weight: 600;
            color: #2e7d32;
        }

        .no-products {
            text-align: center;
            padding: 40px;
            color: #6c757d;
            font-size: 1.1rem;
        }

        .btn-action {
            padding: 0.25rem 0.5rem;
            font-size: 0.875rem;
            margin: 0 0.125rem;
        }

        .btn-edit {
            background-color: #ffc107;
            border-color: #ffc107;
            color: #212529;
        }

        .btn-edit:hover {
            background-color: #e0a800;
            border-color: #d39e00;
            color: #212529;
        }

        .btn-delete {
            background-color: #dc3545;
            border-color: #dc3545;
            color: white;
        }

        .btn-delete:hover {
            background-color: #c82333;
            border-color: #bd2130;
            color: white;
        }

        .alert {
            border-radius: 12px;
            border: none;
            padding: 1rem 1.5rem;
            margin-bottom: 1.5rem;
        }

        .alert-success {
            background: linear-gradient(135deg, #d1fae5 0%, #a7f3d0 100%);
            color: #065f46;
            border-left: 4px solid #10b981;
        }

        .alert-danger {
            background: linear-gradient(135deg, #fee2e2 0%, #fecaca 100%);
            color: #991b1b;
            border-left: 4px solid #ef4444;
        }
    </style>
</head>
<body>
    <!-- Enhanced Modern Navbar -->
    <nav class="navbar navbar-expand-lg">
        <div class="container">
            <a class="navbar-brand d-flex align-items-center" href="<%= userType.equals("admin") ? "admindashboard.jsp" : "farmerdashboard.jsp" %>">
                <img src="images/cartIcon.png" width="40" height="40" style="margin-right: 15px;" alt="GreenCart Logo" />
                <span>GreenCart</span>
            </a>
            
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarContent" aria-controls="navbarContent" aria-expanded="false" aria-label="Toggle navigation">
                <span class="navbar-toggler-icon"></span>
            </button>

            <div class="collapse navbar-collapse" id="navbarContent">
                <ul class="navbar-nav ms-auto mb-2 mb-lg-0">
                    <% if (userType.equals("admin")) { %>
                        <li class="nav-item">
                            <a class="nav-link" href="admindashboard.jsp">Dashboard</a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link" href="farmerapproval">Farmer Approval</a>
                        </li>
                    <% } else { %>
                        <li class="nav-item">
                            <a class="nav-link" href="farmerdashboard.jsp">Dashboard</a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link" href="AddProductController">Add Product</a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link active" href="InvManagementController">Inventory</a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link" href="CheckRatingController">Ratings</a>
                        </li>
                        
                    <% } %>
                    <li class="nav-item">
                        <a class="nav-link" href="logout.jsp">Logout</a>
                    </li>
                </ul>
            </div>
        </div>
    </nav>

    <!-- Main Container -->
    <div class="container">
        <div class="row justify-content-center">
            <div class="col-12">
                <div class="card">
                    <div class="card-header">
                        <h4 class="mb-0">Product Inventory</h4>
                    </div>
                    <div class="card-body">
                        <!-- User-specific message -->
                        <%
                            if (userType != null && userType.equals("farmer")) {
                        %>
                 
                        <%
                            }
                        %>
                        <!-- Message Display -->
                        <%
                            String message = (String) request.getAttribute("message");
                            String messageType = (String) request.getAttribute("messageType");
                            if (message != null) {
                        %>
                            <div class="alert alert-<%= messageType.equals("success") ? "success" : "danger" %> alert-dismissible fade show" role="alert">
                                <i class="fas fa-<%= messageType.equals("success") ? "check-circle" : "exclamation-triangle" %> me-2"></i>
                                <%= message %>
                                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                            </div>
                        <%
                            }
                        %>

                        <%
                   			@SuppressWarnings("unchecked")
                            List<InvManagementModel> inventoryList = (List<InvManagementModel>) request.getAttribute("inventoryList");
                            if (inventoryList != null && !inventoryList.isEmpty()) {
                        %>
                        <div class="table-responsive">
                            <table class="table table-hover">
                                <thead>
                                    <tr>
                                        <th>Product ID</th>
                                        <th>Product Name</th>
                                        <th>Price (₹)</th>
                                        <th>Quantity (Kg)</th>
                                        <th>Date Added</th>
                                        <th>Category</th>
                                        <th>Actions</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <% for (InvManagementModel p : inventoryList) { %>
                                    <tr>
                                        <td><%= p.getPid() %></td>
                                        <td><%= p.getProdName() %></td>
                                        <td>&#8377; <%= String.format("%.2f", p.getPrice()) %></td>
                                        <td><%= String.format("%.2f", p.getQuantityAdded()) %></td>
                                        <td><%= p.getDateAdded() %></td>
                                        <td>
                                            <%
                                                String categoryName = "Unknown Category";
                                                try {
                                                    categoryName = farmerDAO.getCategoryNameById(p.getCategoryId());
                                                    if (categoryName == null || categoryName.trim().isEmpty()) {
                                                        categoryName = "Unknown Category";
                                                    }
                                                } catch (Exception e) {
                                                    // Keep the default value
                                                }
                                            %>
                                            <%= categoryName %>
                                        </td>
                                        <td>
                                            <a href="UpdateProductController?pid=<%= p.getPid() %>" class="btn btn-edit btn-action" title="Edit">
                                                <i class="fas fa-edit"></i>
                                            </a>
                                            <button class="btn btn-delete btn-action" onclick="deleteProduct(<%= p.getPid() %>, '<%= p.getProdName() %>')" title="Delete">
                                                <i class="fas fa-trash"></i>
                                            </button>
                                        </td>
                                    </tr>
                                    <% } %>
                                </tbody>
                            </table>
                        </div>
                        <% } else { %>
                            <div class="no-products">
                                <i class="fas fa-box-open" style="font-size: 3rem; color: #2e7d32; margin-bottom: 20px;"></i>
                                <h5>No Products Found</h5>
                                <%
                                    if (userType != null && userType.equals("farmer")) {
                                %>
                                    <p>You haven't added any products to your inventory yet. Start by adding new products.</p>
                                <%
                                    } else {
                                %>
                                    <p>The inventory is currently empty. Start by adding new products.</p>
                                <%
                                    }
                                %>
                            </div>
                        <% } %>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Delete Confirmation Modal -->
    <div class="modal fade" id="deleteModal" tabindex="-1" aria-labelledby="deleteModalLabel" aria-hidden="true">
        <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title" id="deleteModalLabel">Confirm Delete</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body">
                    Are you sure you want to delete the product "<span id="productNameToDelete"></span>"?
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
                    <button type="button" class="btn btn-danger" id="confirmDeleteBtn">Delete</button>
                </div>
            </div>
        </div>
    </div>

    <!-- Include Sticky Help Component -->
    <jsp:include page="sticky-help.jsp" />

    <!-- Bootstrap JS Bundle -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    
    <script>
        function deleteProduct(pid, productName) {
            document.getElementById('productNameToDelete').textContent = productName;
            const deleteModal = new bootstrap.Modal(document.getElementById('deleteModal'));
            deleteModal.show();
            
            document.getElementById('confirmDeleteBtn').onclick = function() {
                window.location.href = 'DeleteProductController?pid=' + pid;
            };
        }
    </script>
</body>
</html>
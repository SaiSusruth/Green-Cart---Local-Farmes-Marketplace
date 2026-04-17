<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.GreenCart.Model.InvManagementModel" %>
<%@ page import="java.util.List" %>
<%@ page import="com.GreenCart.DAO.FarmerDAO" %>
<%
    String userType = (String) session.getAttribute("userType");
    if (userType == null || !userType.equals("farmer")) {
        response.sendRedirect("login.jsp");
        return;
    }
    InvManagementModel product = (InvManagementModel) request.getAttribute("product");
    @SuppressWarnings("unchecked")
    List<String> categories = (List<String>) request.getAttribute("categories");
    
    if (product == null) {
        response.sendRedirect("InvManagementController");
        return;
    }
    
    // Get FarmerDAO instance for category operations
    FarmerDAO farmerDAO = new FarmerDAO();
%>
<!DOCTYPE html>
<html>
<head>
    <title>Update Product - GreenCart</title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    
    <!-- Bootstrap CSS + Google Fonts -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600;700&display=swap" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    
    <style>
        body {
            font-family: 'Poppins', sans-serif;
            background: linear-gradient(135deg, #f0fdf4 0%, #dcfce7 100%);
            min-height: 100vh;
            margin: 0;
            padding: 0;
        }
        
        .page-header {
            background: linear-gradient(135deg, #3ba55d 0%, #70d47b 100%);
            color: white;
            padding: 2rem 0;
            text-align: center;
            box-shadow: 0 4px 15px rgba(0,0,0,0.1);
        }
        
        .page-header h1 {
            font-weight: 700;
            margin-bottom: 0.5rem;
            font-size: 2.5rem;
        }
        
        .page-header p {
            font-size: 1.1rem;
            opacity: 0.9;
            margin: 0;
        }
        
        .form-container {
            max-width: 600px;
            margin: 2rem auto;
            padding: 0 1rem;
        }
        
        .form-card {
            background: white;
            border-radius: 20px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.1);
            padding: 2.5rem;
            border: none;
        }
        
        .form-card h2 {
            color: #2e7d32;
            font-weight: 600;
            text-align: center;
            margin-bottom: 2rem;
            font-size: 1.8rem;
        }
        
        .form-label {
            font-weight: 500;
            color: #374151;
            margin-bottom: 0.5rem;
        }
        
        .form-control, .form-select {
            border: 2px solid #e5e7eb;
            border-radius: 12px;
            padding: 0.75rem 1rem;
            font-size: 1rem;
            transition: all 0.3s ease;
        }
        
        .form-control:focus, .form-select:focus {
            border-color: #3ba55d;
            box-shadow: 0 0 0 0.2rem rgba(59, 165, 93, 0.25);
        }
        
        .form-control::placeholder {
            color: #9ca3af;
        }
        
        .btn-submit {
            background: linear-gradient(135deg, #3ba55d 0%, #70d47b 100%);
            border: none;
            border-radius: 12px;
            padding: 1rem 2rem;
            font-weight: 600;
            font-size: 1.1rem;
            color: white;
            width: 100%;
            transition: all 0.3s ease;
            margin-top: 1rem;
        }
        
        .btn-submit:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 25px rgba(59, 165, 93, 0.3);
            background: linear-gradient(135deg, #2e7d32 0%, #4caf50 100%);
        }
        
        .btn-back {
            background: #6b7280;
            border: none;
            border-radius: 12px;
            padding: 0.75rem 1.5rem;
            font-weight: 500;
            color: white;
            text-decoration: none;
            display: inline-block;
            transition: all 0.3s ease;
            margin-bottom: 1rem;
        }
        
        .btn-back:hover {
            background: #4b5563;
            color: white;
            transform: translateY(-1px);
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
        
        .form-group {
            margin-bottom: 1.5rem;
        }
        
        .input-group-text {
            background: #f9fafb;
            border: 2px solid #e5e7eb;
            border-right: none;
            color: #6b7280;
        }
        
        .input-group .form-control {
            border-left: none;
        }
        
        @media (max-width: 768px) {
            .form-container {
                margin: 1rem auto;
                padding: 0 0.5rem;
            }
            
            .form-card {
                padding: 1.5rem;
            }
            
            .page-header h1 {
                font-size: 2rem;
            }
        }
    </style>
</head>
<body>

    <!-- Page Header -->
    <div class="page-header">
        <div class="container">
            <h1><i class="fas fa-edit me-2"></i>Update Product</h1>
            <p>Modify your product details and inventory</p>
        </div>
    </div>

    <!-- Form Container -->
    <div class="form-container">
        <div class="form-card">
            <!-- Back Button -->
            <a href="InvManagementController" class="btn-back">
                <i class="fas fa-arrow-left me-2"></i>Back to Inventory
            </a>
            
            <h2><i class="fas fa-edit me-2"></i>Update Product Details</h2>
            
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

            <form action="UpdateProductController" method="post">
                <input type="hidden" name="pid" value="<%= product.getPid() %>">
                
                <div class="row">
                    <div class="col-md-6">
                        <div class="form-group">
                            <label for="productName" class="form-label">
                                <i class="fas fa-tag me-2"></i>Product Name
                            </label>
                            <input type="text" class="form-control" name="productName" id="productName" 
                                   required placeholder="e.g. Fresh Tomatoes" maxlength="50" 
                                   value="<%= product.getProdName() %>">
                        </div>
                    </div>
                    
                    <div class="col-md-6">
                        <div class="form-group">
                            <label for="category" class="form-label">
                                <i class="fas fa-layer-group me-2"></i>Category
                            </label>
                            <select class="form-select" name="category" id="category" required>
                                <option value="" disabled>Select Category</option>
                                <%
                                    if (categories != null && !categories.isEmpty()) {
                                        // Get the current product's category name
                                        String currentCategoryName = farmerDAO.getCategoryNameById(product.getCategoryId());
                                        if (currentCategoryName == null) {
                                            currentCategoryName = "Vegetables"; // Default fallback
                                        }
                                        
                                        for (String categoryName : categories) {
                                            // Check if this category matches the product's current category
                                            boolean isSelected = categoryName.equals(currentCategoryName);
                                %>
                                    <option value="<%= categoryName %>" <%= isSelected ? "selected" : "" %>><%= categoryName %></option>
                                <%
                                        }
                                    } else {
                                        // If no categories are available, show a default option
                                %>
                                    <option value="Vegetables" selected>Vegetables</option>
                                <%
                                    }
                                %>
                            </select>
                        </div>
                    </div>
                </div>
                
                <div class="row">
                    <div class="col-md-6">
                        <div class="form-group">
                            <label for="quantity" class="form-label">
                                <i class="fas fa-weight-hanging me-2"></i>Quantity (in kg)
                            </label>
                            <div class="input-group">
                                <input type="number" class="form-control" name="quantity" id="quantity" 
                                       required placeholder="e.g. 10" step="0.01" min="0.1" max="1000"
                                       value="<%= product.getQuantityAdded() %>">
                                <span class="input-group-text">kg</span>
                            </div>
                        </div>
                    </div>
                    
                    <div class="col-md-6">
                        <div class="form-group">
                            <label for="price" class="form-label">
                                <i class="fas fa-rupee-sign me-2"></i>Price per Kg (₹)
                            </label>
                            <div class="input-group">
                                <span class="input-group-text">₹</span>
                                <input type="number" class="form-control" name="price" id="price" 
                                       required placeholder="e.g. 25" step="0.01" min="0.1" max="10000"
                                       value="<%= product.getPrice() %>">
                            </div>
                        </div>
                    </div>
                </div>
                
                <button type="submit" class="btn-submit">
                    <i class="fas fa-save me-2"></i>Update Product
                </button>
            </form>
        </div>
    </div>

    <!-- Include Sticky Help Component -->
    <jsp:include page="sticky-help.jsp" />

    <!-- Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    
    <!-- Custom JS for form validation -->
    <script>
        // Form validation
        document.querySelector('form').addEventListener('submit', function(e) {
            const productName = document.getElementById('productName').value.trim();
            const quantity = document.getElementById('quantity').value;
            const price = document.getElementById('price').value;
            const category = document.getElementById('category').value;
            
            if (!productName || !quantity || !price || !category) {
                e.preventDefault();
                alert('Please fill in all required fields.');
                return false;
            }
            
            if (parseFloat(quantity) <= 0 || parseFloat(price) <= 0) {
                e.preventDefault();
                alert('Quantity and price must be greater than 0.');
                return false;
            }
        });
        
        // Auto-format price input
        document.getElementById('price').addEventListener('input', function(e) {
            let value = e.target.value;
            if (value && !isNaN(value)) {
                e.target.value = parseFloat(value).toFixed(2);
            }
        });
    </script>
</body>
</html> 
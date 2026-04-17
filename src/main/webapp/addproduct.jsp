<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.*" %>
<%@ page import="com.GreenCart.Utilities.ProductList" %>
<%
    // Check if user is logged in and is a farmer
    String username = (String) session.getAttribute("username");
    String userType = (String) session.getAttribute("userType");
    
    if (username == null || !"farmer".equals(userType)) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Add Product - GreenCart</title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    
    <!-- Bootstrap CSS + Google Fonts -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600;700&display=swap" rel="stylesheet">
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
            max-width: 700px;
            margin: 1rem auto;
            padding: 0 1rem;
        }
        
        .form-card {
            background: white;
            border-radius: 20px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.1);
            padding: 1.5rem;
            border: none;
        }
        
        .form-card h2 {
            color: #2e7d32;
            font-weight: 600;
            text-align: center;
            margin-bottom: 1rem;
            font-size: 1.8rem;
        }
        
        .form-group {
   			margin-bottom: 0.8rem;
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
            padding: 0.8rem;
            font-weight: 600;
            font-size: 1.1rem;
            color: white;
            width: 100%;
            margin-top: 0.8rem;
            transition: all 0.3s ease;
            box-shadow: 0 4px 15px rgba(59, 165, 93, 0.3);
        }
        
        .btn-submit:hover {
            transform: translateY(-2px);
            box-shadow: 0 6px 20px rgba(59, 165, 93, 0.4);
            color: white;
        }
        
        .input-group-text {
            background-color: #f8f9fa;
            border: 2px solid #e5e7eb;
            border-left: none;
            color: #6c757d;
        }
        
        .input-group .form-control {
            border-right: none;
        }
        
        .input-group .form-control:focus + .input-group-text {
            border-color: #3ba55d;
        }
        
        .info-box {
            background: linear-gradient(135deg, #e8f5e8 0%, #f0fdf4 100%);
            border: 2px solid #3ba55d;
            border-radius: 12px;
            padding: 1rem;
            margin-bottom: 1rem;
        }
        
        .info-box h4 {
            color: #2e7d32;
            font-weight: 600;
            margin-bottom: 0.5rem;
        }
        
        .info-box p {
            color: #374151;
            margin-bottom: 0;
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
                            <a class="nav-link active" href="AddProductController">Add Product</a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link" href="InvManagementController">Inventory</a>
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

    <!-- Form Container -->
    <div class="form-container">
        <div class="form-card">
            <h2><i class="fas fa-seedling me-2"></i>Product Details</h2>
            
            <!-- Info Box -->
            <div class="info-box">
                <h4><i class="fas fa-info-circle me-2"></i>Product Selection</h4>
                <p>Select a category first, then choose from our predefined list of products. This ensures consistent naming and better organization.</p>
            </div>

            <form action="AddProductController" method="post">
                <div class="row">
                    <div class="col-md-6">
                        <div class="form-group">
                            <label for="category" class="form-label">
                                <i class="fas fa-layer-group me-2"></i>Category
                            </label>
                            <select class="form-select" name="category" id="category" required onchange="loadProducts()">
                                <option value="" disabled selected>Select Category</option>
                                <%
                                    List<String> categories = ProductList.getAllCategories();
                                    if (categories != null && !categories.isEmpty()) {
                                        for (String category : categories) {
                                %>
                                    <option value="<%= category %>"><%= category %></option>
                                <%
                                        }
                                    }
                                %>
                            </select>
                        </div>
                    </div>
                    
                    <div class="col-md-6">
                        <div class="form-group">
                            <label for="productName" class="form-label">
                                <i class="fas fa-tag me-2"></i>Product Name
                            </label>
                            <select class="form-select" name="productName" id="productName" required disabled>
                                <option value="" disabled selected>Select Category First</option>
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
                                       required placeholder="e.g. 10" step="0.01" min="0.1" max="1000">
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
                                       required placeholder="e.g. 25" step="0.01" min="0.1" max="10000">
                            </div>
                        </div>
                    </div>
                </div>
                
                <div class="form-group">
                    <label for="description" class="form-label">
                        <i class="fas fa-align-left me-2"></i>Description (Optional)
                    </label>
                    <textarea class="form-control" name="description" id="description" 
                              rows="3" placeholder="Describe your product (e.g., Fresh organic tomatoes, pesticide-free, harvested today)"></textarea>
                </div>
                
                <button type="submit" class="btn-submit">
                    <i class="fas fa-plus me-2"></i>Add Product to Inventory
                </button>
            </form>
        </div>
    </div>

    <!-- Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    
    <!-- Custom JS for dynamic product loading -->
    <script>
        // Predefined products by category
        const productsByCategory = {
            <%
                for (String category : ProductList.getAllCategories()) {
                    List<String> products = ProductList.getProductsByCategory(category);
                    out.print("'" + category + "': [");
                    for (int i = 0; i < products.size(); i++) {
                        out.print("'" + products.get(i) + "'");
                        if (i < products.size() - 1) out.print(", ");
                    }
                    out.print("],");
                }
            %>
        };
        
        function loadProducts() {
            const categorySelect = document.getElementById('category');
            const productSelect = document.getElementById('productName');
            const selectedCategory = categorySelect.value;
            
            // Clear existing options
            productSelect.innerHTML = '<option value="" disabled selected>Select Product</option>';
            
            if (selectedCategory && productsByCategory[selectedCategory]) {
                const products = productsByCategory[selectedCategory];
                products.sort(); // Sort alphabetically
                
                products.forEach(product => {
                    const option = document.createElement('option');
                    option.value = product;
                    option.textContent = product;
                    productSelect.appendChild(option);
                });
                
                productSelect.disabled = false;
            } else {
                productSelect.disabled = true;
            }
        }
        
        // Form validation
        document.querySelector('form').addEventListener('submit', function(e) {
            const productName = document.getElementById('productName').value.trim();
            const quantity = document.getElementById('quantity').value;
            const price = document.getElementById('price').value;
            const category = document.getElementById('category').value;
            
            if (!productName || !quantity || !price || !category) {
                e.preventDefault();
                alert('Please fill in all required fields.');
                return;
            }
            
            if (parseFloat(quantity) <= 0) {
                e.preventDefault();
                alert('Quantity must be greater than 0.');
                return;
            }
            
            if (parseFloat(price) <= 0) {
                e.preventDefault();
                alert('Price must be greater than 0.');
                return;
            }
        });
    </script>
</body>
</html>
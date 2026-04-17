<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.GreenCart.Model.AddressModel" %>
<%@ page import="com.GreenCart.DAO.CustomerDAO" %>
<%
    // Check if user is logged in and is a customer
    String username = (String) session.getAttribute("username");
    String userType = (String) session.getAttribute("userType");
    
    if (username == null || !"customer".equals(userType)) {
        response.sendRedirect("login.jsp");
        return;
    }
    
    // Get customer address
    CustomerDAO customerDAO = new CustomerDAO();
    int customerId = customerDAO.getCustomerId(username);
    AddressModel customerAddress = null;
    boolean hasAddress = false;
    
    if (customerId != -1) {
        hasAddress = customerDAO.hasValidAddress(customerId);
        if (hasAddress) {
            customerAddress = customerDAO.getCustomerAddress(customerId);
        }
    }
    
    // Get cart items from session or request
    String[] productIds = request.getParameterValues("productId");
    String[] quantities = request.getParameterValues("quantity");
    String[] prices = request.getParameterValues("price");
    String[] farmerNames = request.getParameterValues("farmerName");
    String[] productNames = request.getParameterValues("productName");
    
    if (productIds == null || productIds.length == 0) {
        response.sendRedirect("cart.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Checkout - GreenCart</title>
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

        .nav-link {
            color: rgba(255, 255, 255, 0.9) !important;
            font-weight: 500;
            transition: all 0.3s ease;
            padding: 0.5rem 1rem !important;
            border-radius: 6px;
            margin: 0 0.2rem;
        }

        .nav-link:hover, .nav-link.active {
            color: white !important;
            background-color: rgba(255, 255, 255, 0.1);
            transform: translateY(-1px);
        }

        .checkout-container {
            max-width: 1200px;
            margin: 2rem auto;
            padding: 0 20px;
        }

        .checkout-card {
            background: white;
            border-radius: 12px;
            box-shadow: 0 4px 20px rgba(0, 0, 0, 0.08);
            margin-bottom: 2rem;
            overflow: hidden;
        }

        .checkout-header {
            background: linear-gradient(135deg, #2e7d32 0%, #388e3c 100%);
            color: white;
            padding: 1.5rem;
            text-align: center;
        }

        .checkout-body {
            padding: 2rem;
        }

        .address-section {
            border: 2px dashed #e0e0e0;
            border-radius: 8px;
            padding: 1.5rem;
            margin-bottom: 2rem;
            background-color: #fafafa;
        }

        .address-form {
            display: none;
        }

        .address-form.show {
            display: block;
        }

        .order-summary {
            background-color: #f8f9fa;
            border-radius: 8px;
            padding: 1.5rem;
        }

        .btn-edit-address {
            background-color: #ffc107;
            border-color: #ffc107;
            color: #212529;
        }

        .btn-edit-address:hover {
            background-color: #e0a800;
            border-color: #d39e00;
            color: #212529;
        }

        .alert {
            border-radius: 8px;
            border: none;
        }

        .form-control:focus {
            border-color: #2e7d32;
            box-shadow: 0 0 0 0.2rem rgba(46, 125, 50, 0.25);
        }

        .btn-success {
            background-color: #2e7d32;
            border-color: #2e7d32;
        }

        .btn-success:hover {
            background-color: #1e5c1e;
            border-color: #1e5c1e;
        }
        
        .form-control.is-invalid {
            border-color: #dc3545;
            box-shadow: 0 0 0 0.2rem rgba(220, 53, 69, 0.25);
        }
        
        .form-control.is-invalid:focus {
            border-color: #dc3545;
            box-shadow: 0 0 0 0.2rem rgba(220, 53, 69, 0.25);
        }
        
        .btn-danger {
            background-color: #dc3545;
            border-color: #dc3545;
        }
        
        .btn-danger:hover {
            background-color: #c82333;
            border-color: #bd2130;
        }
    </style>
</head>
<body>
    <!-- Navigation -->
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
                        <a class="nav-link" href="ProductController">Home</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="orders.jsp">Orders</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="cart.jsp">Cart</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="logout.jsp">Logout</a>
                    </li>
                </ul>
            </div>
        </div>
    </nav>

    <!-- Checkout Container -->
    <div class="checkout-container">
        <h2 class="text-center mb-4">
            <i class="fas fa-credit-card me-2 text-success"></i>Checkout
        </h2>

        <!-- Success/Error Messages -->
        <% if (request.getAttribute("success") != null) { %>
            <div class="alert alert-success alert-dismissible fade show" role="alert">
                <i class="fas fa-check-circle me-2"></i>
                <%= request.getAttribute("success") %>
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
        <% } %>
        
        <% if (request.getAttribute("error") != null) { %>
            <div class="alert alert-danger alert-dismissible fade show" role="alert">
                <i class="fas fa-exclamation-circle me-2"></i>
                <%= request.getAttribute("error") %>
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
        <% } %>

        <!-- Address Section -->
        <div class="checkout-card">
            <div class="checkout-header">
                <h4 class="mb-0">
                    <i class="fas fa-map-marker-alt me-2"></i>Delivery Address
                </h4>
            </div>
            <div class="checkout-body">
                <% if (hasAddress && customerAddress != null) { %>
                    <!-- Display existing address -->
                    <div class="address-section">
                        <div class="row align-items-center">
                            <div class="col-md-8">
                                <h6 class="text-success mb-2">
                                    <i class="fas fa-check-circle me-2"></i>Current Address
                                </h6>
                                <p class="mb-0">
                                    <strong><%= customerAddress.getFullAddress() %></strong>
                                </p>
                            </div>
                            <div class="col-md-4 text-end">
                                <button type="button" class="btn btn-edit-address me-2" onclick="showAddressForm()">
                                    <i class="fas fa-edit me-2"></i>Edit Address
                                </button>
                                <button type="button" class="btn btn-danger btn-sm" onclick="deleteAddress()">
                                    <i class="fas fa-trash me-2"></i>Delete
                                </button>
                            </div>
                        </div>
                    </div>
                <% } else { %>
                    <!-- No address found -->
                    <div class="address-section">
                        <div class="text-center">
                            <i class="fas fa-map-marker-alt fa-3x text-muted mb-3"></i>
                            <h5 class="text-muted">No delivery address found</h5>
                            <p class="text-muted">Please add your delivery address to continue with checkout.</p>
                            <button type="button" class="btn btn-success" onclick="showAddressForm()">
                                <i class="fas fa-plus me-2"></i>Add Address
                            </button>
                        </div>
                    </div>
                <% } %>

                <!-- Address Form (Hidden by default) -->
                <div class="address-form" id="addressForm">
                    <h6 class="text-success mb-3">
                        <i class="fas fa-edit me-2"></i>
                        <%= hasAddress ? "Edit" : "Add" %> Delivery Address
                    </h6>
                    <form action="address" method="post" id="addressFormElement">
                        <input type="hidden" name="action" value="<%= hasAddress ? "update" : "add" %>">
                        <div class="row">
                            <div class="col-md-12 mb-3">
                                <label for="streetAddress" class="form-label">Street Address *</label>
                                <input type="text" class="form-control" id="streetAddress" name="streetAddress" 
                                       value="<%= customerAddress != null ? customerAddress.getStreetAddress() : "" %>" 
                                       required>
                            </div>
                        </div>
                        <div class="row">
                            <div class="col-md-4 mb-3">
                                <label for="city" class="form-label">City *</label>
                                <input type="text" class="form-control" id="city" name="city" 
                                       value="<%= customerAddress != null ? customerAddress.getCity() : "" %>" 
                                       required>
                            </div>
                            <div class="col-md-4 mb-3">
                                <label for="state" class="form-label">State *</label>
                                <input type="text" class="form-control" id="state" name="state" 
                                       value="<%= customerAddress != null ? customerAddress.getState() : "" %>" 
                                       required>
                            </div>
                            <div class="col-md-4 mb-3">
                                <label for="postalCode" class="form-label">Postal Code *</label>
                                <input type="text" class="form-control" id="postalCode" name="postalCode" 
                                       value="<%= customerAddress != null ? customerAddress.getPostalCode() : "" %>" 
                                       required>
                            </div>
                        </div>
                        <div class="row">
                            <div class="col-md-6 mb-3">
                                <label for="country" class="form-label">Country *</label>
                                <input type="text" class="form-control" id="country" name="country" 
                                       value="<%= customerAddress != null ? customerAddress.getCountry() : "India" %>" 
                                       required>
                            </div>
                        </div>
                        <div class="d-flex justify-content-between">
                            <button type="button" class="btn btn-secondary" onclick="hideAddressForm()">
                                <i class="fas fa-times me-2"></i>Cancel
                            </button>
                            <button type="submit" class="btn btn-success">
                                <i class="fas fa-save me-2"></i>Save Address
                            </button>
                        </div>
                    </form>
                </div>
            </div>
        </div>

        <!-- Order Summary -->
        <div class="checkout-card">
            <div class="checkout-header">
                <h4 class="mb-0">
                    <i class="fas fa-shopping-cart me-2"></i>Order Summary
                </h4>
            </div>
            <div class="checkout-body">
                <div class="order-summary">
                    <div class="table-responsive">
                        <table class="table">
                            <thead class="table-light">
                                <tr>
                                    <th>Item</th>
                                    <th>Qty</th>
                                    <th>Price</th>
                                    <th>Total</th>
                                </tr>
                            </thead>
                            <tbody>
                                <% 
                                double totalAmount = 0.0;
                                for (int i = 0; i < productIds.length; i++) { 
                                    int quantity = Integer.parseInt(quantities[i]);
                                    double price = Double.parseDouble(prices[i]);
                                    double itemTotal = price * quantity;
                                    totalAmount += itemTotal;
                                %>
                                    <tr>
                                        <td><strong><%= productNames[i] %></strong></td>
                                        <td><span class="badge bg-primary"><%= quantity %></span></td>
                                        <td>₹<%= String.format("%.2f", price) %></td>
                                        <td><strong>₹<%= String.format("%.2f", itemTotal) %></strong></td>
                                    </tr>
                                <% } %>
                            </tbody>
                            <tfoot class="table-light">
                                <tr>
                                    <th colspan="3" class="text-end">Total Amount:</th>
                                    <th class="text-success">₹<%= String.format("%.2f", totalAmount) %></th>
                                </tr>
                            </tfoot>
                        </table>
                    </div>
                </div>
            </div>
        </div>

        <!-- Payment and Checkout -->
        <div class="checkout-card">
            <div class="checkout-header">
                <h4 class="mb-0">
                    <i class="fas fa-credit-card me-2"></i>Payment &amp; Checkout
                </h4>
            </div>
            <div class="checkout-body">
                <form action="checkout" method="post" id="checkoutForm">
                    <!-- Payment Mode Selection -->
                    <div class="mb-4">
                        <h6 class="text-success mb-3">
                            <i class="fas fa-money-bill-wave me-2"></i>Payment Mode
                        </h6>
                        <div class="form-check">
                            <input class="form-check-input" type="radio" name="paymentMode" id="codPayment" value="COD" checked>
                            <label class="form-check-label" for="codPayment">
                                <i class="fas fa-money-bill-wave me-2 text-success"></i>
                                <strong>Cash on Delivery (COD)</strong>
                                <small class="text-muted d-block">Pay when you receive your order</small>
                            </label>
                        </div>
                    </div>
                    
                    <!-- Hidden inputs for form submission -->
                    <% for (int i = 0; i < productIds.length; i++) { %>
                        <input type="hidden" name="productId" value="<%= productIds[i] %>">
                        <input type="hidden" name="quantity" value="<%= quantities[i] %>">
                        <input type="hidden" name="price" value="<%= prices[i] %>">
                        <input type="hidden" name="farmerName" value="<%= farmerNames[i] %>">
                        <input type="hidden" name="productName" value="<%= productNames[i] %>">
                    <% } %>
                    
                    <div class="d-flex justify-content-between">
                        <a href="cart.jsp" class="btn btn-secondary">
                            <i class="fas fa-arrow-left me-2"></i>Back to Cart
                        </a>
                        <button type="submit" class="btn btn-success btn-lg" id="placeOrderBtn" 
                                <%= !hasAddress ? "disabled" : "" %>>
                            <i class="fas fa-check me-2"></i>Place Order
                        </button>
                    </div>
                </form>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        function showAddressForm() {
            document.getElementById('addressForm').classList.add('show');
        }
        
        function hideAddressForm() {
            document.getElementById('addressForm').classList.remove('show');
        }
        
        function deleteAddress() {
            if (confirm('Are you sure you want to delete your delivery address? This will prevent you from placing orders until you add a new address.')) {
                // Create a form to submit the delete action
                const form = document.createElement('form');
                form.method = 'POST';
                form.action = 'address';
                
                const actionInput = document.createElement('input');
                actionInput.type = 'hidden';
                actionInput.name = 'action';
                actionInput.value = 'delete';
                
                form.appendChild(actionInput);
                document.body.appendChild(form);
                form.submit();
            }
        }
        
        // Form validation
        document.getElementById('addressFormElement').addEventListener('submit', function(e) {
            const requiredFields = ['streetAddress', 'city', 'state', 'postalCode', 'country'];
            let isValid = true;
            
            // Clear previous validation errors
            requiredFields.forEach(field => {
                const input = document.getElementById(field);
                input.classList.remove('is-invalid');
            });
            
            // Validate required fields
            requiredFields.forEach(field => {
                const input = document.getElementById(field);
                if (!input.value.trim()) {
                    input.classList.add('is-invalid');
                    isValid = false;
                }
            });
            
            // Validate postal code format
            const postalCode = document.getElementById('postalCode');
            if (postalCode.value.trim() && !postalCode.value.trim().match(/^\d{6}$/)) {
                postalCode.classList.add('is-invalid');
                isValid = false;
                alert('Postal code must be 6 digits.');
            }
            
            if (!isValid) {
                e.preventDefault();
                alert('Please fill in all required fields correctly.');
            }
        });
        
        // Enable/disable place order button based on address availability
        <% if (!hasAddress) { %>
            document.getElementById('placeOrderBtn').disabled = true;
            document.getElementById('placeOrderBtn').title = 'Please add a delivery address first';
        <% } %>
        
        // Real-time validation feedback
        document.querySelectorAll('#addressFormElement input').forEach(input => {
            input.addEventListener('blur', function() {
                if (this.value.trim() === '') {
                    this.classList.add('is-invalid');
                } else {
                    this.classList.remove('is-invalid');
                }
            });
            
            input.addEventListener('input', function() {
                if (this.value.trim() !== '') {
                    this.classList.remove('is-invalid');
                }
            });
        });
    </script>
</body>
</html>

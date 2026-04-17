<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.GreenCart.Model.ProductModel" %>
<%@ page import="java.util.List" %>
<%@ page import="java.util.Map" %>
<%
    // Check if user is logged in and is a customer
    String username = (String) session.getAttribute("username");
    String userType = (String) session.getAttribute("userType");
    
    if (username == null || !"customer".equals(userType)) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Products - GreenCart</title>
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

        /* Simple Cart Badge Styling */
        #cartBadge {
            background: #f44336 !important;
            border: 2px solid white;
            font-size: 0.7rem;
            font-weight: 600;
            padding: 0.25rem 0.5rem;
            min-width: 20px;
            height: 20px;
            display: flex;
            align-items: center;
            justify-content: center;
            box-shadow: 0 2px 4px rgba(0, 0, 0, 0.2);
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
        }
        
        .product-card {
            border: none;
            border-radius: 8px;
            box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
            background-color: white;
            height: 100%;
            cursor: pointer;
        }
        
        .product-card:hover {
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.15);
        }
        
        .product-image {
            height: 200px;
            object-fit: cover;
            border-radius: 8px 8px 0 0;
            width: 100%;
        }
        
        .card-body {
            padding: 1.5rem;
        }
        
        .product-title {
            color: #2e7d32;
            font-weight: 600;
            margin-bottom: 0.5rem;
            font-size: 1.1rem;
        }
        
        .product-price {
            font-size: 1.25rem;
            font-weight: bold;
            color: #2e7d32;
        }
        
        .product-category {
            background-color: #e8f5e8;
            color: #2e7d32;
            padding: 0.25rem 0.75rem;
            border-radius: 20px;
            font-size: 0.875rem;
            font-weight: 500;
        }
        
        .no-products {
            text-align: center;
            padding: 4rem 2rem;
            color: #6c757d;
        }
        
        .farmer-count {
            background-color: #e3f2fd;
            color: #1976d2;
            padding: 0.25rem 0.5rem;
            border-radius: 10px;
            font-size: 0.75rem;
            font-weight: 500;
        }
        
        .product-subtitle {
            color: #666;
            font-size: 0.875rem;
            font-style: italic;
            margin-bottom: 0.5rem;
        }
        
        /* Modal Styles */
        .modal-header {
            background: linear-gradient(135deg, #1e5c1e 0%, #2e7d32 50%, #388e3c 100%);
            color: white;
        }
        
        .farmer-card {
            border: 1px solid #e0e0e0;
            border-radius: 10px;
            padding: 1rem;
            margin-bottom: 1rem;
            transition: all 0.2s ease;
        }
        
        .farmer-card:hover {
            box-shadow: 0 4px 8px rgba(0,0,0,0.1);
            border-color: #2e7d32;
        }
        
        .best-price {
            background-color: #d4edda;
            border-color: #c3e6cb;
        }
        
        .best-price .price-badge {
            background-color: #28a745;
            color: white;
        }
        
        .price-badge {
            background-color: #6c757d;
            color: white;
            padding: 0.25rem 0.5rem;
            border-radius: 5px;
            font-size: 0.8rem;
            font-weight: 500;
        }
        
        .quantity-badge {
            background-color: #ffc107;
            color: #212529;
            padding: 0.25rem 0.5rem;
            border-radius: 5px;
            font-size: 0.8rem;
            font-weight: 500;
        }
        
        .farmer-name {
            font-weight: 600;
            color: #2e7d32;
            margin-bottom: 0.5rem;
        }
        
        .product-description {
            color: #666;
            font-size: 0.9rem;
            margin-bottom: 0.5rem;
        }
        
        .btn-add-to-cart {
            background-color: #2e7d32;
            border-color: #2e7d32;
            border-radius: 25px;
            padding: 0.5rem 1.5rem;
            font-weight: 500;
        }
        
        .btn-add-to-cart:hover {
            background-color: #1b5e20;
            border-color: #1b5e20;
        }
        
        .search-section {
            background: white;
            border-radius: 15px;
            padding: 1.5rem;
            margin-bottom: 2rem;
            box-shadow: 0 2px 4px rgba(0,0,0,0.1);
        }
        
        .price-section {
            text-align: center;
        }
        
        .stock-section {
            text-align: center;
        }
        
        .stock-status {
            font-size: 0.8rem;
            font-weight: 500;
            margin-top: 0.25rem;
        }
        
        .farmer-name i {
            color: #2e7d32;
        }
        
        .product-description i {
            color: #2e7d32;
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
                        <a class="nav-link active" href="ProductController">
                            Home
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="orders.jsp">
                            Orders
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link position-relative" href="cart.jsp">
                            Cart
                            <span id="cartBadge" class="position-absolute top-0 start-100 translate-middle badge rounded-pill" style="display: none;">
                                0
                            </span>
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

    <!-- Search Section -->
    <div class="container mt-4">
        <div class="search-section mb-4">
            <div class="row">
                <div class="col-md-6">
                    <div class="input-group">
                        <span class="input-group-text"><i class="fas fa-search"></i></span>
                        <input type="text" class="form-control" id="searchInput" placeholder="Search products...">
                    </div>
                </div>
                <div class="col-md-3">
                    <select class="form-select" id="categoryFilter">
                        <option value="">All Categories</option>
                        <option value="Vegetables">Vegetables</option>
                        <option value="Fruits">Fruits</option>
                        <option value="Grains">Grains</option>
                        <option value="Dairy">Dairy</option>
                    </select>
                </div>
                <div class="col-md-3">
                    <select class="form-select" id="sortFilter">
                        <option value="name">Sort by Name</option>
                        <option value="price-low">Price: Low to High</option>
                        <option value="price-high">Price: High to Low</option>
                        <option value="farmers">Most Farmers</option>
                    </select>
                </div>
            </div>
        </div>
    </div>

    <!-- Products Section -->
    <div class="container">
        <%
            @SuppressWarnings("unchecked")
            Map<String, List<ProductModel>> groupedProducts = (Map<String, List<ProductModel>>) request.getAttribute("groupedProducts");
            
            if (groupedProducts != null && !groupedProducts.isEmpty()) {
        %>
        
        <div class="row" id="productsContainer">
            <% for (Map.Entry<String, List<ProductModel>> entry : groupedProducts.entrySet()) { 
                String productName = entry.getKey();
                List<ProductModel> products = entry.getValue();
                boolean hasMultipleFarmers = products.size() > 1;
                
                // Calculate average price and get min price
                double totalPrice = 0;
                double minPrice = Double.MAX_VALUE;
                for (ProductModel p : products) {
                    totalPrice += p.getPrice();
                    if (p.getPrice() < minPrice) minPrice = p.getPrice();
                }
                double avgPrice = totalPrice / products.size();
                
                // Get the first product for display info
                ProductModel firstProduct = products.get(0);
            %>
            
            <div class="col-lg-3 col-md-6 mb-4 product-item" 
                 data-name="<%= productName.toLowerCase() %>" 
                 data-category="<%= firstProduct.getCategory() != null ? firstProduct.getCategory().toLowerCase() : "" %>"
                 data-price="<%= minPrice %>"
                 data-farmers="<%= products.size() %>">
                <div class="card product-card" onclick="showProductDetails('<%= productName %>', <%= products.size() %>, <%= minPrice %>, <%= avgPrice %>)">
                    <img src="images/<%= productName.toLowerCase().replaceAll("\\s+", "") %>.jpg" 
                         class="product-image" 
                         alt="<%= productName %>"
                         onerror="this.src='images/default-product.jpg'">
                    <div class="card-body d-flex flex-column">
                        <h5 class="product-title text-center"><%= productName %></h5>
                    </div>
                </div>
            </div>
            
            <% } %>
        </div>
        
        <% } else { %>
        <div class="no-products">
            <i class="fas fa-seedling" style="font-size: 4rem; color: #2e7d32; margin-bottom: 1rem;"></i>
            <h4>No Products Available</h4>
            <p>Currently, there are no products available. Please check back later!</p>
        </div>
        <% } %>
    </div>

    <!-- Product Details Modal -->
    <div class="modal fade" id="productModal" tabindex="-1" aria-labelledby="productModalLabel" aria-hidden="true">
        <div class="modal-dialog modal-lg">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title" id="productModalLabel">
                        <i class="fas fa-seedling me-2"></i>
                        <span id="modalProductName"></span>
                    </h5>
                    <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body">
                    <div class="row mb-3">
                        <div class="col-md-6">
                            <strong>Available from:</strong> <span id="modalFarmerCount"></span> farmers
                        </div>
                        <div class="col-md-6">
                            <strong>Starting from:</strong> ₹<span id="modalMinPrice"></span>
                        </div>
                    </div>
                    <div id="modalFarmersList">
                        <!-- Farmers will be populated here -->
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    
    <script>
        // Store products data for modal
        const productsData = {};
        
        // Initialize products data from server
        <% if (groupedProducts != null) { %>
            <% for (Map.Entry<String, List<ProductModel>> entry : groupedProducts.entrySet()) { %>
                productsData['<%= entry.getKey() %>'] = [
                    <% for (ProductModel product : entry.getValue()) { %>
                    {
                        productId: <%= product.getProductId() %>,
                        farmerName: '<%= product.getFarmerName() != null ? product.getFarmerName().replace("'", "\\'") : "Farmer" %>',
                        price: <%= product.getPrice() %>,
                        quantity: <%= product.getQuantity() %>,
                        description: '<%= product.getDescription() != null ? product.getDescription().replace("'", "\\'").replace("\n", " ").replace("\r", " ") : "Fresh from the farm" %>'
                    },
                    <% } %>
                ];
            <% } %>
        <% } %>

        function showProductDetails(productName, farmerCount, minPrice, avgPrice) {
            const modal = new bootstrap.Modal(document.getElementById('productModal'));
            const products = productsData[productName];
            
            if (!products || products.length === 0) {
                alert('Product data not found for: ' + productName);
                return;
            }
            
            // Update modal header with the actual data
            document.getElementById('modalProductName').textContent = productName;
            document.getElementById('modalFarmerCount').textContent = products.length;
            document.getElementById('modalMinPrice').textContent = minPrice.toFixed(2);
            
            // Find the minimum price for highlighting
            const minPriceValue = Math.min(...products.map(p => p.price || 0));
            
            // Generate farmers list with enhanced details
            let farmersHtml = '';
            products.forEach(product => {
                const isBestPrice = (product.price || 0) === minPriceValue;
                const stockStatus = (product.quantity || 0) > 0 ? 'In Stock' : 'Out of Stock';
                const stockClass = (product.quantity || 0) > 0 ? 'text-success' : 'text-danger';
                const farmerName = product.farmerName || 'Unknown Farmer';
                const price = product.price || 0;
                const quantity = product.quantity || 0;
                const description = product.description || 'No description available';
                
                farmersHtml += '<div class="farmer-card ' + (isBestPrice ? 'best-price' : '') + '">';
                farmersHtml += '<div class="row align-items-center">';
                farmersHtml += '<div class="col-md-3">';
                farmersHtml += '<div class="farmer-name">';
                farmersHtml += '<i class="fas fa-user-tie me-2"></i>' + farmerName;
                farmersHtml += '</div>';
                farmersHtml += (isBestPrice ? '<span class="badge bg-success"><i class="fas fa-star me-1"></i>Best Price</span>' : '');
                farmersHtml += '</div>';
                farmersHtml += '<div class="col-md-2">';
                farmersHtml += '<div class="price-section">';
                farmersHtml += '<div class="price-badge">₹' + price.toFixed(2) + '</div>';
                farmersHtml += '<small class="text-muted">per unit</small>';
                farmersHtml += '</div>';
                farmersHtml += '</div>';
                farmersHtml += '<div class="col-md-2">';
                farmersHtml += '<div class="stock-section">';
                farmersHtml += '<span class="quantity-badge">' + quantity + ' units</span>';
                farmersHtml += '<div class="stock-status ' + stockClass + '">';
                farmersHtml += '<i class="fas ' + (quantity > 0 ? 'fa-check-circle' : 'fa-times-circle') + ' me-1"></i>';
                farmersHtml += stockStatus;
                farmersHtml += '</div>';
                farmersHtml += '</div>';
                farmersHtml += '</div>';
                farmersHtml += '<div class="col-md-3">';
                farmersHtml += '<div class="quantity-selector">';
                farmersHtml += '<label for="quantity-' + (product.productId || 0) + '" class="form-label">Quantity:</label>';
                farmersHtml += '<div class="input-group">';
                farmersHtml += '<button class="btn btn-outline-secondary btn-sm" type="button" onclick="updateQuantity(' + (product.productId || 0) + ', -1)">-</button>';
                farmersHtml += '<input type="number" class="form-control form-control-sm text-center" id="quantity-' + (product.productId || 0) + '" value="1" min="1" max="' + quantity + '" style="max-width: 60px;">';
                farmersHtml += '<button class="btn btn-outline-secondary btn-sm" type="button" onclick="updateQuantity(' + (product.productId || 0) + ', 1)">+</button>';
                farmersHtml += '</div>';
                farmersHtml += '</div>';
                farmersHtml += '</div>';
                farmersHtml += '<div class="col-md-2">';
                farmersHtml += '<button class="btn btn-success btn-sm btn-add-to-cart" onclick="addToCart(' + (product.productId || 0) + ', \'' + productName + '\', ' + price + ', \'' + farmerName + '\', ' + (product.productId || 0) + ')"' + (quantity <= 0 ? ' disabled' : '') + '>';
                farmersHtml += '<i class="fas fa-shopping-cart me-1"></i>';
                farmersHtml += (quantity > 0 ? 'Add to Cart' : 'Out of Stock');
                farmersHtml += '</button>';
                farmersHtml += '</div>';
                farmersHtml += '</div>';
                farmersHtml += '</div>';
            });
            
            document.getElementById('modalFarmersList').innerHTML = farmersHtml;
            modal.show();
        }

        // Cart functionality
        let cart = JSON.parse(localStorage.getItem('cart')) || [];

        function updateQuantity(productId, change) {
            const input = document.getElementById('quantity-' + productId);
            if (input) {
                let currentValue = parseInt(input.value) || 1;
                let newValue = currentValue + change;
                
                // Ensure value is within bounds (1 to max available)
                const maxValue = parseInt(input.max) || 999;
                newValue = Math.max(1, Math.min(newValue, maxValue));
                
                input.value = newValue;
            }
        }

        function addToCart(productId, productName, price, farmerName, quantityInputId) {
            const quantityInput = document.getElementById('quantity-' + (quantityInputId || productId));
            const quantity = quantityInput ? parseInt(quantityInput.value) || 1 : 1;
            
            // Debug: Log cart before adding item
            console.log('Cart before adding item:', cart);
            
            // Check if item already exists in cart
            const existingItemIndex = cart.findIndex(item => 
                item.productId === productId && item.farmerName === farmerName
            );
            
            if (existingItemIndex !== -1) {
                // Update quantity of existing item
                cart[existingItemIndex].quantity += quantity;
                console.log('Updated existing item in cart');
                showNotification('Updated quantity for ' + productName + ' in cart!', 'success');
            } else {
                // Add new item to cart
                const cartItem = {
                    productId: productId,
                    productName: productName,
                    price: price,
                    farmerName: farmerName,
                    quantity: quantity,
                    totalPrice: price * quantity
                };
                cart.push(cartItem);
                console.log('Added new item to cart:', cartItem);
                showNotification('Added ' + quantity + ' item(s) of ' + productName + ' to cart!', 'success');
            }
            
            // Save cart to localStorage
            localStorage.setItem('cart', JSON.stringify(cart));
            console.log('Cart saved to localStorage:', cart);
            updateCartCount();
            
            // Close modal if it's open
            const modal = bootstrap.Modal.getInstance(document.getElementById('productModal'));
            if (modal) {
                modal.hide();
            }
        }

        function updateCartCount() {
            const cartCount = cart.reduce((total, item) => total + item.quantity, 0);
            const cartBadge = document.getElementById('cartBadge');
            if (cartBadge) {
                cartBadge.textContent = cartCount;
                cartBadge.style.display = cartCount > 0 ? 'inline' : 'none';
            }
        }

        function showNotification(message, type = 'info') {
            // Create notification element
            const notification = document.createElement('div');
            notification.className = 'alert alert-' + type + ' alert-dismissible fade show position-fixed';
            notification.style.cssText = 'top: 20px; right: 20px; z-index: 9999; min-width: 300px;';
            notification.innerHTML = 
                message +
                '<button type="button" class="btn-close" data-bs-dismiss="alert"></button>';
            
            document.body.appendChild(notification);
            
            // Auto remove after 3 seconds
            setTimeout(() => {
                if (notification.parentNode) {
                    notification.remove();
                }
            }, 3000);
        }

        // Initialize cart count on page load
        document.addEventListener('DOMContentLoaded', function() {
            updateCartCount();
        });

        // Search and filter functionality
        document.addEventListener('DOMContentLoaded', function() {
            const searchInput = document.getElementById('searchInput');
            const categoryFilter = document.getElementById('categoryFilter');
            const sortFilter = document.getElementById('sortFilter');
            
            if (searchInput) searchInput.addEventListener('input', filterProducts);
            if (categoryFilter) categoryFilter.addEventListener('change', filterProducts);
            if (sortFilter) sortFilter.addEventListener('change', filterProducts);
        });

        function filterProducts() {
            const searchTerm = document.getElementById('searchInput').value.toLowerCase();
            const categoryFilter = document.getElementById('categoryFilter').value.toLowerCase();
            const sortFilter = document.getElementById('sortFilter').value;
            
            const products = document.querySelectorAll('.product-item');
            const productsArray = Array.from(products);
            
            // Filter products
            productsArray.forEach(product => {
                const name = product.dataset.name;
                const category = product.dataset.category;
                const price = parseFloat(product.dataset.price);
                const farmers = parseInt(product.dataset.farmers);
                
                const matchesSearch = name.includes(searchTerm);
                const matchesCategory = categoryFilter === '' || category === categoryFilter;
                
                if (matchesSearch && matchesCategory) {
                    product.style.display = 'block';
                } else {
                    product.style.display = 'none';
                }
            });
            
            // Sort products
            const visibleProducts = productsArray.filter(p => p.style.display !== 'none');
            visibleProducts.sort((a, b) => {
                switch(sortFilter) {
                    case 'price-low':
                        return parseFloat(a.dataset.price) - parseFloat(b.dataset.price);
                    case 'price-high':
                        return parseFloat(b.dataset.price) - parseFloat(a.dataset.price);
                    case 'farmers':
                        return parseInt(b.dataset.farmers) - parseInt(a.dataset.farmers);
                    default:
                        return a.dataset.name.localeCompare(b.dataset.name);
                }
            });
            
            // Reorder in DOM
            const container = document.getElementById('productsContainer');
            if (container) {
                visibleProducts.forEach(product => {
                    container.appendChild(product);
                });
            }
        }
    </script>
</body>
</html>

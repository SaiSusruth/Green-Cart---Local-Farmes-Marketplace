<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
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
    <title>Cart - GreenCart</title>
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

        /* Existing Cart Styles */
        .table th, .table td {
            vertical-align: middle;
            text-align: center;
        }

        .cart-item {
            border: 1px solid #e0e0e0;
            border-radius: 8px;
            margin-bottom: 1rem;
            background-color: white;
            box-shadow: 0 2px 4px rgba(0, 0, 0, 0.05);
        }

        .quantity-controls {
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 0.5rem;
        }

        .quantity-btn {
            width: 32px;
            height: 32px;
            border-radius: 4px;
            border: none;
            background-color: #2e7d32;
            color: white;
            font-weight: bold;
            cursor: pointer;
        }

        .quantity-btn:hover {
            background-color: #1b5e20;
        }

        .quantity-input {
            width: 70px;
            text-align: center;
            border: 1px solid #ced4da;
            border-radius: 4px;
            padding: 0.4rem;
            font-weight: 500;
        }

        .quantity-input:focus {
            border-color: #2e7d32;
            outline: none;
        }

        .empty-cart {
            text-align: center;
            padding: 4rem 2rem;
            color: #6c757d;
            background: white;
            border-radius: 8px;
            box-shadow: 0 2px 4px rgba(0, 0, 0, 0.05);
        }

        .cart-summary {
            background-color: white;
            border-radius: 8px;
            padding: 1.5rem;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
            border: 1px solid rgba(0, 0, 0, 0.05);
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
                        <a class="nav-link" href="ProductController">
                            Home
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="orders.jsp">
                            Orders
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link active position-relative" href="cart.jsp">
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

    <!-- Cart Section -->
    <div class="container mt-4">
        <h2>Your Shopping Cart</h2>
        
        <div id="cartItems">
            <!-- Cart items will be loaded here dynamically -->
        </div>
        
        <div id="emptyCart" class="empty-cart" style="display: none;">
            <i class="fas fa-shopping-cart fa-3x mb-3 text-muted"></i>
            <h4>Your cart is empty</h4>
            <p>Add some products to your cart to get started!</p>
            <a href="ProductController" class="btn btn-success">Continue Shopping</a>
        </div>
        
        <!-- Checkout Form Modal -->
        <div class="modal fade" id="checkoutModal" tabindex="-1" aria-labelledby="checkoutModalLabel" aria-hidden="true">
            <div class="modal-dialog modal-lg">
                <div class="modal-content">
                    <div class="modal-header bg-success text-white">
                        <h5 class="modal-title" id="checkoutModalLabel">
                            <i class="fas fa-credit-card me-2"></i>Checkout
                        </h5>
                        <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
                    </div>
                    <div class="modal-body">
                        <form id="checkoutForm" action="checkout" method="post">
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
                            
                            <!-- Order Summary -->
                            <div class="mb-4">
                                <h6 class="text-success mb-3">
                                    <i class="fas fa-list me-2"></i>Order Summary
                                </h6>
                                <div class="table-responsive">
                                    <table class="table table-sm">
                                        <thead class="table-light">
                                            <tr>
                                                <th>Item</th>
                                                <th>Qty</th>
                                                <th>Price</th>
                                                <th>Total</th>
                                            </tr>
                                        </thead>
                                        <tbody id="checkoutOrderSummary">
                                            <!-- Order summary will be populated here -->
                                        </tbody>
                                        <tfoot class="table-light">
                                            <tr>
                                                <th colspan="3" class="text-end">Total Amount:</th>
                                                <th class="text-success">₹<span id="checkoutTotalAmount">0.00</span></th>
                                            </tr>
                                        </tfoot>
                                    </table>
                                </div>
                            </div>
                            
                            <!-- Hidden inputs for form submission -->
                            <div id="hiddenInputs">
                                <!-- Hidden inputs will be populated here -->
                            </div>
                            
                            <div class="d-flex justify-content-between">
                                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">
                                    <i class="fas fa-arrow-left me-2"></i>Back to Cart
                                </button>
                                <button type="submit" class="btn btn-success btn-lg">
                                    <i class="fas fa-check me-2"></i>Place Order
                                </button>
                            </div>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        let cart = JSON.parse(localStorage.getItem('cart')) || [];

        function loadCart() {
            const cartItemsContainer = document.getElementById('cartItems');
            const emptyCartDiv = document.getElementById('emptyCart');
            
            // Debug: Log cart contents
            console.log('Cart contents:', cart);
            console.log('Cart length:', cart.length);
            
            if (cart.length === 0) {
                cartItemsContainer.style.display = 'none';
                emptyCartDiv.style.display = 'block';
                return;
            }
            
            cartItemsContainer.style.display = 'block';
            emptyCartDiv.style.display = 'none';
            
            let cartHTML = '<div class="row">';
            cartHTML += '<div class="col-md-8">';
            cartHTML += '<div class="cart-items">';
            
            cart.forEach((item, index) => {
                const price = item.price.toFixed(2);
                const totalPrice = (item.price * item.quantity).toFixed(2);
                
                cartHTML += '<div class="cart-item p-3 border-bottom">';
                cartHTML += '<div class="row align-items-center">';
                cartHTML += '<div class="col-md-2">';
                cartHTML += '<img src="images/default-product.jpg" alt="' + item.productName + '" class="img-fluid rounded" style="max-width: 80px; height: 80px; object-fit: cover;">';
                cartHTML += '</div>';
                cartHTML += '<div class="col-md-3">';
                cartHTML += '<h6 class="mb-1 fw-bold text-success">' + item.productName + '</h6>';
                cartHTML += '<small class="text-muted">';
                cartHTML += '<i class="fas fa-user-tie me-1"></i>';
                cartHTML += item.farmerName;
                cartHTML += '</small>';
                cartHTML += '</div>';
                cartHTML += '<div class="col-md-2">';
                cartHTML += '<span class="fw-bold text-primary">₹' + price + '</span>';
                cartHTML += '<small class="text-muted d-block">per unit</small>';
                cartHTML += '</div>';
                cartHTML += '<div class="col-md-3">';
                cartHTML += '<div class="quantity-controls d-flex align-items-center justify-content-center">';
                cartHTML += '<button class="btn btn-outline-secondary btn-sm" onclick="updateCartQuantity(' + index + ', -1)" title="Decrease quantity">';
                cartHTML += '<i class="fas fa-minus"></i>';
                cartHTML += '</button>';
                cartHTML += '<input type="number" class="form-control mx-2 text-center" value="' + item.quantity + '" min="1" style="max-width: 60px;" onchange="updateCartQuantityInput(' + index + ', this.value)" title="Enter quantity">';
                cartHTML += '<button class="btn btn-outline-secondary btn-sm" onclick="updateCartQuantity(' + index + ', 1)" title="Increase quantity">';
                cartHTML += '<i class="fas fa-plus"></i>';
                cartHTML += '</button>';
                cartHTML += '</div>';
                cartHTML += '</div>';
                cartHTML += '<div class="col-md-2 text-end">';
                cartHTML += '<span class="fw-bold text-success fs-5">₹' + totalPrice + '</span>';
                cartHTML += '</div>';
                cartHTML += '<div class="col-md-1 text-end">';
                cartHTML += '<button class="btn btn-danger btn-sm" onclick="removeFromCart(' + index + ')" title="Remove item">';
                cartHTML += '<i class="fas fa-trash"></i>';
                cartHTML += '</button>';
                cartHTML += '</div>';
                cartHTML += '</div>';
                cartHTML += '</div>';
            });
            
            cartHTML += '</div>';
            cartHTML += '</div>';
            cartHTML += '<div class="col-md-4">';
            cartHTML += '<div class="cart-summary bg-light p-4 rounded shadow-sm">';
            cartHTML += '<h5 class="text-success mb-3">';
            cartHTML += '<i class="fas fa-shopping-cart me-2"></i>Cart Summary';
            cartHTML += '</h5>';
            cartHTML += '<hr>';
            cartHTML += '<div class="d-flex justify-content-between mb-3">';
            cartHTML += '<span class="fw-bold">Subtotal:</span>';
            cartHTML += '<span class="fw-bold text-success">₹' + calculateTotal().toFixed(2) + '</span>';
            cartHTML += '</div>';
            cartHTML += '<div class="d-flex justify-content-between mb-4">';
            cartHTML += '<span class="fw-bold">Total Items:</span>';
            cartHTML += '<span class="badge bg-success fs-6">' + calculateTotalItems() + '</span>';
            cartHTML += '</div>';
            cartHTML += '<button class="btn btn-success w-100 btn-lg" onclick="showCheckoutForm()">';
            cartHTML += '<i class="fas fa-credit-card me-2"></i>Proceed to Checkout';
            cartHTML += '</button>';
            cartHTML += '</div>';
            cartHTML += '</div>';
            cartHTML += '</div>';
            
            cartItemsContainer.innerHTML = cartHTML;
        }

        function updateCartQuantity(index, change) {
            if (index >= 0 && index < cart.length) {
                const newQuantity = cart[index].quantity + change;
                if (newQuantity >= 1) {
                    cart[index].quantity = newQuantity;
                    cart[index].totalPrice = cart[index].price * newQuantity;
                    localStorage.setItem('cart', JSON.stringify(cart));
                    loadCart();
                }
            }
        }

        function updateCartQuantityInput(index, newQuantity) {
            if (index >= 0 && index < cart.length) {
                const quantity = parseInt(newQuantity);
                if (quantity >= 1) {
                    cart[index].quantity = quantity;
                    cart[index].totalPrice = cart[index].price * quantity;
                    localStorage.setItem('cart', JSON.stringify(cart));
                    loadCart();
                }
            }
        }

        function removeFromCart(index) {
            if (index >= 0 && index < cart.length) {
                cart.splice(index, 1);
                localStorage.setItem('cart', JSON.stringify(cart));
                loadCart();
            }
        }

        function calculateTotal() {
            return cart.reduce((total, item) => total + (item.price * item.quantity), 0);
        }

        function calculateTotalItems() {
            return cart.reduce((total, item) => total + item.quantity, 0);
        }

        function showCheckoutForm() {
            if (cart.length === 0) {
                alert('Your cart is empty!');
                return;
            }
            
            // Create form and submit to checkout page
            const form = document.createElement('form');
            form.method = 'POST';
            form.action = 'checkout.jsp';
            
            // Add cart items as hidden inputs
            cart.forEach((item, index) => {
                const inputs = [
                    { name: 'productId', value: item.productId },
                    { name: 'quantity', value: item.quantity },
                    { name: 'price', value: item.price },
                    { name: 'farmerName', value: item.farmerName },
                    { name: 'productName', value: item.productName }
                ];
                
                inputs.forEach(input => {
                    const hiddenInput = document.createElement('input');
                    hiddenInput.type = 'hidden';
                    hiddenInput.name = input.name;
                    hiddenInput.value = input.value;
                    form.appendChild(hiddenInput);
                });
            });
            
            document.body.appendChild(form);
            form.submit();
        }
        
        function populateCheckoutOrderSummary() {
            const orderSummaryBody = document.getElementById('checkoutOrderSummary');
            const hiddenInputsDiv = document.getElementById('hiddenInputs');
            const totalAmountSpan = document.getElementById('checkoutTotalAmount');
            
            let orderSummaryHTML = '';
            let hiddenInputsHTML = '';
            let totalAmount = 0;
            
            cart.forEach((item, index) => {
                const itemTotal = item.price * item.quantity;
                totalAmount += itemTotal;
                
                // Add to order summary table
                orderSummaryHTML += '<tr>';
                orderSummaryHTML += '<td><strong>' + item.productName + '</strong></td>';
                orderSummaryHTML += '<td><span class="badge bg-primary">' + item.quantity + '</span></td>';
                orderSummaryHTML += '<td>₹' + item.price.toFixed(2) + '</td>';
                orderSummaryHTML += '<td><strong>₹' + itemTotal.toFixed(2) + '</strong></td>';
                orderSummaryHTML += '</tr>';
                
                // Add hidden inputs for form submission
                hiddenInputsHTML += '<input type="hidden" name="productId" value="' + item.productId + '">';
                hiddenInputsHTML += '<input type="hidden" name="quantity" value="' + item.quantity + '">';
                hiddenInputsHTML += '<input type="hidden" name="price" value="' + item.price + '">';
                hiddenInputsHTML += '<input type="hidden" name="farmerName" value="' + item.farmerName + '">';
                hiddenInputsHTML += '<input type="hidden" name="productName" value="' + item.productName + '">';
            });
            
            orderSummaryBody.innerHTML = orderSummaryHTML;
            hiddenInputsDiv.innerHTML = hiddenInputsHTML;
            totalAmountSpan.textContent = totalAmount.toFixed(2);
        }
        
        function checkout() {
            // This function is now replaced by showCheckoutForm()
            showCheckoutForm();
        }

        function updateCartCount() {
            const cartCount = calculateTotalItems();
            const cartBadge = document.getElementById('cartBadge');
            if (cartBadge) {
                cartBadge.textContent = cartCount;
                cartBadge.style.display = cartCount > 0 ? 'inline' : 'none';
            }
        }

        // Load cart on page load
        document.addEventListener('DOMContentLoaded', function() {
            loadCart();
            updateCartCount();
        });
    </script>
</body>
</html>
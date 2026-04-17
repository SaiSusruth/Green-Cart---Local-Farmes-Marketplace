<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="jakarta.servlet.http.HttpSession" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Orders - GreenCart</title>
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
        .order-card {
            border: 1px solid #e0e0e0;
            border-radius: 10px;
            margin-bottom: 20px;
            box-shadow: 0 2px 4px rgba(0,0,0,0.1);
        }
        .order-header {
            background: linear-gradient(135deg, #28a745, #20c997);
            color: white;
            padding: 15px;
            border-radius: 10px 10px 0 0;
        }
        .order-body {
            padding: 20px;
        }
        .status-badge {
            font-size: 0.9em;
            padding: 8px 16px;
        }
        .status-pending {
            background-color: #ffc107;
            color: #212529;
        }
        .status-delivered {
            background-color: #28a745;
            color: white;
        }
        .status-cancelled {
            background-color: #dc3545;
            color: white;
        }
        .item-row {
            border-bottom: 1px solid #f0f0f0;
            padding: 10px 0;
        }
        .item-row:last-child {
            border-bottom: none;
        }
        .empty-orders {
            text-align: center;
            padding: 60px 20px;
            color: #6c757d;
        }
        .empty-orders i {
            font-size: 4rem;
            margin-bottom: 20px;
            color: #dee2e6;
        }
        
        /* Status notification styles */
        .status-notification {
            animation: slideInRight 0.3s ease-out;
        }
        
        @keyframes slideInRight {
            from {
                transform: translateX(100%);
                opacity: 0;
            }
            to {
                transform: translateX(0);
                opacity: 1;
            }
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
                        <a class="nav-link active position-relative" href="orders.jsp">
                            Orders
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="cart.jsp">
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

    <!-- Orders Section -->
    <div class="container mt-4">
        <div class="d-flex justify-content-between align-items-center mb-4">
            <h2><i class="fas fa-shopping-bag me-2 text-success"></i>My Orders</h2>
            <a href="ProductController" class="btn btn-success">
                <i class="fas fa-plus me-2"></i>Continue Shopping
            </a>
        </div>
        
        <div id="ordersContainer">
            <!-- Orders will be loaded here dynamically -->
        </div>
        
        <div id="emptyOrders" class="empty-orders" style="display: none;">
            <i class="fas fa-shopping-bag"></i>
            <h4>No orders yet</h4>
            <p>Start shopping to see your orders here!</p>
            <a href="ProductController" class="btn btn-success">Browse Products</a>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    
    <%
    // Check if user is logged in
    if (session == null || session.getAttribute("username") == null || !"customer".equals(session.getAttribute("userType"))) {
        response.sendRedirect("login.jsp");
        return;
    }
    String username = (String) session.getAttribute("username");
    %>
    
    <script>
        // Get customer username from session
        function getCustomerUsername() {
            // Username is set by server-side JSP
            return '<%= username %>';
        }

        function loadOrders() {
            const ordersContainer = document.getElementById('ordersContainer');
            const emptyOrdersDiv = document.getElementById('emptyOrders');
            
            // Get customer username
            const username = getCustomerUsername();
            if (!username) {
                window.location.href = 'login.jsp';
                return;
            }
            
            // Fetch orders from server
            console.log('Fetching orders for username:', username);
            fetch('OrderTrackingController?username=' + encodeURIComponent(username))
                .then(response => {
                    console.log('Response status:', response.status);
                    return response.json();
                })
                .then(data => {
                    console.log('Received data:', data);
                    if (data.orders && data.orders.length > 0) {
                        console.log('Found orders:', data.orders.length);
                        displayOrders(data.orders);
                        ordersContainer.style.display = 'block';
                        emptyOrdersDiv.style.display = 'none';
                    } else {
                        console.log('No orders found or empty array');
                        ordersContainer.style.display = 'none';
                        emptyOrdersDiv.style.display = 'block';
                    }
                })
                .catch(error => {
                    console.error('Error loading orders:', error);
                    ordersContainer.style.display = 'none';
                    emptyOrdersDiv.style.display = 'block';
                });
        }

        function displayOrders(orders) {
            const ordersContainer = document.getElementById('ordersContainer');
            let ordersHTML = '';
            
            orders.forEach(order => {
                ordersHTML += '<div class="order-card">' +
                    '<div class="order-header">' +
                        '<div class="row align-items-center">' +
                            '<div class="col-md-6">' +
                                '<h5 class="mb-1">Order #' + order.orderId + '</h5>' +
                                '<small>Placed on ' + formatDate(order.orderDate) + '</small>' +
                            '</div>' +
                            '<div class="col-md-6 text-md-end">' +
                                '<span class="status-badge status-' + order.deliveryStatus.toLowerCase() + '">' +
                                    getStatusIcon(order.deliveryStatus) + ' ' + order.deliveryStatus +
                                '</span>' +
                            '</div>' +
                        '</div>' +
                    '</div>' +
                    '<div class="order-body">' +
                        '<div class="row mb-3">' +
                            '<div class="col-md-6">' +
                                '<strong>Payment Mode:</strong> ' + order.paymentMode +
                            '</div>' +
                            '<div class="col-md-6 text-md-end">' +
                                '<strong>Total Amount:</strong> ₹' + order.totalAmount +
                            '</div>' +
                        '</div>' +
                        '<hr>' +
                        '<h6 class="mb-3">Order Items:</h6>' +
                        generateOrderItemsHTML(order.orderItems) +
                    '</div>' +
                '</div>';
            });
            
            ordersContainer.innerHTML = ordersHTML;
        }

        function generateOrderItemsHTML(items) {
            let itemsHTML = '';
            items.forEach(item => {
                itemsHTML += '<div class="item-row">' +
                    '<div class="row align-items-center">' +
                        '<div class="col-md-4">' +
                            '<strong>' + item.productName + '</strong>' +
                        '</div>' +
                        '<div class="col-md-2">' +
                            '<span class="badge bg-primary">' + item.quantity + '</span>' +
                        '</div>' +
                        '<div class="col-md-3">' +
                            '₹' + item.pricePerUnit + ' per unit' +
                        '</div>' +
                        '<div class="col-md-3 text-end">' +
                            '<strong>₹' + item.totalPrice + '</strong>' +
                        '</div>' +
                    '</div>' +
                '</div>';
            });
            return itemsHTML;
        }

        function getStatusIcon(status) {
            switch(status.toLowerCase()) {
                case 'pending':
                    return '<i class="fas fa-clock"></i>';
                case 'delivered':
                    return '<i class="fas fa-check-circle"></i>';
                case 'cancelled':
                    return '<i class="fas fa-times-circle"></i>';
                default:
                    return '<i class="fas fa-info-circle"></i>';
            }
        }

        function formatDate(dateString) {
            const date = new Date(dateString);
            return date.toLocaleDateString('en-IN', {
                year: 'numeric',
                month: 'long',
                day: 'numeric',
                hour: '2-digit',
                minute: '2-digit'
            });
        }

        // Load orders on page load
        document.addEventListener('DOMContentLoaded', function() {
            loadOrders();
            
            // Auto-refresh orders every 30 seconds to show real-time status updates
            setInterval(function() {
                console.log('Auto-refreshing orders for real-time status updates...');
                loadOrders();
            }, 30000); // 30 seconds
            
            // Show notification when page loads if there are status updates
            showStatusUpdateNotification();
        });
        
        // Function to show status update notifications
        function showStatusUpdateNotification() {
            // Check if there are any pending orders that might have status updates
            const ordersContainer = document.getElementById('ordersContainer');
            if (ordersContainer.children.length > 0) {
                const pendingOrders = ordersContainer.querySelectorAll('.status-pending');
                if (pendingOrders.length > 0) {
                    showNotification('Your orders are being processed. Status updates will appear here automatically!', 'info');
                }
            }
        }
        
        // Function to show notifications
        function showNotification(message, type) {
            // Remove existing notifications
            const existingNotifications = document.querySelectorAll('.status-notification');
            existingNotifications.forEach(notification => notification.remove());
            
            // Create notification element
            const notification = document.createElement('div');
            notification.className = 'status-notification alert alert-' + (type === 'success' ? 'success' : type === 'error' ? 'danger' : 'info') + ' alert-dismissible fade show position-fixed';
            notification.style.cssText = 'top: 20px; right: 20px; z-index: 9999; min-width: 300px;';
            notification.innerHTML = 
                message +
                '<button type="button" class="btn-close" data-bs-dismiss="alert"></button>';
            
            // Add to page
            document.body.appendChild(notification);
            
            // Auto-remove after 5 seconds
            setTimeout(() => {
                if (notification.parentNode) {
                    notification.remove();
                }
            }, 5000);
        }
    </script>
</body>
</html>


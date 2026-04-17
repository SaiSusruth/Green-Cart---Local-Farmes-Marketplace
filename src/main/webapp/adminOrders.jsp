<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="jakarta.servlet.http.HttpSession" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Orders - GreenCart</title>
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
        .order-card {
            border: 1px solid #e0e0e0;
            border-radius: 10px;
            margin-bottom: 20px;
            box-shadow: 0 2px 4px rgba(0,0,0,0.1);
        }
        .order-header {
            color: white;
            padding: 15px;
            border-radius: 10px 10px 0 0;
        }
        .order-header.header-pending { background-color: #ffc107; color: #212529; }
        .order-header.header-delivered { background-color: #28a745; }
        .order-header.header-cancelled { background-color: #dc3545; }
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
        .action-buttons {
            margin-top: 15px;
        }
        .btn-delivered {
            background-color: #28a745;
            border-color: #28a745;
            color: white;
        }
        .btn-cancelled {
            background-color: #dc3545;
            border-color: #dc3545;
            color: white;
        }
        .customer-info {
            background-color: #f8f9fa;
            padding: 10px;
            border-radius: 5px;
            margin-bottom: 15px;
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
        
        /* Order highlighting */
        .order-card.highlighted {
            box-shadow: 0 0 20px rgba(0,123,255,0.5) !important;
            transition: box-shadow 0.3s ease;
        }
    </style>
</head>
<body>
    <!-- Enhanced Modern Navbar -->
    <nav class="navbar navbar-expand-lg">
        <div class="container">
            <a class="navbar-brand d-flex align-items-center" href="admindashboard.jsp">
                <img src="images/cartIcon.png" width="40" height="40" style="margin-right: 15px;" alt="GreenCart Logo" />
                <span>GreenCart</span>
            </a>
            
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarContent" aria-controls="navbarContent" aria-expanded="false" aria-label="Toggle navigation">
                <span class="navbar-toggler-icon"></span>
            </button>

            <div class="collapse navbar-collapse" id="navbarContent">
                <ul class="navbar-nav ms-auto mb-2 mb-lg-0">
                    <li class="nav-item">
                        <a class="nav-link" href="admindashboard.jsp">
                            Dashboard
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="farmerapproval">
                            Farmer Approval
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link  active" href="adminOrders.jsp">
                            Delivery Approval
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="raisequeries.jsp">
                            Queries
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
            <h2><i class="fas fa-clipboard-list me-2 text-primary"></i>Delivery Approvals</h2>
            <div class="d-flex align-items-center gap-2">
                <div class="input-group me-2" style="width: 260px;">
                    <span class="input-group-text"><i class="fas fa-filter"></i></span>
                    <select id="statusFilter" class="form-select" onchange="applyStatusFilter()">
                        <option value="pending" selected>Pending</option>
                        <option value="delivered">Delivered</option>
                        <option value="cancelled">Rejected</option>
                        <option value="pending,delivered,cancelled">All</option>
                    </select>
                </div>
                <button class="btn btn-info me-2" onclick="showStatusHistory()">
                    <i class="fas fa-history me-2"></i>Status History
                </button>
                <button class="btn btn-primary" onclick="refreshOrders()">
                    <i class="fas fa-sync-alt me-2"></i>Refresh
                </button>
            </div>
        </div>
        
        <div id="ordersContainer">
            <!-- Orders will be loaded here dynamically -->
        </div>
        
        <div id="emptyOrders" class="empty-orders" style="display: none;">
            <i class="fas fa-clipboard-list"></i>
            <h4>No orders found</h4>
            <p>There are no orders in the system yet.</p>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    
    <%
    // Check if user is logged in as admin
    if (session == null || session.getAttribute("username") == null || !"admin".equals(session.getAttribute("userType"))) {
        response.sendRedirect("login.jsp");
        return;
    }
    %>
    
    <script>
        function loadOrders() {
            const ordersContainer = document.getElementById('ordersContainer');
            const emptyOrdersDiv = document.getElementById('emptyOrders');
            
            // Default: only show unapproved/pending deliveries for approval
            console.log('Fetching pending orders for admin approval');
            fetch('AdminOrdersController?statuses=pending')
                .then(response => {
                    console.log('Response status:', response.status);
                    if (response.status === 401) {
                        window.location.href = 'login.jsp';
                        return;
                    }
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
            
            console.log('Displaying orders:', orders);
            
            orders.forEach(order => {
                console.log('Processing order:', order);
                console.log('Order ID:', order.orderId, 'Type:', typeof order.orderId);
                const headerClass = getHeaderClass(order.deliveryStatus);
                const isPending = (order.deliveryStatus || '').toLowerCase() === 'pending';
                ordersHTML += '<div class="order-card">' +
                    '<div class="order-header ' + headerClass + '">' +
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
                        '<div class="customer-info">' +
                            '<strong>Customer ID:</strong> ' + order.customerId +
                        '</div>' +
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
                        (isPending ? ('<div class="action-buttons">' +
                            '<button class="btn btn-delivered me-2" onclick="updateStatus(' + order.orderId + ', \'delivered\')">' +
                                '<i class="fas fa-check me-2"></i>Mark as Delivered' +
                            '</button>' +
                            '<button class="btn btn-cancelled" onclick="updateStatus(' + order.orderId + ', \'cancelled\')">' +
                                '<i class="fas fa-times me-2"></i>Mark as Cancelled' +
                            '</button>' +
                        '</div>') : '') +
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

        function getHeaderClass(status) {
            switch ((status || '').toLowerCase()) {
                case 'pending':
                    return 'header-pending';
                case 'delivered':
                    return 'header-delivered';
                case 'cancelled':
                    return 'header-cancelled';
                default:
                    return '';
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

        function updateStatus(orderId, newStatus) {
            console.log('Updating order ' + orderId + ' to status: ' + newStatus);
            console.log('Type of orderId:', typeof orderId, 'Value:', orderId);
            console.log('Type of newStatus:', typeof newStatus, 'Value:', newStatus);
            
            // Validate parameters
            if (!orderId || !newStatus) {
                console.error('Invalid parameters - orderId:', orderId, 'newStatus:', newStatus);
                showNotification('Invalid parameters for status update', 'error');
                return;
            }
            
            // Use URLSearchParams instead of FormData for better compatibility
            const params = new URLSearchParams();
            params.append('orderId', orderId);
            params.append('status', newStatus);
            
            console.log('Sending parameters:', params.toString());
            
            fetch('AdminOrdersController', {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/x-www-form-urlencoded',
                },
                body: params.toString()
            })
            .then(response => {
                if (response.ok) {
                    showNotification('Order #' + orderId + ' status updated to ' + newStatus + ' successfully!', 'success');
                    loadOrders(); // Refresh orders to show updated status
                } else {
                    return response.text();
                }
            })
            .then(errorText => {
                if (errorText) {
                    showNotification('Failed to update order status: ' + errorText, 'error');
                }
            })
            .catch(error => {
                console.error('Error updating status:', error);
                showNotification('Error updating order status', 'error');
            });
        }
        
        // Function to show notifications
        function showNotification(message, type) {
            // Remove existing notifications
            const existingNotifications = document.querySelectorAll('.status-notification');
            existingNotifications.forEach(notification => notification.remove());
            
            // Create notification element
            const notification = document.createElement('div');
            notification.className = 'status-notification alert alert-' + (type === 'success' ? 'success' : 'danger') + ' alert-dismissible fade show position-fixed';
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
        
        // Function to show status history modal
        function showStatusHistory() {
            const modal = document.createElement('div');
            modal.className = 'modal fade';
            modal.id = 'statusHistoryModal';
            modal.innerHTML = `
                <div class="modal-dialog modal-lg">
                    <div class="modal-content">
                        <div class="modal-header">
                            <h5 class="modal-title">
                                <i class="fas fa-history me-2"></i>Order Status History
                            </h5>
                            <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                        </div>
                        <div class="modal-body">
                            <div class="table-responsive">
                                <table class="table table-striped">
                                    <thead>
                                        <tr>
                                            <th>Order ID</th>
                                            <th>Customer</th>
                                            <th>Current Status</th>
                                            <th>Last Updated</th>
                                            <th>Actions</th>
                                        </tr>
                                    </thead>
                                    <tbody id="statusHistoryTableBody">
                                        <!-- Status history will be loaded here -->
                                    </tbody>
                                </table>
                            </div>
                        </div>
                        <div class="modal-footer">
                            <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Close</button>
                        </div>
                    </div>
                </div>
            `;
            
            document.body.appendChild(modal);
            
            // Load status history data
            loadStatusHistory();
            
            // Show modal
            const bootstrapModal = new bootstrap.Modal(modal);
            bootstrapModal.show();
            
            // Remove modal from DOM when hidden
            modal.addEventListener('hidden.bs.modal', function() {
                modal.remove();
            });
        }
        
        // Function to load status history
        function loadStatusHistory() {
            const tableBody = document.getElementById('statusHistoryTableBody');
            if (!tableBody) return;
            
            // Get current orders data and display status history
            fetch('AdminOrdersController')
                .then(response => response.json())
                .then(data => {
                    if (data.orders && data.orders.length > 0) {
                        let historyHTML = '';
                        data.orders.forEach(order => {
                            historyHTML += 
                                '<tr>' +
                                    '<td><strong>#' + order.orderId + '</strong></td>' +
                                    '<td>Customer #' + order.customerId + '</td>' +
                                    '<td>' +
                                        '<span class="status-badge status-' + order.deliveryStatus.toLowerCase() + '">' +
                                            getStatusIcon(order.deliveryStatus) + ' ' + order.deliveryStatus +
                                        '</span>' +
                                    '</td>' +
                                    '<td>' + formatDate(order.orderDate) + '</td>' +
                                    '<td>' +
                                        '<button class="btn btn-sm btn-outline-primary" onclick="viewOrderDetails(' + order.orderId + ')">' +
                                            '<i class="fas fa-eye"></i> View' +
                                        '</button>' +
                                    '</td>' +
                                '</tr>';
                        });
                        tableBody.innerHTML = historyHTML;
                    } else {
                        tableBody.innerHTML = '<tr><td colspan="5" class="text-center">No orders found</td></tr>';
                    }
                })
                .catch(error => {
                    console.error('Error loading status history:', error);
                    tableBody.innerHTML = '<tr><td colspan="5" class="text-center text-danger">Error loading status history</td></tr>';
                });
        }
        
        // Function to view order details
        function viewOrderDetails(orderId) {
            // Close the modal first
            const modal = bootstrap.Modal.getInstance(document.getElementById('statusHistoryModal'));
            if (modal) {
                modal.hide();
            }
            
            // Scroll to the specific order
            const orderElement = document.querySelector('[onclick*="updateStatus(' + orderId + '"]');
            if (orderElement) {
                orderElement.scrollIntoView({ behavior: 'smooth', block: 'center' });
                // Highlight the order briefly
                orderElement.style.boxShadow = '0 0 20px rgba(0,123,255,0.5)';
                setTimeout(() => {
                    orderElement.style.boxShadow = '';
                }, 3000);
            }
        }

        function refreshOrders() {
            applyStatusFilter();
        }

        function applyStatusFilter() {
            const ordersContainer = document.getElementById('ordersContainer');
            const emptyOrdersDiv = document.getElementById('emptyOrders');
            const select = document.getElementById('statusFilter');
            const selected = select ? select.value : 'pending';
            const url = 'AdminOrdersController?statuses=' + encodeURIComponent(selected);
            console.log('Fetching orders for filter:', selected);
            fetch(url)
                .then(response => response.json())
                .then(data => {
                    if (data.orders && data.orders.length > 0) {
                        displayOrders(data.orders);
                        ordersContainer.style.display = 'block';
                        emptyOrdersDiv.style.display = 'none';
                    } else {
                        ordersContainer.style.display = 'none';
                        emptyOrdersDiv.style.display = 'block';
                    }
                })
                .catch(err => {
                    console.error('Error fetching filtered orders', err);
                    ordersContainer.style.display = 'none';
                    emptyOrdersDiv.style.display = 'block';
                });
        }

        // Load orders on page load
        document.addEventListener('DOMContentLoaded', function() {
            // default to pending on page load
            loadOrders();
            
            // Auto-refresh orders every 30 seconds to show real-time status updates
            setInterval(function() {
                console.log('Auto-refreshing orders for real-time status updates...');
                applyStatusFilter();
            }, 30000); // 30 seconds
        });
    </script>
</body>
</html>
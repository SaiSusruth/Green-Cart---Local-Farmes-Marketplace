<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%
    HttpSession sess = request.getSession(false);

    if (sess == null || sess.getAttribute("username") == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    String userType = (String) sess.getAttribute("userType");
%>

<!DOCTYPE html>
<html lang="en">
	<head>
	    <meta charset="UTF-8">
	    <meta name="viewport" content="width=device-width, initial-scale=1.0">
	    <title>Queries - GreenCart</title>
	
	    <!-- Bootstrap + Icons -->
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
	
	        .placeholder-card {
	            max-width: 720px;
	            margin: 80px auto;
	            text-align: center;
	            padding: 40px;
	            background: white;
	            border-radius: 12px;
	            box-shadow: 0 10px 25px rgba(0,0,0,0.08);
	        }
	
	        .placeholder-card i {
	            font-size: 64px;
	            color: #6c757d;
	            margin-bottom: 16px;
	        }
	    </style>
	</head>
	
	<body>
		<nav class="navbar navbar-expand-lg">
		    <div class="container">
		        
		        <a class="navbar-brand d-flex align-items-center"
		           href="<%= userType.equals("admin") ? "admindashboard.jsp" : "farmerdashboard.jsp" %>">
		            <img src="images/cartIcon.png" width="40" height="40" style="margin-right: 15px;" />
		            <span>GreenCart</span>
		        </a>
		
		        <button class="navbar-toggler" type="button"
		                data-bs-toggle="collapse"
		                data-bs-target="#navbarContent">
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
		                    <li class="nav-item">
		                        <a class="nav-link" href="adminOrders.jsp">Delivery Approval</a>
		                    </li>
		
		                <% } else { %>
		
		                    <li class="nav-item">
		                        <a class="nav-link" href="farmerdashboard.jsp">Dashboard</a>
		                    </li>
		                    <li class="nav-item">
		                        <a class="nav-link" href="AddProductController">Add Product</a>
		                    </li>
		                    <li class="nav-item">
		                        <a class="nav-link" href="InvManagementController">Inventory</a>
		                    </li>
		                    <li class="nav-item">
		                        <a class="nav-link" href="CheckRatingController">Ratings</a>
		                    </li>
		
		                <% } %>
		
		                <li class="nav-item">
		                    <a class="nav-link active" href="raisequeries.jsp">Queries</a>
		                </li>
		
		                <li class="nav-item">
		                    <a class="nav-link" href="logout.jsp">Logout</a>
		                </li>
		
		            </ul>
		        </div>
		    </div>
		</nav>
	
		<!-- Content -->
		<div class="container">
		    <div class="placeholder-card">
		        <i class="fas fa-tools"></i>
		        <h2>This Feature is under development</h2>
		        <p class="text-muted">The Queries module is coming soon. Please check back later.</p>
		    </div>
		</div>
		
		<!-- JS -->
		<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
	
	</body>
</html>
<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<%
    // Check if user is logged in and redirect to appropriate dashboard
    String userType = (String) session.getAttribute("userType");
    String username = (String) session.getAttribute("username");
    
    if (username != null && userType != null) {
        switch (userType) {
            case "admin":
                response.sendRedirect("admindashboard.jsp");
                return;
            case "farmer":
                response.sendRedirect("farmerdashboard.jsp");
                return;
            case "customer":
                response.sendRedirect("cart.jsp");
                return;
        }
    }
%>
<!DOCTYPE html>
<html>
	<head>
		<title>GreenCart - Home</title>
		<meta charset="UTF-8">
		<meta name="viewport" content="width=device-width, initial-scale=1">
		
		<!-- Bootstrap CSS -->
		<link
			href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css"
			rel="stylesheet">
		
		<style>
			html, body {
				margin: 0;
				padding: 0;
				min-height: 100vh;
				overflow-x: hidden;
				font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
				background-color: #f8f9fa;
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
			}
			
			.page-wrapper {
				min-height: calc(100vh - 56px);
				display: flex;
				flex-direction: column;
				justify-content: space-evenly;
				align-items: center;
				padding: 10px 20px;
				box-sizing: border-box;
			}
			
			.hero {
				text-align: center;
				margin-top: 20px;
			}
			
			.hero h1 {
				font-size: 2.5rem;
				color: #2e7d32;
				font-weight: 700;
			}
			
			.hero p {
				font-size: 1rem;
				color: #4caf50;
				margin: 10px 0 20px;
			}
			
			.hero .btn {
				background-color: #388e3c;
				color: white;
				padding: 10px 24px;
				font-size: 1rem;
				border-radius: 25px;
			}
			
			.features {
				text-align: center;
				margin-top: 20px;
			}
			
			.feature-box {
				margin: 10px;
			}
			
			.features-row {
				display: flex;
				justify-content: center;
				flex-wrap: wrap;
				gap: 30px;
				margin-top: 15px;
			}
			
			.features img {
				width: 80px;
				height: auto;
				margin-bottom: 10px;
			}
			
			.features h5 {
				font-weight: bold;
				color: #2e7d32;
			}
			
			.features p {
				color: #555;
				font-size: 0.9rem;
			}
			
			.support-farmers img {
				width: 170px;
				height: auto;
				margin-bottom: 10px;
			}
			
			.support-farmers h5 {
				margin-top: 10px;
				color: #2e7d32;
			}
			
			/* Centered and responsive search bar */
			.search-bar {
				max-width: 600px;
				width: 100%;
				gap: 10px;
			}
			
			.search-bar input {
				flex: 1;
				min-width: 0;
			}
			
			.search-bar button {
				white-space: nowrap;
			}
			
			@media ( max-width : 576px) {
				.search-bar {
					flex-direction: row;
					width: 100%;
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
						<%
						// Check if user is logged in and is admin
						if (userType != null && userType.equals("admin")) {
						%>
						<li class="nav-item">
							<a class="nav-link" href="admindashboard.jsp">Dashboard</a>
						</li>
						<%
						}
						%>
						<%
						// Check if user is logged in and is farmer
						if (userType != null && userType.equals("farmer")) {
						%>
						<li class="nav-item">
							<a class="nav-link" href="farmerdashboard.jsp">Dashboard</a>
						</li>
						<%
						}
						%>
						<%
						// Check if user is logged in and is customer
						if (userType != null && userType.equals("customer")) {
						%>
						<li class="nav-item">
							<a class="nav-link" href="ProductController">Home</a>
						</li>
						<li class="nav-item">
							<a class="nav-link" href="orders.jsp">Orders</a>
						</li>
						<li class="nav-item">
							<a class="nav-link" href="cart.jsp">Cart</a>
						</li>
						<%
						}
						%>

						<%
						if (username != null) {
						// User is logged in
						%>
						<li class="nav-item">
							<a class="nav-link" href="logout.jsp">Logout</a>
						</li>
						<%
						} else {
						// User is not logged in
						%>
						<li class="nav-item">
							<a class="nav-link" href="login.jsp">Login</a>
						</li>
						<li class="nav-item">
							<a class="nav-link" href="register.jsp">Register</a>
						</li>
						<%
						}
						%>
					</ul>
				</div>
			</div>
		</nav>
	
		<!-- Page Content -->
		<div class="page-wrapper">
			<!-- Hero Section -->
			<section class="hero">
				<h1>Welcome to GreenCart</h1>
				<p>Buy fresh produce directly from trusted local farmers.</p>
				<a href="ProductController" class="btn">Start Shopping</a>
			</section>
	
			<!-- Features Section -->
			<section class="features">
				<!-- Support Farmers -->
				<div class="support-farmers feature-box">
					<img src="./images/farmer2.png" alt="Farmer Icon">
					<h5>Support Farmers</h5>
					<p>Connect directly with local farmers and support their
						livelihood.</p>
				</div>
	
				<!-- Two Features -->
				<div class="features-row">
					<div class="feature-box">
						<img src="./images/Fresh.png" alt="Fresh Food">
						<h5>Fresh &amp; Organic</h5>
						<p>Farm-fresh fruits, vegetables, and grains at your doorstep.</p>
					</div>
					<div class="feature-box">
						<img src="./images/Secure.png" alt="Secure Payment">
						<h5>Secure &amp; Simple</h5>
						<p>Easy login, secure payment, and smooth ordering experience.</p>
					</div>
				</div>
			</section>
		</div>

		<!-- Include Sticky Help Component -->
		<jsp:include page="sticky-help.jsp" />

		<!-- Bootstrap JS -->
		<script
			src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
	</body>
</html>

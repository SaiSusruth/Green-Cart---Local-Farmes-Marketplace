<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<!DOCTYPE html>
<html>
	<head>
	    <title>Check Registration Status - GreenCart</title>
	    <meta charset="UTF-8">
	    <meta name="viewport" content="width=device-width, initial-scale=1">
	
	    <!-- Bootstrap CSS -->
	    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
	
	    <style>
	        html, body {
    margin: 0;
    padding: 0;
    min-height: 100vh;
    overflow-x: hidden;
    font-family: 'Inter', sans-serif;
    background-color: #f0fff0;
}

.navbar {
    background-color: #2e7d32;
}

.navbar-brand, .nav-link {
    color: white !important;
    font-weight: bold;
}

.status-container {
    min-height: calc(100vh - 56px);
    display: flex;
    justify-content: center;
    align-items: center;
    padding: 30px 15px;
    background-color: #f0fff0;
}

.status-card {
    background: white;
    border-radius: 20px;
    box-shadow: 0 8px 32px rgba(0, 0, 0, 0.08);
    padding: 40px 30px;
    text-align: center;
    max-width: 600px;
    width: 100%;
    position: relative;
}

.status-title {
    color: #2e7d32;
    font-size: 2rem;
    font-weight: 700;
    margin-bottom: 10px;
}

.status-subtitle {
    color: #555;
    font-size: 1rem;
    margin-bottom: 25px;
}

.form-label {
    font-weight: 600;
    color: #2e7d32;
}

.form-control {
    border-radius: 10px;
    padding: 10px 15px;
    font-size: 1rem;
}

.form-control:focus {
    border-color: #2e7d32;
    box-shadow: 0 0 0 0.2rem rgba(46, 125, 50, 0.25);
}

.btn-success {
    background-color: #2e7d32;
    border-color: #2e7d32;
    font-weight: 600;
    padding: 10px 25px;
    border-radius: 30px;
    transition: 0.3s ease;
}

.btn-success:hover {
    background-color: #1b5e20;
    border-color: #1b5e20;
}

.status-result {
    margin-top: 30px;
    padding: 20px 25px;
    border-radius: 12px;
    text-align: left;
    font-size: 0.95rem;
}

.status-approved {
    background-color: #e6f4ea;
    border: 1px solid #c3e6cb;
    color: #155724;
}

.status-pending {
    background-color: #fff8e1;
    border: 1px solid #ffeaa7;
    color: #856404;
}

.status-not-found {
    background-color: #fdecea;
    border: 1px solid #f5c6cb;
    color: #721c24;
}

.status-icon {
    font-size: 2.2rem;
    margin-bottom: 10px;
}

.back-btn-wrapper {
    margin-top: 15px;
    margin-left: 20px;
}

.mainpage-btn {
    display: inline-block;
    background: #transparent;
    color: #2e7d32;
    border: 1.5px solid #2e7d32;
    border-radius: 20px;
    padding: 6px 24px;
    font-size: 17px;
    font-weight: 500;
    text-transform: none;
    text-decoration: none;
    transition: all 0.14s;
    box-shadow: none;
    outline: none;
}

.mainpage-btn:hover,
.mainpage-btn:active,
.mainpage-btn:focus {
    background: #2e7d32;
    color: #fff;
    text-decoration: none;
}


@media (max-width: 576px) {
    .status-card {
        padding: 30px 20px;
    }

    .status-title {
        font-size: 1.6rem;
    }

    .status-subtitle {
        font-size: 0.95rem;
    }

    .status-icon {
        font-size: 2rem;
    }

    .btn-success {
        width: 100%;
        padding: 12px;
    }
}
	    </style>
	</head>
	<body>
		<!-- Navbar -->
		<nav class="navbar navbar-expand-lg">
		    <div class="container-fluid">
		        <!-- Brand -->
		        <a class="navbar-brand d-flex align-items-center" href="index.jsp">
		            <img src="images/cartIcon.png" width="30" style="margin-right: 8px;" />GreenCart</a>
		
		        <!-- Toggler for mobile -->
		        <button class="navbar-toggler bg-light" type="button" data-bs-toggle="collapse" data-bs-target="#navbarContent">
		            <span class="navbar-toggler-icon"></span>
		        </button>
		
		        <!-- Collapsible content -->
		        <div class="collapse navbar-collapse" id="navbarContent">
		            <!-- Nav Links -->
		            <ul class="navbar-nav ms-auto mb-2 mb-lg-0">
		                <li class="nav-item"><a class="nav-link" href="login.jsp" title="Login to your account">Login</a></li>
		                <li class="nav-item"><a class="nav-link" href="register.jsp" title="Register a new account">Register</a></li>
		            </ul>
		        </div>
		    </div>
		</nav>
		
		<!-- Status Check Content -->
		<div class="status-container">
		    <div class="status-card">
		        <h1 class="status-title">Check Registration Status</h1>
		        <p class="status-subtitle">Enter your username to check your farmer registration approval status</p>
		
		        <form method="post" action="checkstatus">
		            <div class="mb-4">
		                <label for="username" class="form-label">Username</label>
		                <input type="text" class="form-control" id="username" name="username" 
		                       placeholder="Enter your username" required 
		                       value="<%= request.getParameter("username") != null ? request.getParameter("username") : "" %>">
		            </div>
		            <button type="submit" class="btn btn-success">Check Status</button>
		        </form>
		
		        <%
		            String error = (String) request.getAttribute("error");
		            if (error != null) {
		        %>
		                <div class="status-result status-not-found">
		                    <div class="status-icon">⚠️</div>
		                    <h5>Error</h5>
		                    <p><%= error %></p>
		                </div>
		        <%
		            }
		            
		            String status = (String) request.getAttribute("status");
		            String username = (String) request.getAttribute("username");
		            String farmerName = (String) request.getAttribute("farmerName");
		            
		            if (status != null && username != null) {
		                if ("approved".equals(status)) {
		        %>
		                    <div class="status-result status-approved">
		                        <div class="status-icon">✅</div>
		                        <h5>Congratulations, <%= farmerName %>!</h5>
		                        <p><strong>Status: APPROVED</strong></p>
		                        <p>Your farmer registration has been approved. You can now login.</p>
		                        <a href="login.jsp" class="btn btn-success mt-3">Login Now</a>
		                    </div>
		        <%
		                } else if ("pending".equals(status)) {
		        %>
		                    <div class="status-result status-pending">
		                        <div class="status-icon">⏳</div>
		                        <h5>Hello, <%= farmerName %>!</h5>
		                        <p><strong>Status: PENDING</strong></p>
		                        <p>Your farmer registration is currently under review by our admin team.</p>
		                        <p>You will be notified once your application is processed.</p>
		                    </div>
		        <%
		                } else if ("not_found".equals(status)) {
		        %>
		                    <div class="status-result status-not-found">
		                        <div class="status-icon">❌</div>
		                        <h5>User Not Found</h5>
		                        <p>No registration found for username: <strong><%= username %></strong></p>
		                        <p>Please check your username or register as a farmer if you haven't already.</p>
		                        <a href="register.jsp" class="btn btn-success mt-3">Register Now</a>
		                    </div>
		        <%
		                } else if ("rejected".equals(status)) {
		        %>
		                    <div class="status-result status-not-found">
		                        <div class="status-icon">⚠️</div>
		                      	<h5>Hello, <%= farmerName %>!</h5>
		                        <p><strong>Status: REJECTED</strong></p>
		                        <p>Your farmer registration has been rejected.</p>
		                        <p>Sorry for the inconvenience.</p>
		                    </div>
		        <%
		                }
		        %>
		         <%
		                } else if ("error".equals(status)) {
		        %>
		                    <div class="status-result status-not-found">
		                        <div class="status-icon">⚠️</div>
		                        <h5>Error</h5>
		                        <p>An error occurred while checking your status. Please try again later.</p>
		                    </div>
		        <%
		                }
		        %>
		    </div>
		</div>
		
		<!-- Include Sticky Help Component -->
		<jsp:include page="sticky-help.jsp" />
		
		<!-- Bootstrap JS -->
		<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
	</body>
</html> 
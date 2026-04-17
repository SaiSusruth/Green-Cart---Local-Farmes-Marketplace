<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
	<head>
	    <meta charset="UTF-8" />
	    <title>GreenCart - Login</title>
	    <meta name="viewport" content="width=device-width, initial-scale=1" />
	    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
	    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;600&display=swap" rel="stylesheet" />
	    
	    <style>
	        * {
	            box-sizing: border-box;
	            margin: 0;
	            padding: 0;
	        }
	        body {
	            font-family: 'Inter', sans-serif;
	            background-color: #f0fff0;
	            height: 100vh;
	            overflow: hidden;
	        }
	        .container-login {
	            display: flex;
	            height: 100vh;
	        }
	        .left-panel {
	            flex: 1;
	            background-color: white;
	            display: flex;
	            justify-content: center;
	            align-items: center;
	            position: relative;
	            padding: 40px;
	        }
	        .login-form {
	            width: 100%;
	            max-width: 400px;
	        }
	        .login-form h2 {
	            text-align: center;
	            color: #2e7d32;
	            margin-bottom: 25px;
	            font-weight: 600;
	        }
	        .form-label {
	            font-weight: 500;
	            color: #2e7d32;
	        }
	        .form-control:focus, .form-select:focus {
	            border-color: #2e7d32;
	            box-shadow: 0 0 0 0.2rem rgba(46, 125, 50, 0.25);
	        }
	        .btn-success {
	            background-color: #2e7d32;
	            border-color: #2e7d32;
	            font-weight: 500;
	        }
	        .btn-success:hover {
	            background-color: #27662b;
	        }
	        .text-center a {
	            color: #2e7d32;
	            text-decoration: none;
	            font-weight: 500;
	        }
	        .text-center a:hover {
	            text-decoration: underline;
	        }
	        .back-btn {
	            position: absolute;
	            top: 20px;
	            left: 20px;
	            background-color: transparent;
	            border: 2px solid #2e7d32;
	            color: #2e7d32;
	            border-radius: 25px;
	            padding: 6px 16px;
	            font-weight: 500;
	            text-decoration: none;
	            transition: 0.3s ease;
	        }
	        .back-btn:hover {
	            background-color: #2e7d32;
	            color: white;
	        }
	        .right-panel {
	            flex: 1;
	            background: linear-gradient(135deg, #2e7d32, #66bb6a);
	            color: white;
	            display: flex;
	            flex-direction: column;
	            justify-content: center;
	            align-items: center;
	            padding: 40px;
	        }
	        .right-panel h1 {
	            font-size: 48px;
	            font-weight: 700;
	        }
	        .right-panel p {
	            font-size: 18px;
	            margin-top: 15px;
	        }
	    </style>
	</head>
	<body>
	    <div class="container-login">
	        <div class="left-panel">
	            <a href="index.jsp" class="back-btn">Home Page</a>
	            <form class="login-form" action="login" method="post">
	                <h2>Login</h2>
	                
	                <!-- Error Message Display -->
	                <%
	                    String error = (String) request.getAttribute("error");
	                    if (error != null) {
	                %>
	                    <div class="alert alert-danger alert-dismissible fade show" role="alert">
	                        <%= error %>
	                        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
	                    </div>
	                <%
	                    }
	                %>
	
	                <div class="mb-3">
	                    <label for="usertype" class="form-label">Login As</label>
	                    <select class="form-select" id="usertype" name="usertype" required>
	                        <option value="">-- Select Role --</option>
	                        <option value="farmer">Farmer</option>
	                        <option value="customer">Customer</option>
	                        <option value="admin">Admin</option>
	                    </select>
	                </div>
	
	                <div class="mb-3">
	                    <label for="username" class="form-label">Username</label>
	                    <input type="text" class="form-control" id="username" name="username" placeholder="Enter your username" required />
	                </div>
	
	                <div class="mb-3">
	                    <label for="password" class="form-label">Password</label>
	                    <input type="password" class="form-control" id="password" name="password" placeholder="Enter your password" required />
	                </div>
	
	                <button type="submit" class="btn btn-success w-100">Login</button>
	
	            </form>
	        </div>
	        <div class="right-panel">
	            <h1>Welcome Back</h1>
	            <p>Login to manage your GreenCart account</p>
	            <div class="mt-3">
				        <a href="register.jsp" style="color: white; font-weight: 500; text-decoration: underline;">Don't have an account? Register</a>
				</div>
	        </div>
	    </div>

	    <!-- Include Sticky Help Component -->
	    <jsp:include page="sticky-help.jsp" />

	    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
	</body>
</html>
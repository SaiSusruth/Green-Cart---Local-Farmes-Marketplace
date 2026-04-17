<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
	<head>
	    <meta charset="UTF-8" />
	    <title>GreenCart - Register</title>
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
			    min-height: 100vh;
			    overflow-y: auto;
			}
			
			.container-register {
			    display: flex;
			    min-height: 100vh;
			    flex-wrap: wrap;
			}
	        .left-panel {
	            flex: 1;
	            background: linear-gradient(135deg, #2e7d32, #66bb6a);
	            color: white;
	            display: flex;
	            flex-direction: column;
	            justify-content: center;
	            align-items: center;
	            padding: 40px;
	        }
	        .left-panel h1 {
	            font-size: 48px;
	            font-weight: 700;
	        }
	        .left-panel p {
	            font-size: 18px;
	            margin-top: 15px;
	        }
	        .right-panel {
	            flex: 1;
	            background-color: white;
	            display: flex;
	            justify-content: center;
	            align-items: center;
	            position: relative;
	            padding: 40px;
	        }
	        .register-form {
	            width: 100%;
	            max-width: 500px;
	        }
	        .register-form h2 {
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
	        .left-panel .back-btn {
			    border: 2px solid white;
			    color: white;
			}
			.left-panel .back-btn:hover {
			    background-color: white;
			    color: #2e7d32;
			}
	    </style>
	</head>
	<body>
	
	    <div class="container-register">
	        <div class="left-panel">
	        	<a href="index.jsp" class="back-btn">Home Page</a>
	            <h1>Create Account</h1>
	            <p>Join GreenCart to shop or sell local produce</p>
			    <div class="mt-3">
			        <a href="login.jsp" style="color: white; font-weight: 500; text-decoration: underline;">Already have an account? Login</a>
			    </div>
	 
	        </div>
	        <div class="right-panel">
	            <form class="register-form" action="register" method="post">
	                <h2>Register</h2>
	
	                <%
	                    String error = (String) request.getAttribute("error");
	                    if (error != null) {
	                %>
	                    <div class="alert alert-danger" role="alert">
	                        <%= error %>
	                    </div>
	                <%
	                    }
	                %>

	                <div class="mb-3">
	                    <label for="role" class="form-label">Register As</label>
	                    <select class="form-select" id="role" name="role" required>
	                        <option value="">-- Select Role --</option>
	                        <option value="Farmer">Farmer</option>
	                        <option value="Customer">Customer</option>
	                    </select>
	                </div>
	                
	                <div class="mb-3">
	                    <label for="fullname" class="form-label">Full Name</label>
	                    <input type="text" class="form-control" id="fullname" name="fullname" placeholder="Enter your full name" required />
	                </div>
	                
		            <div class="mb-3">
		                <label for="email" class="form-label">Email</label>
		                <input type="email" class="form-control" id="email" name="email" placeholder="you@example.com" required />
		             </div>
		
		             <div class="row">
		            	<div class="col-md-6 mb-3">
		                	<label for="mobile" class="form-label">Mobile</label>
		                	<input type="tel" class="form-control" id="mobile" name="mobile" placeholder="Enter mobile number" required />
		            	</div>
		            	<div class="col-md-6 mb-3">
							<label for="dob" class="form-label">Date of Birth</label>
							<input type="date" class="form-control" id="dob" name="dob" required />
						</div>
		            </div>
	                	
					<div class="mb-3">
						<label for="govtid" class="form-label">Govt Id</label>
						<input type="text" class="form-control" id="govtid" name="govtid" placeholder="Enter your government id" required />
					</div>
		                
	                <div class="mb-3">
	                    <label for="username" class="form-label">Username</label>
	                    <input type="text" class="form-control" id="username" name="username" placeholder="Choose a username" required />
	                </div>
		
					<div class="row">
						<div class="col-md-6 mb-3">
							<label for="password" class="form-label">Password</label>
							<input type="password" class="form-control" id="password" name="password" placeholder="Create password" required />
						</div>
						<div class="col-md-6 mb-3">
							<label for="confirmPassword" class="form-label">Confirm Password</label>
							<input type="password" class="form-control" id="confirmPassword" name="confirmPassword" placeholder="Re-enter password" required />
						</div>
					</div>
						
					<button type="submit" class="btn btn-success w-100">Register</button>
	            </form>
	        </div>
	    </div>

	    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
	</body>
</html>
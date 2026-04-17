<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Registration Success - GreenCart</title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
		html, body {
		    margin: 0;
		    padding: 0;
		    height: 100%;
		    overflow: hidden;
		    font-family: 'Inter', sans-serif;
		    background-color: #f0fff0;
		}
		
		.navbar {
		    background-color: #2e7d32;
		}
		
		.navbar-brand, .nav-link {
		    color: white !important;
		    font-weight: bold;
		    font-size: 1.05rem;
		}
		
		.success-container {
		    height: calc(100vh - 56px);
		    display: flex;
		    justify-content: center;
		    align-items: center;
		    padding: 0 10px;
		}
		
		.success-card {
		    background: white;
		    border-radius: 20px;
		    box-shadow: 0 8px 24px rgba(46, 125, 50, 0.15);
		    padding: 35px 40px;
		    text-align: center;
		    max-width: 580px;
		    width: 100%;
		}
		
		.success-icon {
		    width: 75px;
		    height: 75px;
		    background-color: #4caf50;
		    border-radius: 50%;
		    display: flex;
		    align-items: center;
		    justify-content: center;
		    margin: 0 auto 20px;
		    color: white;
		    font-size: 2rem;
		}
		
		.success-title {
		    color: #2e7d32;
		    font-size: 1.8rem;
		    font-weight: 700;
		    margin-bottom: 15px;
		}
		
		.success-message {
		    color: #444;
		    font-size: 1.15rem;
		    line-height: 1.6;
		    margin-bottom: 20px;
		}
		
		.status-info {
		    background-color: #f8f9fa;
		    border-left: 5px solid #2e7d32;
		    padding: 18px 22px;
		    border-radius: 10px;
		    margin-bottom: 18px;
		    font-size: 1.05rem;
		    color: #444;
		}
		
		.status-info h5 {
		    color: #2e7d32;
		    font-size: 1.15rem;
		    font-weight: 600;
		    margin-bottom: 10px;
		}
		
		.steps h6 {
		    font-size: 1.05rem;
		    color: #2e7d32;
		    margin-bottom: 10px;
		}
		
		.steps ol {
		    font-size: 1.05rem;
		    padding-left: 22px;
		    text-align: left;
		    color: #444;
		    margin-bottom: 0;
		}
		
		.steps li {
		    margin-bottom: 6px;
		}
		
		.btn-home {
		    background-color: #2e7d32;
		    color: white;
		    padding: 12px 32px;
		    border-radius: 24px;
		    text-decoration: none;
		    font-weight: 600;
		    transition: all 0.3s ease;
		    font-size: 1.05rem;
		    display: inline-block;
		}
		
		.btn-home:hover {
		    background-color: #1b5e20;
		    color: white;
		    text-decoration: none;
		    transform: translateY(-1px);
		}
    </style>
</head>
<body>
    <!-- Navbar -->
    <nav class="navbar navbar-expand-lg">
        <div class="container-fluid">
            <a class="navbar-brand d-flex align-items-center" href="index.jsp">
                <img src="images/cartIcon.png" width="30" style="margin-right: 8px;" />GreenCart</a>
            <button class="navbar-toggler bg-light" type="button" data-bs-toggle="collapse" data-bs-target="#navbarContent">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="navbarContent">
                <ul class="navbar-nav ms-auto mb-2 mb-lg-0">
                    <li class="nav-item"><a class="nav-link" href="login.jsp">Login</a></li>
                    <li class="nav-item"><a class="nav-link" href="register.jsp">Register</a></li>
                </ul>
            </div>
        </div>
    </nav>

    <!-- Success Content -->
    <div class="success-container">
        <div class="success-card">
            <div class="success-icon">✓</div>

            <h1 class="success-title">Registration Successful!</h1>

            <p class="success-message">
                Thank you for registering with GreenCart! Your account has been created successfully.
            </p>

            <div class="status-info">
                <h5>📋 Approval Status: Pending</h5>
                <p>Your registration is under review by our admin team. </p>

                <div class="steps">
                    <h6>To check your approval status:</h6>
                    <ol>
                        <li>Click <strong>"Need Help?"</strong></li>
                        <li>Select <strong>"Know Your Status"</strong></li>
                        <li>Enter your <strong>username</strong></li>
                        <li>View your current status</li>
                    </ol>
                </div>
            </div>

            <a href="index.jsp" class="btn-home">Go to Home Page</a>
        </div>
    </div>

    <!-- Include Sticky Help Component -->
    <jsp:include page="sticky-help.jsp" />

    <!-- Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
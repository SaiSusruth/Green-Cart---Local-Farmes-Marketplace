<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    String adminUser = (String) session.getAttribute("username");
    String userType = (String) session.getAttribute("userType");

    if (adminUser == null || !"admin".equals(userType)) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Admin Dashboard - GreenCart</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <!-- Bootstrap CSS + Google Fonts -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap" rel="stylesheet">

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

        /* Container Styling */
        .container {
            padding: 0 20px;
        }

        .dashboard-header {
            background: linear-gradient(135deg, #1e5c1e 0%, #2e7d32 50%, #388e3c 100%);
            color: white;
            padding: 30px 20px;
            text-align: center;
            border-radius: 0 0 25px 25px;
            box-shadow: 0 4px 10px rgba(0,0,0,0.1);
        }
        .dashboard-header h1 {
            font-weight: 600;
            margin-bottom: 10px;
        }
        .card {
            border: none;
            border-radius: 20px;
            transition: transform 0.2s ease;
        }
        .card:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 20px rgba(0, 128, 0, 0.15);
        }
        .card-title {
            font-weight: 600;
        }
        .dashboard-section {
            padding: 40px 20px;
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
                        <a class="nav-link active" href="admindashboard.jsp">
                            Dashboard
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="farmerapproval">
                            Farmer Approval
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="adminOrders.jsp">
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

    <div class="dashboard-header">
        <h1>Welcome Admin, <%= adminUser %> 🛠️</h1>
        <p>GreenCart Control Panel</p>
    </div>

    <div class="container dashboard-section">
        <div class="row g-4">

            <!-- Farmer Approval -->
            <div class="col-md-4">
                <div class="card h-100 text-center p-4 bg-white">
                    <div class="card-body">
                        <h5 class="card-title">Farmer Approval</h5>
                        <p class="card-text">Review and approve registered farmers.</p>
                        <a href="farmerapproval" class="btn btn-success">Review Farmers</a>
                    </div>
                </div>
            </div>

            <!-- Delivery Approval -->
            <div class="col-md-4">
                <div class="card h-100 text-center p-4 bg-white">
                    <div class="card-body">
                        <h5 class="card-title">Delivery Approval</h5>
                        <p class="card-text">Approve deliveries and update status.</p>
                        <a href="adminOrders.jsp" class="btn btn-success">Review Delivery</a>
                    </div>
                </div>
            </div>

            <!-- Solve Queries -->
            <div class="col-md-4">
                <div class="card h-100 text-center p-4 bg-white">
                    <div class="card-body">
                        <h5 class="card-title">Solve Queries</h5>
                        <p class="card-text">Respond to customer &amp; farmer inquiries.</p>
                        <a href="raisequeries.jsp" class="btn btn-success">View Queries</a>
                    </div>
                </div>
            </div>

        </div>
    </div>

    <!-- Include Sticky Help Component -->
    <jsp:include page="sticky-help.jsp" />

    <!-- Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>

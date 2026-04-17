<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.GreenCart.Model.FarmerApprovalModel" %>
<%@ page import="java.util.List" %>
<%
    String userType = (String) session.getAttribute("userType");
    if (userType == null || !userType.equals("admin")) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Farmer Approvals - GreenCart</title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    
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
        
        .container {
            margin-top: 30px;
            margin-bottom: 30px;
        }
        
        .card {
            border: none;
            border-radius: 15px;
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
            background-color: white;
        }
        
        .card-header {
            background-color: #2e7d32;
            color: white;
            border-radius: 15px 15px 0 0 !important;
            font-weight: bold;
        }
        
        .table {
            margin-bottom: 0;
        }
        
        .table th {
            background-color: #f8f9fa;
            border-top: none;
            font-weight: 600;
            color: #2e7d32;
        }
        
        .btn-approve {
            background-color: #28a745;
            color: white;
            border: none;
            padding: 5px 15px;
            border-radius: 5px;
            font-size: 0.9rem;
        }
        
        .btn-reject {
            background-color: #dc3545;
            color: white;
            border: none;
            padding: 5px 15px;
            border-radius: 5px;
            font-size: 0.9rem;
        }
        
        .no-farmers {
            text-align: center;
            padding: 40px;
            color: #6c757d;
            font-size: 1.1rem;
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
                        <a class="nav-link active" href="farmerapproval">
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

    <div class="container">
        <div class="row justify-content-center">
            <div class="col-12">
                <div class="card">
                    <div class="card-header">
                        <h4 class="mb-0">Pending Farmer Approvals</h4>
                    </div>
                    <div class="card-body">
                        <!-- Message Display -->
                        <%
                            String message = (String) request.getAttribute("message");
                            String messageType = (String) request.getAttribute("messageType");
                            if (message != null) {
                        %>
                            <div class="alert alert-<%= messageType.equals("success") ? "success" : "danger" %> alert-dismissible fade show" role="alert">
                                <%= message %>
                                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                            </div>
                        <%
                            }
                        %>
                        
                        <%
                       		@SuppressWarnings("unchecked")
                            List<FarmerApprovalModel> farmers =  (List<FarmerApprovalModel>) request.getAttribute("unapprovedFarmers");
                            if (farmers != null && !farmers.isEmpty()) {
                        %>
                        <div class="table-responsive">
                            <table class="table table-hover">
                                <thead>
                                    <tr>
                                        <th>Farmer ID</th>
                                        <th>Name</th>
                                        <th>Mobile No</th>
                                        <th>Email</th>
                                        <th>DOB</th>
                                        <th>Gov ID</th>
                                        <th>Username</th>
                                        <th>Status</th>
                                        <th>Actions</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <%
                                        for (FarmerApprovalModel f : farmers) {
                                    %>
                                    <tr>
                                        <td><%= f.getFid() %></td>
                                        <td><%= f.getName() %></td>
                                        <td><%= f.getMobileNo() %></td>
                                        <td><%= f.getEmail() %></td>
                                        <td><%= f.getDob() %></td>
                                        <td><%= f.getGovId() %></td>
                                        <td><%= f.getUsername() %></td>
                                        <td><span class="badge bg-warning text-dark"><%= f.getIsApproved() %></span></td>
                                        <td>
                                            <form method="post" action="farmeraction" style="display: inline;">
                                                <input type="hidden" name="farmerId" value="<%= f.getFid() %>">
                                                <input type="hidden" name="action" value="approve">
                                                <button type="submit" class="btn-approve me-2" onclick="return confirm('Are you sure you want to approve this farmer?')">Approve</button>
                                            </form>
                                            <form method="post" action="farmeraction" style="display: inline;">
                                                <input type="hidden" name="farmerId" value="<%= f.getFid() %>">
                                                <input type="hidden" name="action" value="reject">
                                                <button type="submit" class="btn-reject" onclick="return confirm('Are you sure you want to reject this farmer?')">Reject</button>
                                            </form>
                                        </td>
                                    </tr>
                                    <% } %>
                                </tbody>
                            </table>
                        </div>
                        <% } else { %>
                            <div class="no-farmers">
                                <i class="fas fa-check-circle" style="font-size: 3rem; color: #28a745; margin-bottom: 20px;"></i>
                                <h5>No Pending Approvals</h5>
                                <p>All farmers have been processed or there are no pending approvals at this time.</p>
                            </div>
                        <%  } %>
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

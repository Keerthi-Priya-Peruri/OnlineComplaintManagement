<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Municipal Complaint Management System</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <style>
        .hero-section {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 80px 0;
        }
        .feature-card {
            transition: transform 0.3s ease;
            border: none;
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
        }
        .feature-card:hover {
            transform: translateY(-5px);
        }
        .status-badge {
            font-size: 0.8rem;
            padding: 0.4rem 0.8rem;
        }
        .priority-high { background-color: #dc3545; }
        .priority-medium { background-color: #ffc107; }
        .priority-low { background-color: #28a745; }
        .priority-urgent { background-color: #6f42c1; }
    </style>
</head>
<body>
    <!-- Navigation -->
    <nav class="navbar navbar-expand-lg navbar-dark bg-dark">
        <div class="container">
            <a class="navbar-brand" href="/">
                <i class="fas fa-city me-2"></i>Municipal Complaints
            </a>
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav me-auto">
                    <li class="nav-item">
                        <a class="nav-link" href="/"><i class="fas fa-home me-1"></i>Home</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="/complaints/new"><i class="fas fa-plus me-1"></i>New Complaint</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="/complaints/my"><i class="fas fa-list me-1"></i>My Complaints</a>
                    </li>
                </ul>
                <ul class="navbar-nav">
                    <li class="nav-item">
                        <a class="nav-link" href="http://localhost:8081/login"><i class="fas fa-sign-in-alt me-1"></i>Login</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="http://localhost:8081/register"><i class="fas fa-user-plus me-1"></i>Register</a>
                    </li>
                </ul>
            </div>
        </div>
    </nav>

    <!-- Hero Section -->
    <section class="hero-section">
        <div class="container text-center">
            <h1 class="display-4 fw-bold mb-4">
                <i class="fas fa-exclamation-triangle me-3"></i>
                Municipal Complaint Management System
            </h1>
            <p class="lead mb-4">Report issues, track progress, and help improve your community</p>
            <div class="d-flex justify-content-center gap-3">
                <a href="/complaints/new" class="btn btn-light btn-lg">
                    <i class="fas fa-plus me-2"></i>Report New Issue
                </a>
                <a href="/complaints/my" class="btn btn-outline-light btn-lg">
                    <i class="fas fa-list me-2"></i>View My Complaints
                </a>
            </div>
        </div>
    </section>

    <!-- Features Section -->
    <section class="py-5">
        <div class="container">
            <h2 class="text-center mb-5">How It Works</h2>
            <div class="row g-4">
                <div class="col-md-4">
                    <div class="card feature-card h-100 text-center">
                        <div class="card-body">
                            <div class="mb-3">
                                <i class="fas fa-edit fa-3x text-primary"></i>
                            </div>
                            <h5 class="card-title">1. Report Issue</h5>
                            <p class="card-text">Submit a detailed complaint about municipal issues like water, roads, sanitation, etc.</p>
                        </div>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="card feature-card h-100 text-center">
                        <div class="card-body">
                            <div class="mb-3">
                                <i class="fas fa-cogs fa-3x text-warning"></i>
                            </div>
                            <h5 class="card-title">2. Track Progress</h5>
                            <p class="card-text">Monitor the status of your complaint as it gets assigned and processed by staff.</p>
                        </div>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="card feature-card h-100 text-center">
                        <div class="card-body">
                            <div class="mb-3">
                                <i class="fas fa-check-circle fa-3x text-success"></i>
                            </div>
                            <h5 class="card-title">3. Get Resolved</h5>
                            <p class="card-text">Receive updates and notifications when your complaint is resolved.</p>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Recent Complaints Section -->
    <section class="py-5 bg-light">
        <div class="container">
            <h2 class="text-center mb-5">Recent Complaints</h2>
            <div class="row">
                <div class="col-12">
                    <c:if test="${empty recentComplaints}">
                        <div class="text-center py-5">
                            <i class="fas fa-inbox fa-3x text-muted mb-3"></i>
                            <h5 class="text-muted">No complaints yet</h5>
                            <p class="text-muted">Be the first to report an issue in your community!</p>
                            <a href="/complaints/new" class="btn btn-primary">
                                <i class="fas fa-plus me-2"></i>Report Issue
                            </a>
                        </div>
                    </c:if>
                    <c:if test="${not empty recentComplaints}">
                        <div class="table-responsive">
                            <table class="table table-hover">
                                <thead class="table-dark">
                                    <tr>
                                        <th>Title</th>
                                        <th>Category</th>
                                        <th>Location</th>
                                        <th>Priority</th>
                                        <th>Status</th>
                                        <th>Created</th>
                                        <th>Action</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:forEach items="${recentComplaints}" var="complaint">
                                        <tr>
                                            <td>
                                                <strong>${complaint.title}</strong>
                                                <br><small class="text-muted">${complaint.description}</small>
                                            </td>
                                            <td>
                                                <span class="badge bg-info">${complaint.category}</span>
                                            </td>
                                            <td>${complaint.location}</td>
                                            <td>
                                                <c:choose>
                                                    <c:when test="${complaint.priority == 'URGENT'}">
                                                        <span class="badge priority-urgent">${complaint.priority}</span>
                                                    </c:when>
                                                    <c:when test="${complaint.priority == 'HIGH'}">
                                                        <span class="badge priority-high">${complaint.priority}</span>
                                                    </c:when>
                                                    <c:when test="${complaint.priority == 'MEDIUM'}">
                                                        <span class="badge priority-medium">${complaint.priority}</span>
                                                    </c:when>
                                                    <c:otherwise>
                                                        <span class="badge priority-low">${complaint.priority}</span>
                                                    </c:otherwise>
                                                </c:choose>
                                            </td>
                                            <td>
                                                <c:choose>
                                                    <c:when test="${complaint.status == 'NEW'}">
                                                        <span class="badge bg-primary status-badge">${complaint.status}</span>
                                                    </c:when>
                                                    <c:when test="${complaint.status == 'IN_PROGRESS'}">
                                                        <span class="badge bg-warning status-badge">${complaint.status}</span>
                                                    </c:when>
                                                    <c:when test="${complaint.status == 'RESOLVED'}">
                                                        <span class="badge bg-success status-badge">${complaint.status}</span>
                                                    </c:when>
                                                    <c:otherwise>
                                                        <span class="badge bg-secondary status-badge">${complaint.status}</span>
                                                    </c:otherwise>
                                                </c:choose>
                                            </td>
                                            <td>
                                                <fmt:formatDate value="${complaint.createdAt}" pattern="MMM dd, yyyy"/>
                                            </td>
                                            <td>
                                                <a href="/complaints/${complaint.id}" class="btn btn-sm btn-outline-primary">
                                                    <i class="fas fa-eye me-1"></i>View
                                                </a>
                                            </td>
                                        </tr>
                                    </c:forEach>
                                </tbody>
                            </table>
                        </div>
                    </c:if>
                </div>
            </div>
        </div>
    </section>

    <!-- Footer -->
    <footer class="bg-dark text-light py-4">
        <div class="container text-center">
            <p>&copy; 2024 Municipal Complaint Management System. All rights reserved.</p>
            <p class="mb-0">
                <i class="fas fa-phone me-2"></i>Emergency: 911 | 
                <i class="fas fa-envelope me-2"></i>Email: complaints@municipality.gov
            </p>
        </div>
    </footer>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
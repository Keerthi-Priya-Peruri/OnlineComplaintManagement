<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Complaints - Municipal Complaint System</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <style>
        .page-header {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 60px 0;
        }
        .complaint-card {
            transition: transform 0.3s ease, box-shadow 0.3s ease;
            border: none;
            border-radius: 10px;
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
        }
        .complaint-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 8px 25px rgba(0, 0, 0, 0.15);
        }
        .status-badge {
            font-size: 0.8rem;
            padding: 0.4rem 0.8rem;
        }
        .priority-high { background-color: #dc3545; }
        .priority-medium { background-color: #ffc107; color: #000; }
        .priority-low { background-color: #28a745; }
        .priority-urgent { background-color: #6f42c1; }
        .empty-state {
            background: linear-gradient(135deg, #f5f7fa 0%, #c3cfe2 100%);
            border-radius: 15px;
            padding: 60px 20px;
        }
        .stats-card {
            background: white;
            border-radius: 10px;
            padding: 20px;
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
            text-align: center;
        }
        .stats-number {
            font-size: 2rem;
            font-weight: bold;
            color: #667eea;
        }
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
                        <a class="nav-link active" href="/complaints/my"><i class="fas fa-list me-1"></i>My Complaints</a>
                    </li>
                </ul>
            </div>
        </div>
    </nav>

    <!-- Page Header -->
    <section class="page-header">
        <div class="container text-center">
            <h1 class="display-5 fw-bold mb-3">
                <i class="fas fa-list me-3"></i>My Complaints
            </h1>
            <p class="lead mb-0">Track the status and progress of all your submitted complaints</p>
        </div>
    </section>

    <!-- Content Section -->
    <section class="py-5">
        <div class="container">
            <c:if test="${not empty success}">
                <div class="alert alert-success alert-dismissible fade show" role="alert">
                    <i class="fas fa-check-circle me-2"></i>${success}
                    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                </div>
            </c:if>
            
            <c:if test="${not empty error}">
                <div class="alert alert-danger alert-dismissible fade show" role="alert">
                    <i class="fas fa-exclamation-circle me-2"></i>${error}
                    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                </div>
            </c:if>

            <!-- Statistics Row -->
            <div class="row mb-4">
                <div class="col-md-3">
                    <div class="stats-card">
                        <i class="fas fa-clipboard-list fa-2x text-primary mb-2"></i>
                        <div class="stats-number">${complaints.size()}</div>
                        <div class="text-muted">Total Complaints</div>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="stats-card">
                        <i class="fas fa-clock fa-2x text-warning mb-2"></i>
                        <div class="stats-number">
                            <c:set var="newCount" value="0"/>
                            <c:forEach items="${complaints}" var="complaint">
                                <c:if test="${complaint.status == 'NEW'}">
                                    <c:set var="newCount" value="${newCount + 1}"/>
                                </c:if>
                            </c:forEach>
                            ${newCount}
                        </div>
                        <div class="text-muted">New</div>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="stats-card">
                        <i class="fas fa-cogs fa-2x text-info mb-2"></i>
                        <div class="stats-number">
                            <c:set var="inProgressCount" value="0"/>
                            <c:forEach items="${complaints}" var="complaint">
                                <c:if test="${complaint.status == 'IN_PROGRESS'}">
                                    <c:set var="inProgressCount" value="${inProgressCount + 1}"/>
                                </c:if>
                            </c:forEach>
                            ${inProgressCount}
                        </div>
                        <div class="text-muted">In Progress</div>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="stats-card">
                        <i class="fas fa-check-circle fa-2x text-success mb-2"></i>
                        <div class="stats-number">
                            <c:set var="resolvedCount" value="0"/>
                            <c:forEach items="${complaints}" var="complaint">
                                <c:if test="${complaint.status == 'RESOLVED'}">
                                    <c:set var="resolvedCount" value="${resolvedCount + 1}"/>
                                </c:if>
                            </c:forEach>
                            ${resolvedCount}
                        </div>
                        <div class="text-muted">Resolved</div>
                    </div>
                </div>
            </div>

            <!-- Complaints List -->
            <c:if test="${empty complaints}">
                <div class="empty-state text-center">
                    <i class="fas fa-inbox fa-4x text-muted mb-4"></i>
                    <h3 class="text-muted mb-3">No Complaints Yet</h3>
                    <p class="text-muted mb-4">You haven't submitted any complaints yet. Start helping improve your community by reporting issues!</p>
                    <a href="/complaints/new" class="btn btn-primary btn-lg">
                        <i class="fas fa-plus me-2"></i>Submit Your First Complaint
                    </a>
                </div>
            </c:if>

            <c:if test="${not empty complaints}">
                <div class="row">
                    <c:forEach items="${complaints}" var="complaint">
                        <div class="col-lg-6 mb-4">
                            <div class="card complaint-card h-100">
                                <div class="card-header bg-transparent border-0">
                                    <div class="d-flex justify-content-between align-items-start">
                                        <h5 class="card-title mb-1">${complaint.title}</h5>
                                        <div class="d-flex gap-2">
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
                                        </div>
                                    </div>
                                </div>
                                
                                <div class="card-body">
                                    <p class="card-text text-muted mb-3">${complaint.description}</p>
                                    
                                    <div class="row mb-3">
                                        <div class="col-6">
                                            <small class="text-muted">
                                                <i class="fas fa-tags me-1"></i>Category
                                            </small>
                                            <div class="fw-bold">${complaint.category}</div>
                                        </div>
                                        <div class="col-6">
                                            <small class="text-muted">
                                                <i class="fas fa-map-marker-alt me-1"></i>Location
                                            </small>
                                            <div class="fw-bold">${complaint.location}</div>
                                        </div>
                                    </div>
                                    
                                    <c:if test="${not empty complaint.departmentName}">
                                        <div class="mb-3">
                                            <small class="text-muted">
                                                <i class="fas fa-building me-1"></i>Assigned Department
                                            </small>
                                            <div class="fw-bold text-info">${complaint.departmentName}</div>
                                        </div>
                                    </c:if>
                                    
                                    <c:if test="${not empty complaint.assignedStaffName}">
                                        <div class="mb-3">
                                            <small class="text-muted">
                                                <i class="fas fa-user me-1"></i>Assigned Staff
                                            </small>
                                            <div class="fw-bold text-primary">${complaint.assignedStaffName}</div>
                                        </div>
                                    </c:if>
                                    
                                    <c:if test="${not empty complaint.resolutionNotes}">
                                        <div class="mb-3">
                                            <small class="text-muted">
                                                <i class="fas fa-comment me-1"></i>Resolution Notes
                                            </small>
                                            <div class="fw-bold text-success">${complaint.resolutionNotes}</div>
                                        </div>
                                    </c:if>
                                    
                                    <div class="row text-muted small mb-3">
                                        <div class="col-6">
                                            <i class="fas fa-calendar-plus me-1"></i>
                                            Created: <fmt:formatDate value="${complaint.createdAt}" pattern="MMM dd, yyyy"/>
                                        </div>
                                        <div class="col-6">
                                            <i class="fas fa-calendar-check me-1"></i>
                                            Updated: <fmt:formatDate value="${complaint.updatedAt}" pattern="MMM dd, yyyy"/>
                                        </div>
                                    </div>
                                    
                                    <c:if test="${complaint.status == 'RESOLVED' && not empty complaint.resolvedAt}">
                                        <div class="alert alert-success small mb-0">
                                            <i class="fas fa-check-circle me-2"></i>
                                            Resolved on <fmt:formatDate value="${complaint.resolvedAt}" pattern="MMM dd, yyyy"/>
                                        </div>
                                    </c:if>
                                </div>
                                
                                <div class="card-footer bg-transparent border-0">
                                    <div class="d-flex justify-content-between align-items-center">
                                        <a href="/complaints/${complaint.id}" class="btn btn-outline-primary btn-sm">
                                            <i class="fas fa-eye me-1"></i>View Details
                                        </a>
                                        <c:if test="${complaint.status != 'RESOLVED'}">
                                            <span class="text-muted small">
                                                <i class="fas fa-clock me-1"></i>
                                                <c:choose>
                                                    <c:when test="${complaint.status == 'NEW'}">Awaiting assignment</c:when>
                                                    <c:when test="${complaint.status == 'IN_PROGRESS'}">Work in progress</c:when>
                                                    <c:otherwise>Processing</c:otherwise>
                                                </c:choose>
                                            </span>
                                        </c:if>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </c:forEach>
                </div>
            </c:if>
        </div>
    </section>

    <!-- Footer -->
    <footer class="bg-dark text-light py-4">
        <div class="container text-center">
            <p>&copy; 2024 Municipal Complaint Management System. All rights reserved.</p>
        </div>
    </footer>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
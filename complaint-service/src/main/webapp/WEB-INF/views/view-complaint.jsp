<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>View Complaint - ${complaint.title}</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
    <style>
        .complaint-header {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 2rem 0;
            margin-bottom: 2rem;
        }
        .status-badge {
            font-size: 0.9rem;
            padding: 0.5rem 1rem;
            border-radius: 20px;
            font-weight: 600;
        }
        .priority-badge {
            font-size: 0.8rem;
            padding: 0.4rem 0.8rem;
            border-radius: 15px;
            font-weight: 600;
        }
        .complaint-card {
            border: none;
            border-radius: 15px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.1);
            transition: transform 0.3s ease;
        }
        .complaint-card:hover {
            transform: translateY(-5px);
        }
        .info-section {
            background: #f8f9fa;
            border-radius: 10px;
            padding: 1.5rem;
            margin-bottom: 1.5rem;
        }
        .action-buttons {
            position: sticky;
            top: 20px;
        }
        .timeline-item {
            position: relative;
            padding-left: 2rem;
            margin-bottom: 1rem;
        }
        .timeline-item::before {
            content: '';
            position: absolute;
            left: 0;
            top: 0.5rem;
            width: 12px;
            height: 12px;
            background: #007bff;
            border-radius: 50%;
        }
        .timeline-item::after {
            content: '';
            position: absolute;
            left: 5px;
            top: 1.2rem;
            width: 2px;
            height: calc(100% - 0.7rem);
            background: #e9ecef;
        }
        .timeline-item:last-child::after {
            display: none;
        }
    </style>
</head>
<body>
    <!-- Navigation -->
    <nav class="navbar navbar-expand-lg navbar-dark bg-dark">
        <div class="container">
            <a class="navbar-brand" href="/">
                <i class="fas fa-city me-2"></i>Municipality Complaints
            </a>
            <div class="navbar-nav ms-auto">
                <a class="nav-link" href="/"><i class="fas fa-home me-1"></i>Home</a>
                <a class="nav-link" href="/complaints/new"><i class="fas fa-plus me-1"></i>New Complaint</a>
                <a class="nav-link" href="/complaints/my"><i class="fas fa-list me-1"></i>My Complaints</a>
                <a class="nav-link" href="http://localhost:8081/login"><i class="fas fa-sign-in-alt me-1"></i>Login</a>
            </div>
        </div>
    </nav>

    <!-- Complaint Header -->
    <div class="complaint-header">
        <div class="container">
            <div class="row align-items-center">
                <div class="col-md-8">
                    <h1 class="mb-2">
                        <i class="fas fa-exclamation-triangle me-2"></i>${complaint.title}
                    </h1>
                    <p class="mb-0 opacity-75">
                        <i class="fas fa-user me-1"></i>Filed by ${complaint.citizenName}
                        <span class="mx-2">•</span>
                        <i class="fas fa-calendar me-1"></i>
                        <fmt:formatDate value="${complaint.createdAt}" pattern="MMM dd, yyyy 'at' hh:mm a"/>
                    </p>
                </div>
                <div class="col-md-4 text-md-end">
                    <span class="status-badge bg-${complaint.status == 'NEW' ? 'primary' : complaint.status == 'IN_PROGRESS' ? 'warning' : complaint.status == 'RESOLVED' ? 'success' : complaint.status == 'CLOSED' ? 'secondary' : 'danger'}">
                        <i class="fas fa-${complaint.status == 'NEW' ? 'clock' : complaint.status == 'IN_PROGRESS' ? 'cog' : complaint.status == 'RESOLVED' ? 'check' : complaint.status == 'CLOSED' ? 'archive' : 'times'} me-1"></i>
                        ${complaint.status}
                    </span>
                    <br class="d-md-none">
                    <span class="priority-badge bg-${complaint.priority == 'LOW' ? 'success' : complaint.priority == 'MEDIUM' ? 'warning' : complaint.priority == 'HIGH' ? 'danger' : 'dark'} mt-2 d-inline-block">
                        <i class="fas fa-${complaint.priority == 'LOW' ? 'arrow-down' : complaint.priority == 'MEDIUM' ? 'minus' : complaint.priority == 'HIGH' ? 'arrow-up' : 'exclamation-triangle'} me-1"></i>
                        ${complaint.priority} Priority
                    </span>
                </div>
            </div>
        </div>
    </div>

    <div class="container">
        <div class="row">
            <!-- Main Content -->
            <div class="col-lg-8">
                <!-- Complaint Details -->
                <div class="card complaint-card mb-4">
                    <div class="card-body">
                        <h5 class="card-title">
                            <i class="fas fa-info-circle me-2 text-primary"></i>Complaint Details
                        </h5>
                        <hr>
                        <div class="row">
                            <div class="col-md-6">
                                <p><strong>Category:</strong> 
                                    <span class="badge bg-info">${complaint.category}</span>
                                </p>
                                <p><strong>Location:</strong> 
                                    <i class="fas fa-map-marker-alt me-1 text-danger"></i>${complaint.location}
                                </p>
                                <p><strong>Description:</strong></p>
                                <div class="bg-light p-3 rounded">
                                    ${complaint.description}
                                </div>
                            </div>
                            <div class="col-md-6">
                                <p><strong>Department:</strong> 
                                    <c:if test="${not empty complaint.departmentName}">
                                        <span class="badge bg-secondary">${complaint.departmentName}</span>
                                    </c:if>
                                    <c:if test="${empty complaint.departmentName}">
                                        <span class="text-muted">Not assigned</span>
                                    </c:if>
                                </p>
                                <p><strong>Assigned Staff:</strong> 
                                    <c:if test="${not empty complaint.assignedStaffName}">
                                        <i class="fas fa-user-tie me-1"></i>${complaint.assignedStaffName}
                                    </c:if>
                                    <c:if test="${empty complaint.assignedStaffName}">
                                        <span class="text-muted">Not assigned</span>
                                    </c:if>
                                </p>
                                <p><strong>Created:</strong> 
                                    <fmt:formatDate value="${complaint.createdAt}" pattern="MMM dd, yyyy 'at' hh:mm a"/>
                                </p>
                                <c:if test="${not empty complaint.updatedAt}">
                                    <p><strong>Last Updated:</strong> 
                                        <fmt:formatDate value="${complaint.updatedAt}" pattern="MMM dd, yyyy 'at' hh:mm a"/>
                                    </p>
                                </c:if>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Resolution Notes -->
                <c:if test="${not empty complaint.resolutionNotes}">
                    <div class="card complaint-card mb-4">
                        <div class="card-body">
                            <h5 class="card-title">
                                <i class="fas fa-clipboard-check me-2 text-success"></i>Resolution Notes
                            </h5>
                            <hr>
                            <div class="bg-success bg-opacity-10 p-3 rounded border-start border-success border-4">
                                ${complaint.resolutionNotes}
                            </div>
                            <c:if test="${not empty complaint.resolvedAt}">
                                <small class="text-muted mt-2 d-block">
                                    <i class="fas fa-calendar-check me-1"></i>
                                    Resolved on <fmt:formatDate value="${complaint.resolvedAt}" pattern="MMM dd, yyyy 'at' hh:mm a"/>
                                </small>
                            </c:if>
                        </div>
                    </div>
                </c:if>

                <!-- Timeline -->
                <div class="card complaint-card">
                    <div class="card-body">
                        <h5 class="card-title">
                            <i class="fas fa-history me-2 text-info"></i>Complaint Timeline
                        </h5>
                        <hr>
                        <div class="timeline-item">
                            <strong>Complaint Filed</strong>
                            <p class="text-muted mb-0">
                                <fmt:formatDate value="${complaint.createdAt}" pattern="MMM dd, yyyy 'at' hh:mm a"/>
                            </p>
                        </div>
                        <c:if test="${not empty complaint.updatedAt && complaint.updatedAt != complaint.createdAt}">
                            <div class="timeline-item">
                                <strong>Status Updated</strong>
                                <p class="text-muted mb-0">
                                    <fmt:formatDate value="${complaint.updatedAt}" pattern="MMM dd, yyyy 'at' hh:mm a"/>
                                </p>
                            </div>
                        </c:if>
                        <c:if test="${not empty complaint.resolvedAt}">
                            <div class="timeline-item">
                                <strong>Complaint Resolved</strong>
                                <p class="text-muted mb-0">
                                    <fmt:formatDate value="${complaint.resolvedAt}" pattern="MMM dd, yyyy 'at' hh:mm a"/>
                                </p>
                            </div>
                        </c:if>
                    </div>
                </div>
            </div>

            <!-- Sidebar -->
            <div class="col-lg-4">
                <div class="action-buttons">
                    <!-- Citizen Actions -->
                    <c:if test="${userRoles.contains('CITIZEN') && complaint.citizenId == userId}">
                        <div class="card complaint-card mb-3">
                            <div class="card-body">
                                <h6 class="card-title">
                                    <i class="fas fa-user me-2 text-primary"></i>Citizen Actions
                                </h6>
                                <div class="d-grid gap-2">
                                    <a href="/complaints/${complaint.id}/edit" class="btn btn-outline-primary">
                                        <i class="fas fa-edit me-1"></i>Edit Complaint
                                    </a>
                                    <button class="btn btn-outline-info" onclick="shareComplaint()">
                                        <i class="fas fa-share me-1"></i>Share
                                    </button>
                                </div>
                            </div>
                        </div>
                    </c:if>

                    <!-- Staff/Admin Actions -->
                    <c:if test="${userRoles.contains('STAFF') || userRoles.contains('ADMIN')}">
                        <div class="card complaint-card mb-3">
                            <div class="card-body">
                                <h6 class="card-title">
                                    <i class="fas fa-tools me-2 text-warning"></i>Staff Actions
                                </h6>
                                <div class="d-grid gap-2">
                                    <a href="/complaints/${complaint.id}/edit" class="btn btn-warning">
                                        <i class="fas fa-edit me-1"></i>Update Status
                                    </a>
                                    <button class="btn btn-success" onclick="markResolved()">
                                        <i class="fas fa-check me-1"></i>Mark Resolved
                                    </button>
                                    <button class="btn btn-info" onclick="assignDepartment()">
                                        <i class="fas fa-building me-1"></i>Assign Department
                                    </button>
                                </div>
                            </div>
                        </div>
                    </c:if>

                    <!-- Quick Info -->
                    <div class="card complaint-card">
                        <div class="card-body">
                            <h6 class="card-title">
                                <i class="fas fa-info-circle me-2 text-info"></i>Quick Info
                            </h6>
                            <ul class="list-unstyled mb-0">
                                <li class="mb-2">
                                    <i class="fas fa-hashtag me-2 text-muted"></i>
                                    <strong>ID:</strong> #${complaint.id}
                                </li>
                                <li class="mb-2">
                                    <i class="fas fa-user me-2 text-muted"></i>
                                    <strong>Citizen:</strong> ${complaint.citizenName}
                                </li>
                                <li class="mb-2">
                                    <i class="fas fa-envelope me-2 text-muted"></i>
                                    <strong>Email:</strong> ${complaint.citizenEmail}
                                </li>
                                <li class="mb-2">
                                    <i class="fas fa-phone me-2 text-muted"></i>
                                    <strong>Phone:</strong> ${complaint.citizenPhone}
                                </li>
                                <li>
                                    <i class="fas fa-clock me-2 text-muted"></i>
                                    <strong>Age:</strong> 
                                    <c:set var="now" value="<%=new java.util.Date()%>" />
                                    <c:set var="diffInMillis" value="${now.time - complaint.createdAt.time}" />
                                    <c:set var="diffInDays" value="${diffInMillis / (1000 * 60 * 60 * 24)}" />
                                    <c:choose>
                                        <c:when test="${diffInDays < 1}">Today</c:when>
                                        <c:when test="${diffInDays < 2}">Yesterday</c:when>
                                        <c:otherwise><fmt:formatNumber value="${diffInDays}" maxFractionDigits="0" /> days ago</c:otherwise>
                                    </c:choose>
                                </li>
                            </ul>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Footer -->
    <footer class="bg-dark text-light text-center py-4 mt-5">
        <div class="container">
            <p class="mb-0">
                <i class="fas fa-city me-2"></i>Municipality Complaint Management System
                <span class="mx-2">•</span>
                <i class="fas fa-phone me-1"></i>Emergency: 911
                <span class="mx-2">•</span>
                <i class="fas fa-envelope me-1"></i>support@municipality.gov
            </p>
        </div>
    </footer>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        function shareComplaint() {
            if (navigator.share) {
                navigator.share({
                    title: 'Complaint: ${complaint.title}',
                    text: 'Check out this complaint filed with the municipality',
                    url: window.location.href
                });
            } else {
                // Fallback for browsers that don't support Web Share API
                navigator.clipboard.writeText(window.location.href).then(() => {
                    alert('Complaint URL copied to clipboard!');
                });
            }
        }

        function markResolved() {
            if (confirm('Are you sure you want to mark this complaint as resolved?')) {
                // This would typically make an API call to update the status
                alert('Complaint marked as resolved!');
            }
        }

        function assignDepartment() {
            // This would typically open a modal or redirect to assignment page
            alert('Department assignment feature coming soon!');
        }
    </script>
</body>
</html>
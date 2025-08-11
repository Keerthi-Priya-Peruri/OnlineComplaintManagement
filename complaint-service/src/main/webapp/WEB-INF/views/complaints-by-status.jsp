<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Complaints by Status - ${status}</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
    <style>
        .status-header {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 2rem 0;
            margin-bottom: 2rem;
        }
        .status-badge {
            font-size: 1.2rem;
            padding: 0.75rem 1.5rem;
            border-radius: 25px;
            font-weight: 600;
        }
        .complaint-card {
            border: none;
            border-radius: 15px;
            box-shadow: 0 5px 20px rgba(0,0,0,0.1);
            transition: all 0.3s ease;
            margin-bottom: 1.5rem;
        }
        .complaint-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 30px rgba(0,0,0,0.15);
        }
        .priority-badge {
            font-size: 0.8rem;
            padding: 0.4rem 0.8rem;
            border-radius: 15px;
            font-weight: 600;
        }
        .filter-section {
            background: #f8f9fa;
            border-radius: 15px;
            padding: 1.5rem;
            margin-bottom: 2rem;
            border: 1px solid #e9ecef;
        }
        .stats-card {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            border-radius: 15px;
            padding: 1.5rem;
            text-align: center;
            margin-bottom: 1rem;
        }
        .stats-number {
            font-size: 2.5rem;
            font-weight: 700;
            margin-bottom: 0.5rem;
        }
        .stats-label {
            font-size: 0.9rem;
            opacity: 0.9;
        }
        .action-buttons {
            position: sticky;
            top: 20px;
        }
        .empty-state {
            text-align: center;
            padding: 3rem 1rem;
            color: #6c757d;
        }
        .empty-state i {
            font-size: 4rem;
            margin-bottom: 1rem;
            opacity: 0.5;
        }
        .sort-dropdown .dropdown-toggle::after {
            margin-left: 0.5rem;
        }
        .bulk-actions {
            background: #e3f2fd;
            border-radius: 10px;
            padding: 1rem;
            margin-bottom: 1rem;
            border: 1px solid #bbdefb;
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

    <!-- Status Header -->
    <div class="status-header">
        <div class="container">
            <div class="row align-items-center">
                <div class="col-md-8">
                    <h1 class="mb-2">
                        <i class="fas fa-filter me-2"></i>Complaints by Status
                    </h1>
                    <p class="mb-0 opacity-75">
                        <i class="fas fa-chart-bar me-1"></i>Manage and track complaints in ${status} status
                    </p>
                </div>
                <div class="col-md-4 text-md-end">
                    <span class="status-badge bg-${status == 'NEW' ? 'primary' : status == 'IN_PROGRESS' ? 'warning' : status == 'RESOLVED' ? 'success' : status == 'CLOSED' ? 'secondary' : 'danger'}">
                        <i class="fas fa-${status == 'NEW' ? 'clock' : status == 'IN_PROGRESS' ? 'cog' : status == 'RESOLVED' ? 'check' : status == 'CLOSED' ? 'archive' : 'times'} me-1"></i>
                        ${status}
                    </span>
                </div>
            </div>
        </div>
    </div>

    <div class="container">
        <!-- Statistics Row -->
        <div class="row mb-4">
            <div class="col-md-3">
                <div class="stats-card">
                    <div class="stats-number">${complaints.size()}</div>
                    <div class="stats-label">Total Complaints</div>
                </div>
            </div>
            <div class="col-md-3">
                <div class="stats-card" style="background: linear-gradient(135deg, #ff6b6b 0%, #ee5a24 100%);">
                    <div class="stats-number">
                        <c:set var="urgentCount" value="0" />
                        <c:forEach var="complaint" items="${complaints}">
                            <c:if test="${complaint.priority == 'URGENT'}">
                                <c:set var="urgentCount" value="${urgentCount + 1}" />
                            </c:if>
                        </c:forEach>
                        ${urgentCount}
                    </div>
                    <div class="stats-label">Urgent Priority</div>
                </div>
            </div>
            <div class="col-md-3">
                <div class="stats-card" style="background: linear-gradient(135deg, #4ecdc4 0%, #44a08d 100%);">
                    <div class="stats-number">
                        <c:set var="highCount" value="0" />
                        <c:forEach var="complaint" items="${complaints}">
                            <c:if test="${complaint.priority == 'HIGH'}">
                                <c:set var="highCount" value="${highCount + 1}" />
                            </c:if>
                        </c:forEach>
                        ${highCount}
                    </div>
                    <div class="stats-label">High Priority</div>
                </div>
            </div>
            <div class="col-md-3">
                <div class="stats-card" style="background: linear-gradient(135deg, #a8edea 0%, #fed6e3 100%);">
                    <div class="stats-number">
                        <c:set var="avgAge" value="0" />
                        <c:forEach var="complaint" items="${complaints}">
                            <c:set var="now" value="<%=new java.util.Date()%>" />
                            <c:set var="diffInMillis" value="${now.time - complaint.createdAt.time}" />
                            <c:set var="diffInDays" value="${diffInMillis / (1000 * 60 * 60 * 24)}" />
                            <c:set var="avgAge" value="${avgAge + diffInDays}" />
                        </c:forEach>
                        <c:if test="${complaints.size() > 0}">
                            <fmt:formatNumber value="${avgAge / complaints.size()}" maxFractionDigits="1" />
                        </c:if>
                        <c:if test="${complaints.size() == 0}">0</c:if>
                    </div>
                    <div class="stats-label">Avg Age (Days)</div>
                </div>
            </div>
        </div>

        <!-- Filters and Actions -->
        <div class="filter-section">
            <div class="row align-items-center">
                <div class="col-md-6">
                    <h6 class="mb-3">
                        <i class="fas fa-filter me-2 text-primary"></i>Filters & Search
                    </h6>
                    <div class="input-group">
                        <input type="text" class="form-control" id="searchInput" placeholder="Search complaints...">
                        <button class="btn btn-outline-primary" type="button" onclick="searchComplaints()">
                            <i class="fas fa-search"></i>
                        </button>
                    </div>
                </div>
                <div class="col-md-6 text-md-end">
                    <div class="d-flex gap-2 justify-content-md-end">
                        <div class="dropdown sort-dropdown">
                            <button class="btn btn-outline-secondary dropdown-toggle" type="button" data-bs-toggle="dropdown">
                                <i class="fas fa-sort me-1"></i>Sort By
                            </button>
                            <ul class="dropdown-menu">
                                <li><a class="dropdown-item" href="#" onclick="sortComplaints('createdAt', 'desc')">Newest First</a></li>
                                <li><a class="dropdown-item" href="#" onclick="sortComplaints('createdAt', 'asc')">Oldest First</a></li>
                                <li><a class="dropdown-item" href="#" onclick="sortComplaints('priority', 'desc')">Priority (High to Low)</a></li>
                                <li><a class="dropdown-item" href="#" onclick="sortComplaints('priority', 'asc')">Priority (Low to High)</a></li>
                            </ul>
                        </div>
                        <button class="btn btn-outline-info" onclick="exportComplaints()">
                            <i class="fas fa-download me-1"></i>Export
                        </button>
                    </div>
                </div>
            </div>
        </div>

        <!-- Bulk Actions (Staff/Admin Only) -->
        <c:if test="${userRoles.contains('STAFF') || userRoles.contains('ADMIN')}">
            <div class="bulk-actions">
                <div class="row align-items-center">
                    <div class="col-md-6">
                        <div class="form-check">
                            <input class="form-check-input" type="checkbox" id="selectAll" onchange="toggleSelectAll()">
                            <label class="form-check-label" for="selectAll">
                                <strong>Select All Complaints</strong>
                            </label>
                        </div>
                    </div>
                    <div class="col-md-6 text-md-end">
                        <div class="btn-group" role="group">
                            <button class="btn btn-warning btn-sm" onclick="bulkUpdateStatus('IN_PROGRESS')">
                                <i class="fas fa-play me-1"></i>Mark In Progress
                            </button>
                            <button class="btn btn-success btn-sm" onclick="bulkUpdateStatus('RESOLVED')">
                                <i class="fas fa-check me-1"></i>Mark Resolved
                            </button>
                            <button class="btn btn-info btn-sm" onclick="bulkAssignDepartment()">
                                <i class="fas fa-building me-1"></i>Assign Department
                            </button>
                        </div>
                    </div>
                </div>
            </div>
        </c:if>

        <!-- Complaints List -->
        <div class="row">
            <div class="col-lg-9">
                <c:if test="${empty complaints}">
                    <div class="empty-state">
                        <i class="fas fa-inbox"></i>
                        <h4>No complaints found</h4>
                        <p class="text-muted">There are no complaints with ${status} status at the moment.</p>
                        <a href="/complaints/new" class="btn btn-primary">
                            <i class="fas fa-plus me-1"></i>File New Complaint
                        </a>
                    </div>
                </c:if>

                <c:forEach var="complaint" items="${complaints}">
                    <div class="complaint-card card">
                        <div class="card-body">
                            <div class="row">
                                <div class="col-md-8">
                                    <div class="d-flex align-items-start mb-2">
                                        <h5 class="card-title mb-0 me-3">
                                            <a href="/complaints/${complaint.id}" class="text-decoration-none">
                                                ${complaint.title}
                                            </a>
                                        </h5>
                                        <span class="priority-badge bg-${complaint.priority == 'LOW' ? 'success' : complaint.priority == 'MEDIUM' ? 'warning' : complaint.priority == 'HIGH' ? 'danger' : 'dark'}">
                                            ${complaint.priority}
                                        </span>
                                    </div>
                                    
                                    <p class="card-text text-muted mb-2">
                                        <i class="fas fa-map-marker-alt me-1 text-danger"></i>${complaint.location}
                                        <span class="mx-2">•</span>
                                        <i class="fas fa-tag me-1 text-info"></i>${complaint.category}
                                    </p>
                                    
                                    <p class="card-text">${complaint.description}</p>
                                    
                                    <div class="d-flex align-items-center text-muted small">
                                        <span class="me-3">
                                            <i class="fas fa-user me-1"></i>${complaint.citizenName}
                                        </span>
                                        <span class="me-3">
                                            <i class="fas fa-calendar me-1"></i>
                                            <fmt:formatDate value="${complaint.createdAt}" pattern="MMM dd, yyyy"/>
                                        </span>
                                        <c:if test="${not empty complaint.departmentName}">
                                            <span>
                                                <i class="fas fa-building me-1"></i>${complaint.departmentName}
                                            </span>
                                        </c:if>
                                    </div>
                                </div>
                                
                                <div class="col-md-4">
                                    <div class="d-flex flex-column gap-2">
                                        <c:if test="${userRoles.contains('STAFF') || userRoles.contains('ADMIN')}">
                                            <div class="form-check">
                                                <input class="form-check-input complaint-checkbox" type="checkbox" 
                                                       value="${complaint.id}" onchange="updateBulkActions()">
                                                <label class="form-check-label small">Select for bulk action</label>
                                            </div>
                                        </c:if>
                                        
                                        <a href="/complaints/${complaint.id}" class="btn btn-outline-primary btn-sm">
                                            <i class="fas fa-eye me-1"></i>View Details
                                        </a>
                                        
                                        <c:if test="${userRoles.contains('STAFF') || userRoles.contains('ADMIN')}">
                                            <a href="/complaints/${complaint.id}/edit" class="btn btn-warning btn-sm">
                                                <i class="fas fa-edit me-1"></i>Edit
                                            </a>
                                        </c:if>
                                        
                                        <c:if test="${complaint.citizenId == userId}">
                                            <a href="/complaints/${complaint.id}/edit" class="btn btn-outline-secondary btn-sm">
                                                <i class="fas fa-edit me-1"></i>Edit
                                            </a>
                                        </c:if>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </c:forEach>
            </div>

            <!-- Sidebar -->
            <div class="col-lg-3">
                <div class="action-buttons">
                    <!-- Quick Actions -->
                    <div class="card complaint-card mb-3">
                        <div class="card-body">
                            <h6 class="card-title">
                                <i class="fas fa-bolt me-2 text-primary"></i>Quick Actions
                            </h6>
                            <div class="d-grid gap-2">
                                <a href="/complaints/new" class="btn btn-primary">
                                    <i class="fas fa-plus me-1"></i>New Complaint
                                </a>
                                <a href="/complaints/my" class="btn btn-outline-secondary">
                                    <i class="fas fa-list me-1"></i>My Complaints
                                </a>
                                <a href="/" class="btn btn-outline-info">
                                    <i class="fas fa-home me-1"></i>Dashboard
                                </a>
                            </div>
                        </div>
                    </div>

                    <!-- Status Navigation -->
                    <div class="card complaint-card mb-3">
                        <div class="card-body">
                            <h6 class="card-title">
                                <i class="fas fa-filter me-2 text-info"></i>Filter by Status
                            </h6>
                            <div class="d-grid gap-2">
                                <a href="/complaints/status/NEW" class="btn btn-outline-primary btn-sm ${status == 'NEW' ? 'active' : ''}">
                                    <i class="fas fa-clock me-1"></i>New
                                </a>
                                <a href="/complaints/status/IN_PROGRESS" class="btn btn-outline-warning btn-sm ${status == 'IN_PROGRESS' ? 'active' : ''}">
                                    <i class="fas fa-cog me-1"></i>In Progress
                                </a>
                                <a href="/complaints/status/RESOLVED" class="btn btn-outline-success btn-sm ${status == 'RESOLVED' ? 'active' : ''}">
                                    <i class="fas fa-check me-1"></i>Resolved
                                </a>
                                <a href="/complaints/status/CLOSED" class="btn btn-outline-secondary btn-sm ${status == 'CLOSED' ? 'active' : ''}">
                                    <i class="fas fa-archive me-1"></i>Closed
                                </a>
                                <a href="/complaints/status/REJECTED" class="btn btn-outline-danger btn-sm ${status == 'REJECTED' ? 'active' : ''}">
                                    <i class="fas fa-times me-1"></i>Rejected
                                </a>
                            </div>
                        </div>
                    </div>

                    <!-- Category Filter -->
                    <div class="card complaint-card">
                        <div class="card-body">
                            <h6 class="card-title">
                                <i class="fas fa-tags me-2 text-warning"></i>Filter by Category
                            </h6>
                            <div class="d-grid gap-2">
                                <button class="btn btn-outline-info btn-sm" onclick="filterByCategory('WATER')">Water Works</button>
                                <button class="btn btn-outline-info btn-sm" onclick="filterByCategory('SANITATION')">Sanitation</button>
                                <button class="btn btn-outline-info btn-sm" onclick="filterByCategory('ROADS')">Roads</button>
                                <button class="btn btn-outline-info btn-sm" onclick="filterByCategory('ELECTRICITY')">Electricity</button>
                                <button class="btn btn-outline-info btn-sm" onclick="filterByCategory('WASTE')">Waste</button>
                                <button class="btn btn-outline-info btn-sm" onclick="filterByCategory('OTHER')">Other</button>
                            </div>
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
        // Search functionality
        function searchComplaints() {
            const searchTerm = document.getElementById('searchInput').value.toLowerCase();
            const complaintCards = document.querySelectorAll('.complaint-card');
            
            complaintCards.forEach(card => {
                const title = card.querySelector('.card-title').textContent.toLowerCase();
                const description = card.querySelector('.card-text').textContent.toLowerCase();
                const location = card.querySelector('.fa-map-marker-alt').parentNode.textContent.toLowerCase();
                
                if (title.includes(searchTerm) || description.includes(searchTerm) || location.includes(searchTerm)) {
                    card.style.display = 'block';
                } else {
                    card.style.display = 'none';
                }
            });
        }

        // Sort functionality
        function sortComplaints(field, direction) {
            const complaintCards = Array.from(document.querySelectorAll('.complaint-card'));
            
            complaintCards.sort((a, b) => {
                let aValue, bValue;
                
                if (field === 'createdAt') {
                    aValue = new Date(a.querySelector('.fa-calendar').parentNode.textContent.trim());
                    bValue = new Date(b.querySelector('.fa-calendar').parentNode.textContent.trim());
                } else if (field === 'priority') {
                    const priorityOrder = { 'URGENT': 4, 'HIGH': 3, 'MEDIUM': 2, 'LOW': 1 };
                    aValue = priorityOrder[a.querySelector('.priority-badge').textContent.trim()];
                    bValue = priorityOrder[b.querySelector('.priority-badge').textContent.trim()];
                }
                
                if (direction === 'asc') {
                    return aValue > bValue ? 1 : -1;
                } else {
                    return aValue < bValue ? 1 : -1;
                }
            });
            
            const container = document.querySelector('.col-lg-9');
            complaintCards.forEach(card => container.appendChild(card));
        }

        // Bulk actions
        function toggleSelectAll() {
            const selectAll = document.getElementById('selectAll');
            const checkboxes = document.querySelectorAll('.complaint-checkbox');
            
            checkboxes.forEach(checkbox => {
                checkbox.checked = selectAll.checked;
            });
            
            updateBulkActions();
        }

        function updateBulkActions() {
            const checkboxes = document.querySelectorAll('.complaint-checkbox:checked');
            const bulkActions = document.querySelector('.bulk-actions');
            
            if (checkboxes.length > 0) {
                bulkActions.style.display = 'block';
            } else {
                bulkActions.style.display = 'none';
            }
        }

        function bulkUpdateStatus(newStatus) {
            const checkboxes = document.querySelectorAll('.complaint-checkbox:checked');
            const complaintIds = Array.from(checkboxes).map(cb => cb.value);
            
            if (complaintIds.length === 0) {
                alert('Please select complaints to update.');
                return;
            }
            
            if (confirm(`Are you sure you want to mark ${complaintIds.length} complaint(s) as ${newStatus}?`)) {
                // This would typically make an API call to update the status
                alert(`${complaintIds.length} complaint(s) updated to ${newStatus}!`);
                
                // Uncheck all checkboxes
                checkboxes.forEach(cb => cb.checked = false);
                document.getElementById('selectAll').checked = false;
                updateBulkActions();
            }
        }

        function bulkAssignDepartment() {
            const checkboxes = document.querySelectorAll('.complaint-checkbox:checked');
            const complaintIds = Array.from(checkboxes).map(cb => cb.value);
            
            if (complaintIds.length === 0) {
                alert('Please select complaints to assign.');
                return;
            }
            
            // This would typically open a modal for department selection
            alert(`Department assignment feature coming soon for ${complaintIds.length} complaint(s)!`);
        }

        function filterByCategory(category) {
            const complaintCards = document.querySelectorAll('.complaint-card');
            
            complaintCards.forEach(card => {
                const cardCategory = card.querySelector('.fa-tag').parentNode.textContent.trim();
                
                if (category === 'ALL' || cardCategory === category) {
                    card.style.display = 'block';
                } else {
                    card.style.display = 'none';
                }
            });
        }

        function exportComplaints() {
            // This would typically generate and download a CSV/Excel file
            alert('Export functionality coming soon!');
        }

        // Initialize bulk actions visibility
        document.addEventListener('DOMContentLoaded', function() {
            updateBulkActions();
        });
    </script>
</body>
</html>
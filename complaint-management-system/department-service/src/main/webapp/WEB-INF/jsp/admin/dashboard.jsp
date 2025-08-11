<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<div class="d-flex justify-content-between flex-wrap flex-md-nowrap align-items-center pt-3 pb-2 mb-3 border-bottom">
    <h1 class="h2">
        <i class="fas fa-tachometer-alt"></i>
        Admin Dashboard
    </h1>
    <div class="btn-toolbar mb-2 mb-md-0">
        <div class="btn-group me-2">
            <a href="/departments/new" class="btn btn-sm btn-primary">
                <i class="fas fa-plus"></i> New Department
            </a>
            <a href="/staff/new" class="btn btn-sm btn-outline-primary">
                <i class="fas fa-user-plus"></i> New Staff
            </a>
        </div>
        <a href="/admin/reports" class="btn btn-sm btn-outline-secondary">
            <i class="fas fa-download"></i> Export Report
        </a>
    </div>
</div>

<!-- Statistics Cards -->
<div class="row mb-4">
    <div class="col-xl-3 col-md-6 mb-4">
        <div class="stats-card">
            <div class="d-flex justify-content-between">
                <div>
                    <div class="stats-number">${departmentStats.totalDepartments}</div>
                    <div class="stats-label">Total Departments</div>
                </div>
                <div class="align-self-center">
                    <i class="fas fa-building fa-2x opacity-75"></i>
                </div>
            </div>
        </div>
    </div>
    
    <div class="col-xl-3 col-md-6 mb-4">
        <div class="stats-card">
            <div class="d-flex justify-content-between">
                <div>
                    <div class="stats-number">${staffStats.totalStaff}</div>
                    <div class="stats-label">Total Staff</div>
                </div>
                <div class="align-self-center">
                    <i class="fas fa-users fa-2x opacity-75"></i>
                </div>
            </div>
        </div>
    </div>
    
    <div class="col-xl-3 col-md-6 mb-4">
        <div class="stats-card">
            <div class="d-flex justify-content-between">
                <div>
                    <div class="stats-number">${departmentStats.activeDepartments}</div>
                    <div class="stats-label">Active Departments</div>
                </div>
                <div class="align-self-center">
                    <i class="fas fa-check-circle fa-2x opacity-75"></i>
                </div>
            </div>
        </div>
    </div>
    
    <div class="col-xl-3 col-md-6 mb-4">
        <div class="stats-card">
            <div class="d-flex justify-content-between">
                <div>
                    <div class="stats-number">${staffStats.activeStaff}</div>
                    <div class="stats-label">Active Staff</div>
                </div>
                <div class="align-self-center">
                    <i class="fas fa-user-check fa-2x opacity-75"></i>
                </div>
            </div>
        </div>
    </div>
</div>

<!-- Quick Actions and Recent Activity -->
<div class="row">
    <!-- Quick Actions -->
    <div class="col-lg-6 mb-4">
        <div class="card">
            <div class="card-header">
                <h5 class="mb-0">
                    <i class="fas fa-bolt"></i> Quick Actions
                </h5>
            </div>
            <div class="card-body">
                <div class="row">
                    <div class="col-6 mb-3">
                        <a href="/departments/new" class="btn btn-outline-primary w-100">
                            <i class="fas fa-building"></i><br>
                            <small>New Department</small>
                        </a>
                    </div>
                    <div class="col-6 mb-3">
                        <a href="/staff/new" class="btn btn-outline-primary w-100">
                            <i class="fas fa-user-plus"></i><br>
                            <small>New Staff</small>
                        </a>
                    </div>
                    <div class="col-6 mb-3">
                        <a href="/departments/categories" class="btn btn-outline-info w-100">
                            <i class="fas fa-tags"></i><br>
                            <small>Manage Categories</small>
                        </a>
                    </div>
                    <div class="col-6 mb-3">
                        <a href="/admin/reports" class="btn btn-outline-success w-100">
                            <i class="fas fa-chart-bar"></i><br>
                            <small>View Reports</small>
                        </a>
                    </div>
                </div>
            </div>
        </div>
    </div>
    
    <!-- Department Categories Overview -->
    <div class="col-lg-6 mb-4">
        <div class="card">
            <div class="card-header">
                <h5 class="mb-0">
                    <i class="fas fa-chart-pie"></i> Departments by Category
                </h5>
            </div>
            <div class="card-body">
                <c:forEach var="category" items="${departmentStats.categories}">
                    <div class="d-flex justify-content-between align-items-center mb-2">
                        <span class="badge bg-primary">${category.name}</span>
                        <span class="fw-bold">${category.count}</span>
                    </div>
                    <div class="progress mb-3" style="height: 8px;">
                        <div class="progress-bar" role="progressbar" 
                             style="width: ${(category.count / departmentStats.totalDepartments) * 100}%"></div>
                    </div>
                </c:forEach>
            </div>
        </div>
    </div>
</div>

<!-- Recent Departments and Staff -->
<div class="row">
    <!-- Recent Departments -->
    <div class="col-lg-6 mb-4">
        <div class="card">
            <div class="card-header d-flex justify-content-between align-items-center">
                <h5 class="mb-0">
                    <i class="fas fa-building"></i> Recent Departments
                </h5>
                <a href="/departments" class="btn btn-sm btn-outline-primary">View All</a>
            </div>
            <div class="card-body">
                <c:if test="${not empty recentDepartments}">
                    <div class="list-group list-group-flush">
                        <c:forEach var="dept" items="${recentDepartments}" varStatus="status">
                            <div class="list-group-item d-flex justify-content-between align-items-center border-0 px-0">
                                <div>
                                    <h6 class="mb-1">${dept.name}</h6>
                                    <small class="text-muted">${dept.category} • ${dept.staffMembers.size()} staff</small>
                                </div>
                                <div>
                                    <a href="/departments/${dept.id}" class="btn btn-sm btn-outline-primary">
                                        <i class="fas fa-eye"></i>
                                    </a>
                                    <a href="/departments/${dept.id}/edit" class="btn btn-sm btn-outline-secondary">
                                        <i class="fas fa-edit"></i>
                                    </a>
                                </div>
                            </div>
                        </c:forEach>
                    </div>
                </c:if>
                <c:if test="${empty recentDepartments}">
                    <p class="text-muted text-center">No recent departments</p>
                </c:if>
            </div>
        </div>
    </div>
    
    <!-- Recent Staff -->
    <div class="col-lg-6 mb-4">
        <div class="card">
            <div class="card-header d-flex justify-content-between align-items-center">
                <h5 class="mb-0">
                    <i class="fas fa-users"></i> Recent Staff
                </h5>
                <a href="/staff" class="btn btn-sm btn-outline-primary">View All</a>
            </div>
            <div class="card-body">
                <c:if test="${not empty recentStaff}">
                    <div class="list-group list-group-flush">
                        <c:forEach var="staff" items="${recentStaff}" varStatus="status">
                            <div class="list-group-item d-flex justify-content-between align-items-center border-0 px-0">
                                <div>
                                    <h6 class="mb-1">${staff.fullName}</h6>
                                    <small class="text-muted">${staff.username} • ${staff.department.name}</small>
                                </div>
                                <div>
                                    <a href="/staff/${staff.id}" class="btn btn-sm btn-outline-primary">
                                        <i class="fas fa-eye"></i>
                                    </a>
                                    <a href="/staff/${staff.id}/edit" class="btn btn-sm btn-outline-secondary">
                                        <i class="fas fa-edit"></i>
                                    </a>
                                </div>
                            </div>
                        </c:forEach>
                    </div>
                </c:if>
                <c:if test="${empty recentStaff}">
                    <p class="text-muted text-center">No recent staff</p>
                </c:if>
            </div>
        </div>
    </div>
</div>

<!-- System Health and Status -->
<div class="row">
    <div class="col-12">
        <div class="card">
            <div class="card-header">
                <h5 class="mb-0">
                    <i class="fas fa-heartbeat"></i> System Status
                </h5>
            </div>
            <div class="card-body">
                <div class="row">
                    <div class="col-md-3 text-center">
                        <div class="mb-2">
                            <i class="fas fa-database fa-2x text-success"></i>
                        </div>
                        <h6>Database</h6>
                        <span class="badge bg-success">Connected</span>
                    </div>
                    <div class="col-md-3 text-center">
                        <div class="mb-2">
                            <i class="fas fa-server fa-2x text-success"></i>
                        </div>
                        <h6>Service</h6>
                        <span class="badge bg-success">Running</span>
                    </div>
                    <div class="col-md-3 text-center">
                        <div class="mb-2">
                            <i class="fas fa-network-wired fa-2x text-success"></i>
                        </div>
                        <h6>Eureka</h6>
                        <span class="badge bg-success">Connected</span>
                    </div>
                    <div class="col-md-3 text-center">
                        <div class="mb-2">
                            <i class="fas fa-shield-alt fa-2x text-success"></i>
                        </div>
                        <h6>Security</h6>
                        <span class="badge bg-success">Active</span>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<script>
// Dashboard specific JavaScript
document.addEventListener('DOMContentLoaded', function() {
    // Auto-refresh dashboard data every 30 seconds
    setInterval(function() {
        // You can implement AJAX calls here to refresh dashboard data
        console.log('Dashboard data refresh interval');
    }, 30000);
    
    // Initialize any dashboard-specific features
    console.log('Dashboard initialized');
});
</script>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<jsp:include page="../main-layout.jsp">
    <jsp:param name="title" value="View Department" />
    <jsp:param name="activeNav" value="departments" />
</jsp:include>

<jsp:attribute name="content">
    <div class="container-fluid">
        <div class="row">
            <div class="col-12">
                <div class="d-flex justify-content-between align-items-center mb-4">
                    <h1 class="h3 mb-0">
                        <i class="fas fa-building text-primary me-2"></i>
                        ${department.name}
                    </h1>
                    <div>
                        <c:if test="${userRoles.contains('ADMIN')}">
                            <a href="/departments/${department.id}/edit" class="btn btn-warning me-2">
                                <i class="fas fa-edit me-2"></i>Edit Department
                            </a>
                        </c:if>
                        <a href="/departments" class="btn btn-outline-secondary">
                            <i class="fas fa-arrow-left me-2"></i>Back to Departments
                        </a>
                    </div>
                </div>

                <div class="row">
                    <div class="col-lg-8">
                        <!-- Department Information Card -->
                        <div class="card shadow-sm mb-4">
                            <div class="card-header bg-primary text-white">
                                <h5 class="card-title mb-0">
                                    <i class="fas fa-info-circle me-2"></i>Department Information
                                </h5>
                            </div>
                            <div class="card-body">
                                <div class="row">
                                    <div class="col-md-6 mb-3">
                                        <label class="form-label fw-bold text-muted">Category</label>
                                        <div class="d-flex align-items-center">
                                            <span class="badge bg-secondary me-2">${department.category}</span>
                                        </div>
                                    </div>
                                    <div class="col-md-6 mb-3">
                                        <label class="form-label fw-bold text-muted">Status</label>
                                        <div>
                                            <span class="badge ${department.isActive ? 'bg-success' : 'bg-danger'}">
                                                ${department.isActive ? 'Active' : 'Inactive'}
                                            </span>
                                        </div>
                                    </div>
                                </div>

                                <div class="mb-3">
                                    <label class="form-label fw-bold text-muted">Description</label>
                                    <p class="mb-0">${department.description}</p>
                                </div>

                                <div class="row">
                                    <div class="col-md-6 mb-3">
                                        <label class="form-label fw-bold text-muted">Contact Email</label>
                                        <div>
                                            <a href="mailto:${department.email}" class="text-decoration-none">
                                                <i class="fas fa-envelope me-2"></i>${department.email}
                                            </a>
                                        </div>
                                    </div>
                                    <div class="col-md-6 mb-3">
                                        <label class="form-label fw-bold text-muted">Contact Phone</label>
                                        <div>
                                            <c:choose>
                                                <c:when test="${not empty department.phoneNumber}">
                                                    <a href="tel:${department.phoneNumber}" class="text-decoration-none">
                                                        <i class="fas fa-phone me-2"></i>${department.phoneNumber}
                                                    </a>
                                                </c:when>
                                                <c:otherwise>
                                                    <span class="text-muted">Not provided</span>
                                                </c:otherwise>
                                            </c:choose>
                                        </div>
                                    </div>
                                </div>

                                <c:if test="${not empty department.address}">
                                    <div class="mb-3">
                                        <label class="form-label fw-bold text-muted">Office Address</label>
                                        <div>
                                            <i class="fas fa-map-marker-alt me-2 text-danger"></i>${department.address}
                                        </div>
                                    </div>
                                </c:if>

                                <div class="row">
                                    <c:if test="${not empty department.operatingHours}">
                                        <div class="col-md-6 mb-3">
                                            <label class="form-label fw-bold text-muted">Operating Hours</label>
                                            <div>
                                                <i class="fas fa-clock me-2 text-info"></i>${department.operatingHours}
                                            </div>
                                        </div>
                                    </c:if>
                                    <c:if test="${not empty department.website}">
                                        <div class="col-md-6 mb-3">
                                            <label class="form-label fw-bold text-muted">Website</label>
                                            <div>
                                                <a href="${department.website}" target="_blank" class="text-decoration-none">
                                                    <i class="fas fa-globe me-2 text-primary"></i>Visit Website
                                                </a>
                                            </div>
                                        </div>
                                    </c:if>
                                </div>
                            </div>
                        </div>

                        <!-- Staff Members Card -->
                        <div class="card shadow-sm mb-4">
                            <div class="card-header bg-success text-white d-flex justify-content-between align-items-center">
                                <h5 class="card-title mb-0">
                                    <i class="fas fa-users me-2"></i>Staff Members (${department.staffMembers.size()})
                                </h5>
                                <c:if test="${userRoles.contains('ADMIN')}">
                                    <a href="/departments/${department.id}/staff/add" class="btn btn-light btn-sm">
                                        <i class="fas fa-plus me-2"></i>Add Staff
                                    </a>
                                </c:if>
                            </div>
                            <div class="card-body">
                                <c:choose>
                                    <c:when test="${not empty department.staffMembers}">
                                        <div class="table-responsive">
                                            <table class="table table-hover">
                                                <thead>
                                                    <tr>
                                                        <th>Name</th>
                                                        <th>Username</th>
                                                        <th>Email</th>
                                                        <th>Phone</th>
                                                        <th>Status</th>
                                                        <th>Actions</th>
                                                    </tr>
                                                </thead>
                                                <tbody>
                                                    <c:forEach items="${department.staffMembers}" var="staff">
                                                        <tr>
                                                            <td>
                                                                <div class="d-flex align-items-center">
                                                                    <div class="avatar-sm bg-primary text-white rounded-circle d-flex align-items-center justify-content-center me-2">
                                                                        ${staff.fullName.charAt(0)}
                                                                    </div>
                                                                    <span class="fw-bold">${staff.fullName}</span>
                                                                </div>
                                                            </td>
                                                            <td>
                                                                <code>${staff.username}</code>
                                                            </td>
                                                            <td>
                                                                <a href="mailto:${staff.email}" class="text-decoration-none">
                                                                    ${staff.email}
                                                                </a>
                                                            </td>
                                                            <td>
                                                                <c:choose>
                                                                    <c:when test="${not empty staff.phoneNumber}">
                                                                        <a href="tel:${staff.phoneNumber}" class="text-decoration-none">
                                                                            ${staff.phoneNumber}
                                                                        </a>
                                                                    </c:when>
                                                                    <c:otherwise>
                                                                        <span class="text-muted">-</span>
                                                                    </c:otherwise>
                                                                </c:choose>
                                                            </td>
                                                            <td>
                                                                <span class="badge ${staff.isActive ? 'bg-success' : 'bg-danger'}">
                                                                    ${staff.isActive ? 'Active' : 'Inactive'}
                                                                </span>
                                                            </td>
                                                            <td>
                                                                <div class="btn-group btn-group-sm">
                                                                    <a href="/staff/${staff.id}" class="btn btn-outline-info btn-sm">
                                                                        <i class="fas fa-eye"></i>
                                                                    </a>
                                                                    <c:if test="${userRoles.contains('ADMIN')}">
                                                                        <a href="/staff/${staff.id}/edit" class="btn btn-outline-warning btn-sm">
                                                                            <i class="fas fa-edit"></i>
                                                                        </a>
                                                                    </c:if>
                                                                </div>
                                                            </td>
                                                        </tr>
                                                    </c:forEach>
                                                </tbody>
                                            </table>
                                        </div>
                                    </c:when>
                                    <c:otherwise>
                                        <div class="text-center py-4">
                                            <i class="fas fa-users fa-3x text-muted mb-3"></i>
                                            <h6 class="text-muted">No staff members assigned</h6>
                                            <c:if test="${userRoles.contains('ADMIN')}">
                                                <a href="/departments/${department.id}/staff/add" class="btn btn-primary">
                                                    <i class="fas fa-plus me-2"></i>Add First Staff Member
                                                </a>
                                            </c:if>
                                        </div>
                                    </c:otherwise>
                                </c:choose>
                            </div>
                        </div>

                        <!-- Recent Activity Card -->
                        <div class="card shadow-sm">
                            <div class="card-header bg-info text-white">
                                <h5 class="card-title mb-0">
                                    <i class="fas fa-history me-2"></i>Recent Activity
                                </h5>
                            </div>
                            <div class="card-body">
                                <div class="timeline">
                                    <div class="timeline-item">
                                        <div class="timeline-marker bg-primary"></div>
                                        <div class="timeline-content">
                                            <h6 class="mb-1">Department Updated</h6>
                                            <p class="text-muted mb-0">Last modified on ${department.updatedAt}</p>
                                        </div>
                                    </div>
                                    <div class="timeline-item">
                                        <div class="timeline-marker bg-success"></div>
                                        <div class="timeline-content">
                                            <h6 class="mb-1">Department Created</h6>
                                            <p class="text-muted mb-0">Created on ${department.createdAt}</p>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>

                    <div class="col-lg-4">
                        <!-- Quick Stats Card -->
                        <div class="card shadow-sm mb-4">
                            <div class="card-header bg-secondary text-white">
                                <h6 class="card-title mb-0">
                                    <i class="fas fa-chart-bar me-2"></i>Quick Stats
                                </h6>
                            </div>
                            <div class="card-body">
                                <div class="row text-center">
                                    <div class="col-6 mb-3">
                                        <div class="h4 text-primary mb-1">${department.staffMembers.size()}</div>
                                        <small class="text-muted">Staff Members</small>
                                    </div>
                                    <div class="col-6 mb-3">
                                        <div class="h4 text-success mb-1">
                                            <c:set var="activeStaff" value="0" />
                                            <c:forEach items="${department.staffMembers}" var="staff">
                                                <c:if test="${staff.isActive}">
                                                    <c:set var="activeStaff" value="${activeStaff + 1}" />
                                                </c:if>
                                            </c:forEach>
                                            ${activeStaff}
                                        </div>
                                        <small class="text-muted">Active Staff</small>
                                    </div>
                                </div>
                                <hr>
                                <div class="text-center">
                                    <small class="text-muted">
                                        <i class="fas fa-calendar me-2"></i>
                                        Created ${department.createdAt}
                                    </small>
                                </div>
                            </div>
                        </div>

                        <!-- Quick Actions Card -->
                        <div class="card shadow-sm mb-4">
                            <div class="card-header bg-primary text-white">
                                <h6 class="card-title mb-0">
                                    <i class="fas fa-bolt me-2"></i>Quick Actions
                                </h6>
                            </div>
                            <div class="card-body">
                                <div class="d-grid gap-2">
                                    <c:if test="${userRoles.contains('ADMIN')}">
                                        <a href="/departments/${department.id}/edit" class="btn btn-warning">
                                            <i class="fas fa-edit me-2"></i>Edit Department
                                        </a>
                                        <a href="/departments/${department.id}/staff/add" class="btn btn-success">
                                            <i class="fas fa-user-plus me-2"></i>Add Staff Member
                                        </a>
                                    </c:if>
                                    <a href="/departments/${department.id}/complaints" class="btn btn-info">
                                        <i class="fas fa-exclamation-triangle me-2"></i>View Complaints
                                    </a>
                                    <a href="mailto:${department.email}" class="btn btn-outline-primary">
                                        <i class="fas fa-envelope me-2"></i>Contact Department
                                    </a>
                                </div>
                            </div>
                        </div>

                        <!-- Department Category Info -->
                        <div class="card shadow-sm mb-4">
                            <div class="card-header bg-info text-white">
                                <h6 class="card-title mb-0">
                                    <i class="fas fa-tag me-2"></i>Category Information
                                </h6>
                            </div>
                            <div class="card-body">
                                <div class="mb-3">
                                    <label class="form-label fw-bold text-muted">Category</label>
                                    <div>
                                        <span class="badge bg-secondary fs-6">${department.category}</span>
                                    </div>
                                </div>
                                <div class="mb-3">
                                    <label class="form-label fw-bold text-muted">Department Type</label>
                                    <div class="text-muted">
                                        <c:choose>
                                            <c:when test="${department.category == 'Public Safety'}">
                                                <i class="fas fa-shield-alt me-2 text-danger"></i>Public Safety & Security
                                            </c:when>
                                            <c:when test="${department.category == 'Infrastructure'}">
                                                <i class="fas fa-road me-2 text-warning"></i>Infrastructure & Maintenance
                                            </c:when>
                                            <c:when test="${department.category == 'Health & Environment'}">
                                                <i class="fas fa-leaf me-2 text-success"></i>Health & Environmental Services
                                            </c:when>
                                            <c:when test="${department.category == 'Education'}">
                                                <i class="fas fa-graduation-cap me-2 text-info"></i>Educational Services
                                            </c:when>
                                            <c:when test="${department.category == 'Transportation'}">
                                                <i class="fas fa-bus me-2 text-primary"></i>Transportation Services
                                            </c:when>
                                            <c:when test="${department.category == 'Finance'}">
                                                <i class="fas fa-dollar-sign me-2 text-success"></i>Financial Services
                                            </c:when>
                                            <c:when test="${department.category == 'Planning & Development'}">
                                                <i class="fas fa-city me-2 text-warning"></i>Planning & Development
                                            </c:when>
                                            <c:otherwise>
                                                <i class="fas fa-building me-2 text-secondary"></i>Administrative Services
                                            </c:otherwise>
                                        </c:choose>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <!-- Contact Information Card -->
                        <div class="card shadow-sm">
                            <div class="card-header bg-success text-white">
                                <h6 class="card-title mb-0">
                                    <i class="fas fa-address-book me-2"></i>Contact Information
                                </h6>
                            </div>
                            <div class="card-body">
                                <div class="mb-3">
                                    <label class="form-label fw-bold text-muted">Primary Contact</label>
                                    <div>
                                        <i class="fas fa-envelope me-2 text-primary"></i>
                                        <a href="mailto:${department.email}" class="text-decoration-none">${department.email}</a>
                                    </div>
                                </div>
                                <c:if test="${not empty department.phoneNumber}">
                                    <div class="mb-3">
                                        <label class="form-label fw-bold text-muted">Phone</label>
                                        <div>
                                            <i class="fas fa-phone me-2 text-success"></i>
                                            <a href="tel:${department.phoneNumber}" class="text-decoration-none">${department.phoneNumber}</a>
                                        </div>
                                    </div>
                                </c:if>
                                <c:if test="${not empty department.address}">
                                    <div class="mb-3">
                                        <label class="form-label fw-bold text-muted">Office Location</label>
                                        <div>
                                            <i class="fas fa-map-marker-alt me-2 text-danger"></i>${department.address}
                                        </div>
                                    </div>
                                </c:if>
                                <c:if test="${not empty department.operatingHours}">
                                    <div class="mb-3">
                                        <label class="form-label fw-bold text-muted">Hours</label>
                                        <div>
                                            <i class="fas fa-clock me-2 text-info"></i>${department.operatingHours}
                                        </div>
                                    </div>
                                </c:if>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</jsp:attribute>

<jsp:attribute name="scripts">
    <script>
        $(document).ready(function() {
            // Initialize tooltips
            $('[data-bs-toggle="tooltip"]').tooltip();
            
            // Add hover effects to staff table rows
            $('.table tbody tr').hover(
                function() {
                    $(this).addClass('table-active');
                },
                function() {
                    $(this).removeClass('table-active');
                }
            );
        });
    </script>
</jsp:attribute>
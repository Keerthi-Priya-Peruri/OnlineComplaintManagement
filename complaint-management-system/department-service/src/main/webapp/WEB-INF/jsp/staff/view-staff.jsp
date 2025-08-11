<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<jsp:include page="../main-layout.jsp">
    <jsp:param name="title" value="Staff Member Details" />
    <jsp:param name="activeNav" value="staff" />
</jsp:include>

<jsp:attribute name="content">
    <div class="container-fluid">
        <div class="row">
            <div class="col-12">
                <div class="d-flex justify-content-between align-items-center mb-4">
                    <h1 class="h3 mb-0">
                        <i class="fas fa-user text-primary me-2"></i>
                        Staff Member Details
                    </h1>
                    <div>
                        <c:if test="${sessionScope.userRole == 'ADMIN'}">
                            <a href="/staff/edit/${staff.id}" class="btn btn-primary me-2">
                                <i class="fas fa-edit me-2"></i>Edit Staff
                            </a>
                            <button type="button" class="btn btn-danger me-2" onclick="deleteStaff('${staff.fullName}', ${staff.id})">
                                <i class="fas fa-trash me-2"></i>Delete Staff
                            </button>
                        </c:if>
                        <a href="/staff" class="btn btn-outline-secondary">
                            <i class="fas fa-arrow-left me-2"></i>Back to Staff
                        </a>
                    </div>
                </div>

                <div class="row">
                    <div class="col-lg-8">
                        <!-- Basic Information Card -->
                        <div class="card shadow-sm mb-4">
                            <div class="card-header bg-primary text-white">
                                <h5 class="card-title mb-0">
                                    <i class="fas fa-user me-2"></i>Basic Information
                                </h5>
                            </div>
                            <div class="card-body">
                                <div class="row">
                                    <div class="col-md-6 mb-3">
                                        <label class="form-label text-muted">Username</label>
                                        <div class="fw-bold">${staff.username}</div>
                                    </div>
                                    <div class="col-md-6 mb-3">
                                        <label class="form-label text-muted">Full Name</label>
                                        <div class="fw-bold">${staff.fullName}</div>
                                    </div>
                                </div>
                                
                                <div class="row">
                                    <div class="col-md-6 mb-3">
                                        <label class="form-label text-muted">Email Address</label>
                                        <div class="fw-bold">
                                            <a href="mailto:${staff.email}" class="text-decoration-none">
                                                ${staff.email}
                                            </a>
                                        </div>
                                    </div>
                                    <div class="col-md-6 mb-3">
                                        <label class="form-label text-muted">Phone Number</label>
                                        <div class="fw-bold">
                                            <c:choose>
                                                <c:when test="${not empty staff.phoneNumber}">
                                                    <a href="tel:${staff.phoneNumber}" class="text-decoration-none">
                                                        ${staff.phoneNumber}
                                                    </a>
                                                </c:when>
                                                <c:otherwise>
                                                    <span class="text-muted">Not provided</span>
                                                </c:otherwise>
                                            </c:choose>
                                        </div>
                                    </div>
                                </div>
                                
                                <div class="mb-3">
                                    <label class="form-label text-muted">Address</label>
                                    <div class="fw-bold">
                                        <c:choose>
                                            <c:when test="${not empty staff.address}">
                                                ${staff.address}
                                            </c:when>
                                            <c:otherwise>
                                                <span class="text-muted">Not provided</span>
                                            </c:otherwise>
                                        </c:choose>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <!-- Department Information Card -->
                        <div class="card shadow-sm mb-4">
                            <div class="card-header bg-info text-white">
                                <h5 class="card-title mb-0">
                                    <i class="fas fa-building me-2"></i>Department Assignment
                                </h5>
                            </div>
                            <div class="card-body">
                                <div class="row">
                                    <div class="col-md-6 mb-3">
                                        <label class="form-label text-muted">Department</label>
                                        <div class="fw-bold">
                                            <a href="/departments/view/${staff.department.id}" class="text-decoration-none">
                                                ${staff.department.name}
                                            </a>
                                        </div>
                                    </div>
                                    <div class="col-md-6 mb-3">
                                        <label class="form-label text-muted">Category</label>
                                        <div class="fw-bold">
                                            <span class="badge bg-secondary">${staff.department.category}</span>
                                        </div>
                                    </div>
                                </div>
                                
                                <div class="mb-3">
                                    <label class="form-label text-muted">Department Description</label>
                                    <div class="fw-bold">
                                        <c:choose>
                                            <c:when test="${not empty staff.department.description}">
                                                ${staff.department.description}
                                            </c:when>
                                            <c:otherwise>
                                                <span class="text-muted">No description available</span>
                                            </c:otherwise>
                                        </c:choose>
                                    </div>
                                </div>
                                
                                <div class="row">
                                    <div class="col-md-6 mb-3">
                                        <label class="form-label text-muted">Department Contact</label>
                                        <div class="fw-bold">
                                            <c:choose>
                                                <c:when test="${not empty staff.department.contactEmail}">
                                                    <a href="mailto:${staff.department.contactEmail}" class="text-decoration-none">
                                                        ${staff.department.contactEmail}
                                                    </a>
                                                </c:when>
                                                <c:otherwise>
                                                    <span class="text-muted">Not available</span>
                                                </c:otherwise>
                                            </c:choose>
                                        </div>
                                    </div>
                                    <div class="col-md-6 mb-3">
                                        <label class="form-label text-muted">Department Phone</label>
                                        <div class="fw-bold">
                                            <c:choose>
                                                <c:when test="${not empty staff.department.contactPhone}">
                                                    <a href="tel:${staff.department.contactPhone}" class="text-decoration-none">
                                                        ${staff.department.contactPhone}
                                                    </a>
                                                </c:when>
                                                <c:otherwise>
                                                    <span class="text-muted">Not available</span>
                                                </c:otherwise>
                                            </c:choose>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <!-- Status and Activity Card -->
                        <div class="card shadow-sm mb-4">
                            <div class="card-header bg-success text-white">
                                <h5 class="card-title mb-0">
                                    <i class="fas fa-chart-line me-2"></i>Status & Activity
                                </h5>
                            </div>
                            <div class="card-body">
                                <div class="row">
                                    <div class="col-md-6 mb-3">
                                        <label class="form-label text-muted">Current Status</label>
                                        <div>
                                            <span class="badge ${staff.isActive ? 'bg-success' : 'bg-danger'} fs-6">
                                                <i class="fas ${staff.isActive ? 'fa-check-circle' : 'fa-times-circle'} me-2"></i>
                                                ${staff.isActive ? 'Active' : 'Inactive'}
                                            </span>
                                        </div>
                                    </div>
                                    <div class="col-md-6 mb-3">
                                        <label class="form-label text-muted">Member Since</label>
                                        <div class="fw-bold">
                                            <fmt:formatDate value="${staff.createdAt}" pattern="MMMM dd, yyyy" />
                                        </div>
                                    </div>
                                </div>
                                
                                <div class="row">
                                    <div class="col-md-6 mb-3">
                                        <label class="form-label text-muted">Last Updated</label>
                                        <div class="fw-bold">
                                            <fmt:formatDate value="${staff.updatedAt}" pattern="MMMM dd, yyyy 'at' HH:mm" />
                                        </div>
                                    </div>
                                    <div class="col-md-6 mb-3">
                                        <label class="form-label text-muted">Created By</label>
                                        <div class="fw-bold">
                                            <c:choose>
                                                <c:when test="${not empty staff.createdBy}">
                                                    ${staff.createdBy}
                                                </c:when>
                                                <c:otherwise>
                                                    <span class="text-muted">System</span>
                                                </c:otherwise>
                                            </c:choose>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>

                    <div class="col-lg-4">
                        <!-- Quick Stats Card -->
                        <div class="card shadow-sm mb-4">
                            <div class="card-header bg-warning text-dark">
                                <h6 class="card-title mb-0">
                                    <i class="fas fa-chart-pie me-2"></i>Quick Stats
                                </h6>
                            </div>
                            <div class="card-body">
                                <div class="row text-center">
                                    <div class="col-6 mb-3">
                                        <div class="h4 text-primary mb-1">${staff.department.staffMembers.size()}</div>
                                        <small class="text-muted">Total Staff</small>
                                    </div>
                                    <div class="col-6 mb-3">
                                        <div class="h4 text-success mb-1">
                                            ${staff.department.staffMembers.stream().filter(s -> s.isActive).count()}
                                        </div>
                                        <small class="text-muted">Active Staff</small>
                                    </div>
                                </div>
                                
                                <div class="row text-center">
                                    <div class="col-6 mb-3">
                                        <div class="h4 text-info mb-1">
                                            <fmt:formatDate value="${staff.createdAt}" pattern="dd" />
                                        </div>
                                        <small class="text-muted">Day Joined</small>
                                    </div>
                                    <div class="col-6 mb-3">
                                        <div class="h4 text-secondary mb-1">
                                            <fmt:formatDate value="${staff.createdAt}" pattern="MMM" />
                                        </div>
                                        <small class="text-muted">Month Joined</small>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <!-- Department Staff List Card -->
                        <div class="card shadow-sm mb-4">
                            <div class="card-header bg-secondary text-white">
                                <h6 class="card-title mb-0">
                                    <i class="fas fa-users me-2"></i>Department Staff
                                </h6>
                            </div>
                            <div class="card-body">
                                <div class="list-group list-group-flush">
                                    <c:forEach items="${staff.department.staffMembers}" var="deptStaff" varStatus="status">
                                        <c:if test="${status.index < 5}">
                                            <div class="list-group-item d-flex justify-content-between align-items-center border-0 px-0">
                                                <div class="d-flex align-items-center">
                                                    <div class="avatar-sm me-2">
                                                        <i class="fas fa-user-circle fa-2x text-primary"></i>
                                                    </div>
                                                    <div>
                                                        <div class="fw-bold ${deptStaff.id == staff.id ? 'text-primary' : ''}">
                                                            ${deptStaff.fullName}
                                                        </div>
                                                        <small class="text-muted">${deptStaff.username}</small>
                                                    </div>
                                                </div>
                                                <span class="badge ${deptStaff.isActive ? 'bg-success' : 'bg-danger'} rounded-pill">
                                                    ${deptStaff.isActive ? 'Active' : 'Inactive'}
                                                </span>
                                            </div>
                                        </c:if>
                                    </c:forEach>
                                    
                                    <c:if test="${staff.department.staffMembers.size() > 5}">
                                        <div class="text-center mt-2">
                                            <small class="text-muted">
                                                +${staff.department.staffMembers.size() - 5} more staff members
                                            </small>
                                        </div>
                                    </c:if>
                                </div>
                                
                                <div class="text-center mt-3">
                                    <a href="/departments/view/${staff.department.id}" class="btn btn-outline-secondary btn-sm">
                                        View All Department Staff
                                    </a>
                                </div>
                            </div>
                        </div>

                        <!-- Actions Card -->
                        <c:if test="${sessionScope.userRole == 'ADMIN'}">
                            <div class="card shadow-sm">
                                <div class="card-header bg-danger text-white">
                                    <h6 class="card-title mb-0">
                                        <i class="fas fa-exclamation-triangle me-2"></i>Administrative Actions
                                    </h6>
                                </div>
                                <div class="card-body">
                                    <div class="d-grid gap-2">
                                        <button type="button" class="btn btn-outline-warning btn-sm" 
                                                onclick="toggleStaffStatus(${staff.id}, ${staff.isActive})">
                                            <i class="fas ${staff.isActive ? 'fa-user-slash' : 'fa-user-check'} me-2"></i>
                                            ${staff.isActive ? 'Deactivate' : 'Activate'} Staff
                                        </button>
                                        
                                        <button type="button" class="btn btn-outline-info btn-sm" 
                                                onclick="resetPassword(${staff.id})">
                                            <i class="fas fa-key me-2"></i>Reset Password
                                        </button>
                                        
                                        <button type="button" class="btn btn-outline-danger btn-sm" 
                                                onclick="deleteStaff('${staff.fullName}', ${staff.id})">
                                            <i class="fas fa-trash me-2"></i>Delete Staff Member
                                        </button>
                                    </div>
                                </div>
                            </div>
                        </c:if>
                    </div>
                </div>
            </div>
        </div>
    </div>
</jsp:attribute>

<jsp:attribute name="scripts">
    <script>
        function deleteStaff(staffName, staffId) {
            if (confirm(`Are you sure you want to delete staff member "${staffName}"? This action cannot be undone.`)) {
                fetch(`/api/staff/${staffId}`, {
                    method: 'DELETE',
                    headers: {
                        'Content-Type': 'application/json',
                        'Authorization': 'Bearer ' + getAuthToken()
                    }
                })
                .then(response => {
                    if (response.ok) {
                        showMessage(`Staff member "${staffName}" deleted successfully`, 'success');
                        setTimeout(() => window.location.href = '/staff', 1500);
                    } else {
                        showMessage('Failed to delete staff member', 'error');
                    }
                })
                .catch(error => {
                    console.error('Error:', error);
                    showMessage('An error occurred while deleting staff member', 'error');
                });
            }
        }

        function toggleStaffStatus(staffId, currentStatus) {
            const action = currentStatus ? 'deactivate' : 'activate';
            const statusText = currentStatus ? 'deactivated' : 'activated';
            
            if (confirm(`Are you sure you want to ${action} this staff member?`)) {
                fetch(`/api/staff/${staffId}/status`, {
                    method: 'PATCH',
                    headers: {
                        'Content-Type': 'application/json',
                        'Authorization': 'Bearer ' + getAuthToken()
                    },
                    body: JSON.stringify({ isActive: !currentStatus })
                })
                .then(response => {
                    if (response.ok) {
                        showMessage(`Staff member ${statusText} successfully`, 'success');
                        setTimeout(() => location.reload(), 1500);
                    } else {
                        showMessage(`Failed to ${action} staff member`, 'error');
                    }
                })
                .catch(error => {
                    console.error('Error:', error);
                    showMessage(`An error occurred while ${action}ing staff member`, 'error');
                });
            }
        }

        function resetPassword(staffId) {
            if (confirm('Are you sure you want to reset this staff member\'s password? They will receive a new temporary password via email.')) {
                fetch(`/api/staff/${staffId}/reset-password`, {
                    method: 'POST',
                    headers: {
                        'Content-Type': 'application/json',
                        'Authorization': 'Bearer ' + getAuthToken()
                    }
                })
                .then(response => {
                    if (response.ok) {
                        showMessage('Password reset initiated successfully. Staff member will receive email notification.', 'success');
                    } else {
                        showMessage('Failed to reset password', 'error');
                    }
                })
                .catch(error => {
                    console.error('Error:', error);
                    showMessage('An error occurred while resetting password', 'error');
                });
            }
        }

        function getAuthToken() {
            return localStorage.getItem('authToken') || '';
        }
    </script>
</jsp:attribute>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<jsp:include page="../main-layout.jsp">
    <jsp:param name="title" value="Staff by Department" />
    <jsp:param name="activeNav" value="staff" />
</jsp:include>

<jsp:attribute name="content">
    <div class="container-fluid">
        <div class="row">
            <div class="col-12">
                <div class="d-flex justify-content-between align-items-center mb-4">
                    <div>
                        <h1 class="h3 mb-0">
                            <i class="fas fa-users text-primary me-2"></i>
                            Staff by Department
                        </h1>
                        <p class="text-muted mb-0">
                            ${department.name} - ${department.category}
                        </p>
                    </div>
                    <div>
                        <c:if test="${sessionScope.userRole == 'ADMIN'}">
                            <a href="/staff/create?departmentId=${department.id}" class="btn btn-primary me-2">
                                <i class="fas fa-user-plus me-2"></i>Add Staff
                            </a>
                        </c:if>
                        <a href="/staff" class="btn btn-outline-secondary">
                            <i class="fas fa-arrow-left me-2"></i>Back to All Staff
                        </a>
                    </div>
                </div>

                <!-- Department Information Card -->
                <div class="card shadow-sm mb-4">
                    <div class="card-body">
                        <div class="row">
                            <div class="col-md-8">
                                <h5 class="card-title">${department.name}</h5>
                                <p class="card-text text-muted mb-2">${department.description}</p>
                                <div class="row">
                                    <div class="col-md-6">
                                        <small class="text-muted">Contact:</small>
                                        <div>
                                            <c:if test="${not empty department.contactEmail}">
                                                <a href="mailto:${department.contactEmail}" class="text-decoration-none me-3">
                                                    <i class="fas fa-envelope me-1"></i>${department.contactEmail}
                                                </a>
                                            </c:if>
                                            <c:if test="${not empty department.contactPhone}">
                                                <a href="tel:${department.contactPhone}" class="text-decoration-none">
                                                    <i class="fas fa-phone me-1"></i>${department.contactPhone}
                                                </a>
                                            </c:if>
                                        </div>
                                    </div>
                                    <div class="col-md-6">
                                        <small class="text-muted">Location:</small>
                                        <div>${department.officeAddress}</div>
                                    </div>
                                </div>
                            </div>
                            <div class="col-md-4 text-end">
                                <div class="row text-center">
                                    <div class="col-6">
                                        <div class="h3 text-primary mb-1">${totalStaff}</div>
                                        <small class="text-muted">Total Staff</small>
                                    </div>
                                    <div class="col-6">
                                        <div class="h3 text-success mb-1">${activeStaff}</div>
                                        <small class="text-muted">Active Staff</small>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Search and Filters -->
                <div class="card shadow-sm mb-4">
                    <div class="card-body">
                        <form id="searchForm" class="row g-3">
                            <div class="col-md-4">
                                <label for="searchQuery" class="form-label">Search Staff</label>
                                <input type="text" class="form-control" id="searchQuery" name="query" 
                                       placeholder="Search by name, username, or email" value="${param.query}">
                            </div>
                            <div class="col-md-3">
                                <label for="statusFilter" class="form-label">Status</label>
                                <select class="form-select" id="statusFilter" name="status">
                                    <option value="">All Status</option>
                                    <option value="active" ${param.status == 'active' ? 'selected' : ''}>Active</option>
                                    <option value="inactive" ${param.status == 'inactive' ? 'selected' : ''}>Inactive</option>
                                </select>
                            </div>
                            <div class="col-md-3">
                                <label for="sortBy" class="form-label">Sort By</label>
                                <select class="form-select" id="sortBy" name="sortBy">
                                    <option value="name" ${param.sortBy == 'name' ? 'selected' : ''}>Name</option>
                                    <option value="username" ${param.sortBy == 'username' ? 'selected' : ''}>Username</option>
                                    <option value="createdAt" ${param.sortBy == 'createdAt' ? 'selected' : ''}>Date Joined</option>
                                    <option value="email" ${param.sortBy == 'email' ? 'selected' : ''}>Email</option>
                                </select>
                            </div>
                            <div class="col-md-2">
                                <label class="form-label">&nbsp;</label>
                                <div class="d-grid">
                                    <button type="submit" class="btn btn-primary">
                                        <i class="fas fa-search me-2"></i>Search
                                    </button>
                                </div>
                            </div>
                        </form>
                    </div>
                </div>

                <!-- Bulk Actions -->
                <c:if test="${sessionScope.userRole == 'ADMIN'}">
                    <div class="card shadow-sm mb-4">
                        <div class="card-body">
                            <div class="d-flex justify-content-between align-items-center">
                                <div class="form-check">
                                    <input class="form-check-input" type="checkbox" id="selectAll">
                                    <label class="form-check-label" for="selectAll">
                                        Select All Staff
                                    </label>
                                </div>
                                <div class="btn-group" role="group">
                                    <button type="button" class="btn btn-outline-warning btn-sm" onclick="bulkUpdateStatus(true)">
                                        <i class="fas fa-user-check me-2"></i>Activate Selected
                                    </button>
                                    <button type="button" class="btn btn-outline-secondary btn-sm" onclick="bulkUpdateStatus(false)">
                                        <i class="fas fa-user-slash me-2"></i>Deactivate Selected
                                    </button>
                                    <button type="button" class="btn btn-outline-danger btn-sm" onclick="bulkDelete()">
                                        <i class="fas fa-trash me-2"></i>Delete Selected
                                    </button>
                                </div>
                            </div>
                        </div>
                    </div>
                </c:if>

                <!-- Staff List -->
                <div class="card shadow-sm">
                    <div class="card-header bg-light">
                        <div class="d-flex justify-content-between align-items-center">
                            <h6 class="card-title mb-0">
                                <i class="fas fa-list me-2"></i>Staff Members
                                <span class="badge bg-primary ms-2">${staffList.size()}</span>
                            </h6>
                            <div class="btn-group btn-group-sm" role="group">
                                <button type="button" class="btn btn-outline-secondary" onclick="exportStaff()">
                                    <i class="fas fa-download me-2"></i>Export
                                </button>
                                <button type="button" class="btn btn-outline-secondary" onclick="printStaff()">
                                    <i class="fas fa-print me-2"></i>Print
                                </button>
                            </div>
                        </div>
                    </div>
                    <div class="card-body p-0">
                        <c:choose>
                            <c:when test="${not empty staffList}">
                                <div class="table-responsive">
                                    <table class="table table-hover mb-0">
                                        <thead class="table-light">
                                            <tr>
                                                <c:if test="${sessionScope.userRole == 'ADMIN'}">
                                                    <th width="50">
                                                        <i class="fas fa-check-square text-muted"></i>
                                                    </th>
                                                </c:if>
                                                <th>Staff Member</th>
                                                <th>Contact</th>
                                                <th>Status</th>
                                                <th>Date Joined</th>
                                                <th>Last Updated</th>
                                                <th width="150">Actions</th>
                                            </tr>
                                        </thead>
                                        <tbody>
                                            <c:forEach items="${staffList}" var="staffMember">
                                                <tr>
                                                    <c:if test="${sessionScope.userRole == 'ADMIN'}">
                                                        <td>
                                                            <input type="checkbox" class="form-check-input staff-checkbox" 
                                                                   value="${staffMember.id}">
                                                        </td>
                                                    </c:if>
                                                    <td>
                                                        <div class="d-flex align-items-center">
                                                            <div class="avatar-sm me-3">
                                                                <i class="fas fa-user-circle fa-2x text-primary"></i>
                                                            </div>
                                                            <div>
                                                                <div class="fw-bold">${staffMember.fullName}</div>
                                                                <small class="text-muted">@${staffMember.username}</small>
                                                            </div>
                                                        </div>
                                                    </td>
                                                    <td>
                                                        <div>
                                                            <div>
                                                                <a href="mailto:${staffMember.email}" class="text-decoration-none">
                                                                    <i class="fas fa-envelope me-1"></i>${staffMember.email}
                                                                </a>
                                                            </div>
                                                            <c:if test="${not empty staffMember.phoneNumber}">
                                                                <small class="text-muted">
                                                                    <i class="fas fa-phone me-1"></i>${staffMember.phoneNumber}
                                                                </small>
                                                            </c:if>
                                                        </div>
                                                    </td>
                                                    <td>
                                                        <span class="badge ${staffMember.isActive ? 'bg-success' : 'bg-danger'}">
                                                            <i class="fas ${staffMember.isActive ? 'fa-check-circle' : 'fa-times-circle'} me-1"></i>
                                                            ${staffMember.isActive ? 'Active' : 'Inactive'}
                                                        </span>
                                                    </td>
                                                    <td>
                                                        <small>
                                                            <fmt:formatDate value="${staffMember.createdAt}" pattern="MMM dd, yyyy" />
                                                        </small>
                                                    </td>
                                                    <td>
                                                        <small>
                                                            <fmt:formatDate value="${staffMember.updatedAt}" pattern="MMM dd, yyyy" />
                                                        </small>
                                                    </td>
                                                    <td>
                                                        <div class="btn-group btn-group-sm" role="group">
                                                            <a href="/staff/view/${staffMember.id}" class="btn btn-outline-info btn-sm" 
                                                               title="View Details">
                                                                <i class="fas fa-eye"></i>
                                                            </a>
                                                            <c:if test="${sessionScope.userRole == 'ADMIN'}">
                                                                <a href="/staff/edit/${staffMember.id}" class="btn btn-outline-primary btn-sm" 
                                                                   title="Edit Staff">
                                                                    <i class="fas fa-edit"></i>
                                                                </a>
                                                                <button type="button" class="btn btn-outline-danger btn-sm" 
                                                                        onclick="deleteStaff('${staffMember.fullName}', ${staffMember.id})"
                                                                        title="Delete Staff">
                                                                    <i class="fas fa-trash"></i>
                                                                </button>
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
                                <div class="text-center py-5">
                                    <i class="fas fa-users fa-3x text-muted mb-3"></i>
                                    <h5 class="text-muted">No staff members found</h5>
                                    <p class="text-muted">Try adjusting your search criteria or add new staff members.</p>
                                    <c:if test="${sessionScope.userRole == 'ADMIN'}">
                                        <a href="/staff/create?departmentId=${department.id}" class="btn btn-primary">
                                            <i class="fas fa-user-plus me-2"></i>Add First Staff Member
                                        </a>
                                    </c:if>
                                </div>
                            </c:otherwise>
                        </c:choose>
                    </div>
                </div>

                <!-- Pagination -->
                <c:if test="${totalPages > 1}">
                    <nav aria-label="Staff pagination" class="mt-4">
                        <ul class="pagination justify-content-center">
                            <li class="page-item ${currentPage == 1 ? 'disabled' : ''}">
                                <a class="page-link" href="?page=${currentPage - 1}&query=${param.query}&status=${param.status}&sortBy=${param.sortBy}">
                                    <i class="fas fa-chevron-left"></i>
                                </a>
                            </li>
                            
                            <c:forEach begin="1" end="${totalPages}" var="pageNum">
                                <li class="page-item ${pageNum == currentPage ? 'active' : ''}">
                                    <a class="page-link" href="?page=${pageNum}&query=${param.query}&status=${param.status}&sortBy=${param.sortBy}">
                                        ${pageNum}
                                    </a>
                                </li>
                            </c:forEach>
                            
                            <li class="page-item ${currentPage == totalPages ? 'disabled' : ''}">
                                <a class="page-link" href="?page=${currentPage + 1}&query=${param.query}&status=${param.status}&sortBy=${param.sortBy}">
                                    <i class="fas fa-chevron-right"></i>
                                </a>
                            </li>
                        </ul>
                    </nav>
                </c:if>
            </div>
        </div>
    </div>
</jsp:attribute>

<jsp:attribute name="scripts">
    <script>
        $(document).ready(function() {
            // Select all functionality
            $('#selectAll').change(function() {
                $('.staff-checkbox').prop('checked', $(this).is(':checked'));
            });

            // Update select all when individual checkboxes change
            $('.staff-checkbox').change(function() {
                const totalCheckboxes = $('.staff-checkbox').length;
                const checkedCheckboxes = $('.staff-checkbox:checked').length;
                $('#selectAll').prop('checked', totalCheckboxes === checkedCheckboxes);
            });

            // Auto-submit form on filter change
            $('#statusFilter, #sortBy').change(function() {
                $('#searchForm').submit();
            });
        });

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
                        setTimeout(() => location.reload(), 1500);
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

        function bulkUpdateStatus(isActive) {
            const selectedStaff = $('.staff-checkbox:checked').map(function() {
                return $(this).val();
            }).get();
            
            if (selectedStaff.length === 0) {
                showMessage('Please select staff members to update', 'warning');
                return;
            }
            
            const action = isActive ? 'activate' : 'deactivate';
            const statusText = isActive ? 'activated' : 'deactivated';
            
            if (confirm(`Are you sure you want to ${action} ${selectedStaff.length} selected staff member(s)?`)) {
                fetch('/api/staff/bulk-update-status', {
                    method: 'PATCH',
                    headers: {
                        'Content-Type': 'application/json',
                        'Authorization': 'Bearer ' + getAuthToken()
                    },
                    body: JSON.stringify({ 
                        staffIds: selectedStaff, 
                        isActive: isActive 
                    })
                })
                .then(response => {
                    if (response.ok) {
                        showMessage(`${selectedStaff.length} staff member(s) ${statusText} successfully`, 'success');
                        setTimeout(() => location.reload(), 1500);
                    } else {
                        showMessage(`Failed to ${action} selected staff members`, 'error');
                    }
                })
                .catch(error => {
                    console.error('Error:', error);
                    showMessage(`An error occurred while ${action}ing staff members`, 'error');
                });
            }
        }

        function bulkDelete() {
            const selectedStaff = $('.staff-checkbox:checked').map(function() {
                return $(this).val();
            }).get();
            
            if (selectedStaff.length === 0) {
                showMessage('Please select staff members to delete', 'warning');
                return;
            }
            
            if (confirm(`Are you sure you want to delete ${selectedStaff.length} selected staff member(s)? This action cannot be undone.`)) {
                fetch('/api/staff/bulk-delete', {
                    method: 'DELETE',
                    headers: {
                        'Content-Type': 'application/json',
                        'Authorization': 'Bearer ' + getAuthToken()
                    },
                    body: JSON.stringify({ staffIds: selectedStaff })
                })
                .then(response => {
                    if (response.ok) {
                        showMessage(`${selectedStaff.length} staff member(s) deleted successfully`, 'success');
                        setTimeout(() => location.reload(), 1500);
                    } else {
                        showMessage('Failed to delete selected staff members', 'error');
                    }
                })
                .catch(error => {
                    console.error('Error:', error);
                    showMessage('An error occurred while deleting staff members', 'error');
                });
            }
        }

        function exportStaff() {
            const query = $('#searchQuery').val();
            const status = $('#statusFilter').val();
            const sortBy = $('#sortBy').val();
            
            let exportUrl = `/api/staff/export?departmentId=${departmentId}`;
            if (query) exportUrl += `&query=${encodeURIComponent(query)}`;
            if (status) exportUrl += `&status=${status}`;
            if (sortBy) exportUrl += `&sortBy=${sortBy}`;
            
            window.open(exportUrl, '_blank');
        }

        function printStaff() {
            window.print();
        }

        function getAuthToken() {
            return localStorage.getItem('authToken') || '';
        }

        // Get department ID from URL or page context
        const departmentId = ${department.id};
    </script>
</jsp:attribute>
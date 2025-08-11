<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<jsp:include page="../main-layout.jsp">
    <jsp:param name="title" value="Staff Management" />
    <jsp:param name="activeNav" value="staff" />
</jsp:include>

<jsp:attribute name="content">
    <div class="container-fluid">
        <div class="row">
            <div class="col-12">
                <div class="d-flex justify-content-between align-items-center mb-4">
                    <h1 class="h3 mb-0">
                        <i class="fas fa-users text-primary me-2"></i>
                        Staff Management
                    </h1>
                    <c:if test="${userRoles.contains('ADMIN')}">
                        <a href="/staff/create" class="btn btn-primary">
                            <i class="fas fa-plus me-2"></i>Add New Staff
                        </a>
                    </c:if>
                </div>

                <!-- Statistics Cards -->
                <div class="row mb-4">
                    <div class="col-xl-3 col-md-6 mb-4">
                        <div class="card border-left-primary shadow h-100 py-2">
                            <div class="card-body">
                                <div class="row no-gutters align-items-center">
                                    <div class="col mr-2">
                                        <div class="text-xs font-weight-bold text-primary text-uppercase mb-1">
                                            Total Staff
                                        </div>
                                        <div class="h5 mb-0 font-weight-bold text-gray-800">${totalStaff}</div>
                                    </div>
                                    <div class="col-auto">
                                        <i class="fas fa-users fa-2x text-gray-300"></i>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>

                    <div class="col-xl-3 col-md-6 mb-4">
                        <div class="card border-left-success shadow h-100 py-2">
                            <div class="card-body">
                                <div class="row no-gutters align-items-center">
                                    <div class="col mr-2">
                                        <div class="text-xs font-weight-bold text-success text-uppercase mb-1">
                                            Active Staff
                                        </div>
                                        <div class="h5 mb-0 font-weight-bold text-gray-800">${activeStaff}</div>
                                    </div>
                                    <div class="col-auto">
                                        <i class="fas fa-user-check fa-2x text-gray-300"></i>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>

                    <div class="col-xl-3 col-md-6 mb-4">
                        <div class="card border-left-info shadow h-100 py-2">
                            <div class="card-body">
                                <div class="row no-gutters align-items-center">
                                    <div class="col mr-2">
                                        <div class="text-xs font-weight-bold text-info text-uppercase mb-1">
                                            Departments
                                        </div>
                                        <div class="h5 mb-0 font-weight-bold text-gray-800">${totalDepartments}</div>
                                    </div>
                                    <div class="col-auto">
                                        <i class="fas fa-building fa-2x text-gray-300"></i>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>

                    <div class="col-xl-3 col-md-6 mb-4">
                        <div class="card border-left-warning shadow h-100 py-2">
                            <div class="card-body">
                                <div class="row no-gutters align-items-center">
                                    <div class="col mr-2">
                                        <div class="text-xs font-weight-bold text-warning text-uppercase mb-1">
                                            New This Month
                                        </div>
                                        <div class="h5 mb-0 font-weight-bold text-gray-800">${newThisMonth}</div>
                                    </div>
                                    <div class="col-auto">
                                        <i class="fas fa-user-plus fa-2x text-gray-300"></i>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Search and Filter Section -->
                <div class="card shadow-sm mb-4">
                    <div class="card-header bg-light">
                        <h6 class="card-title mb-0">
                            <i class="fas fa-search me-2"></i>Search & Filter
                        </h6>
                    </div>
                    <div class="card-body">
                        <form id="searchForm" method="get" action="/staff">
                            <div class="row">
                                <div class="col-md-4 mb-3">
                                    <label for="searchQuery" class="form-label">Search</label>
                                    <input type="text" class="form-control" id="searchQuery" name="query" 
                                           value="${param.query}" placeholder="Search by name, username, or email">
                                </div>
                                <div class="col-md-3 mb-3">
                                    <label for="departmentFilter" class="form-label">Department</label>
                                    <select class="form-select" id="departmentFilter" name="departmentId">
                                        <option value="">All Departments</option>
                                        <c:forEach items="${departments}" var="dept">
                                            <option value="${dept.id}" ${param.departmentId == dept.id ? 'selected' : ''}>
                                                ${dept.name}
                                            </option>
                                        </c:forEach>
                                    </select>
                                </div>
                                <div class="col-md-3 mb-3">
                                    <label for="statusFilter" class="form-label">Status</label>
                                    <select class="form-select" id="statusFilter" name="status">
                                        <option value="">All Status</option>
                                        <option value="active" ${param.status == 'active' ? 'selected' : ''}>Active</option>
                                        <option value="inactive" ${param.status == 'inactive' ? 'selected' : ''}>Inactive</option>
                                    </select>
                                </div>
                                <div class="col-md-2 mb-3">
                                    <label class="form-label">&nbsp;</label>
                                    <div class="d-grid">
                                        <button type="submit" class="btn btn-primary">
                                            <i class="fas fa-search me-2"></i>Search
                                        </button>
                                    </div>
                                </div>
                            </div>
                        </form>
                    </div>
                </div>

                <!-- Staff List -->
                <div class="card shadow-sm">
                    <div class="card-header bg-white d-flex justify-content-between align-items-center">
                        <h6 class="card-title mb-0">
                            <i class="fas fa-list me-2"></i>Staff Members
                            <span class="badge bg-secondary ms-2">${staffList.size()}</span>
                        </h6>
                        <div class="btn-group btn-group-sm">
                            <button type="button" class="btn btn-outline-secondary" onclick="exportStaff()">
                                <i class="fas fa-download me-2"></i>Export
                            </button>
                            <c:if test="${userRoles.contains('ADMIN')}">
                                <button type="button" class="btn btn-outline-danger" onclick="bulkDelete()">
                                    <i class="fas fa-trash me-2"></i>Bulk Delete
                                </button>
                            </c:if>
                        </div>
                    </div>
                    <div class="card-body p-0">
                        <c:choose>
                            <c:when test="${not empty staffList}">
                                <div class="table-responsive">
                                    <table class="table table-hover mb-0" id="staffTable">
                                        <thead class="table-light">
                                            <tr>
                                                <c:if test="${userRoles.contains('ADMIN')}">
                                                    <th width="30">
                                                        <input type="checkbox" class="form-check-input" id="selectAll">
                                                    </th>
                                                </c:if>
                                                <th>Staff Member</th>
                                                <th>Department</th>
                                                <th>Contact</th>
                                                <th>Status</th>
                                                <th>Created</th>
                                                <th>Actions</th>
                                            </tr>
                                        </thead>
                                        <tbody>
                                            <c:forEach items="${staffList}" var="staff">
                                                <tr>
                                                    <c:if test="${userRoles.contains('ADMIN')}">
                                                        <td>
                                                            <input type="checkbox" class="form-check-input staff-checkbox" 
                                                                   value="${staff.id}">
                                                        </td>
                                                    </c:if>
                                                    <td>
                                                        <div class="d-flex align-items-center">
                                                            <div class="avatar-sm bg-primary text-white rounded-circle d-flex align-items-center justify-content-center me-3">
                                                                ${staff.fullName.charAt(0)}
                                                            </div>
                                                            <div>
                                                                <div class="fw-bold">${staff.fullName}</div>
                                                                <small class="text-muted">@${staff.username}</small>
                                                            </div>
                                                        </div>
                                                    </td>
                                                    <td>
                                                        <c:choose>
                                                            <c:when test="${not empty staff.department}">
                                                                <span class="badge bg-info">${staff.department.name}</span>
                                                                <br>
                                                                <small class="text-muted">${staff.department.category}</small>
                                                            </c:when>
                                                            <c:otherwise>
                                                                <span class="text-muted">Unassigned</span>
                                                            </c:otherwise>
                                                        </c:choose>
                                                    </td>
                                                    <td>
                                                        <div>
                                                            <a href="mailto:${staff.email}" class="text-decoration-none">
                                                                <i class="fas fa-envelope me-1"></i>${staff.email}
                                                            </a>
                                                        </div>
                                                        <c:if test="${not empty staff.phoneNumber}">
                                                            <small class="text-muted">
                                                                <i class="fas fa-phone me-1"></i>${staff.phoneNumber}
                                                            </small>
                                                        </c:if>
                                                    </td>
                                                    <td>
                                                        <span class="badge ${staff.isActive ? 'bg-success' : 'bg-danger'}">
                                                            ${staff.isActive ? 'Active' : 'Inactive'}
                                                        </span>
                                                    </td>
                                                    <td>
                                                        <small class="text-muted">
                                                            <i class="fas fa-calendar me-1"></i>
                                                            <fmt:formatDate value="${staff.createdAt}" pattern="MMM dd, yyyy"/>
                                                        </small>
                                                    </td>
                                                    <td>
                                                        <div class="btn-group btn-group-sm">
                                                            <a href="/staff/${staff.id}" class="btn btn-outline-info btn-sm" 
                                                               data-bs-toggle="tooltip" title="View Details">
                                                                <i class="fas fa-eye"></i>
                                                            </a>
                                                            <c:if test="${userRoles.contains('ADMIN')}">
                                                                <a href="/staff/${staff.id}/edit" class="btn btn-outline-warning btn-sm"
                                                                   data-bs-toggle="tooltip" title="Edit Staff">
                                                                    <i class="fas fa-edit"></i>
                                                                </a>
                                                                <button type="button" class="btn btn-outline-danger btn-sm"
                                                                        onclick="deleteStaff(${staff.id}, '${staff.fullName}')"
                                                                        data-bs-toggle="tooltip" title="Delete Staff">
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
                                    <c:if test="${userRoles.contains('ADMIN')}">
                                        <a href="/staff/create" class="btn btn-primary">
                                            <i class="fas fa-plus me-2"></i>Add First Staff Member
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
                                <a class="page-link" href="?page=${currentPage - 1}&query=${param.query}&departmentId=${param.departmentId}&status=${param.status}">
                                    <i class="fas fa-chevron-left"></i>
                                </a>
                            </li>
                            
                            <c:forEach begin="1" end="${totalPages}" var="pageNum">
                                <li class="page-item ${pageNum == currentPage ? 'active' : ''}">
                                    <a class="page-link" href="?page=${pageNum}&query=${param.query}&departmentId=${param.departmentId}&status=${param.status}">
                                        ${pageNum}
                                    </a>
                                </li>
                            </c:forEach>
                            
                            <li class="page-item ${currentPage == totalPages ? 'disabled' : ''}">
                                <a class="page-link" href="?page=${currentPage + 1}&query=${param.query}&departmentId=${param.departmentId}&status=${param.status}">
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
            // Initialize tooltips
            $('[data-bs-toggle="tooltip"]').tooltip();
            
            // Select all functionality
            $('#selectAll').change(function() {
                $('.staff-checkbox').prop('checked', $(this).is(':checked'));
            });
            
            // Update select all when individual checkboxes change
            $('.staff-checkbox').change(function() {
                if (!$(this).is(':checked')) {
                    $('#selectAll').prop('checked', false);
                } else {
                    var allChecked = $('.staff-checkbox:checked').length === $('.staff-checkbox').length;
                    $('#selectAll').prop('checked', allChecked);
                }
            });
        });

        function deleteStaff(staffId, staffName) {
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
            const departmentId = $('#departmentFilter').val();
            const status = $('#statusFilter').val();
            
            let exportUrl = '/api/staff/export?';
            if (query) exportUrl += `query=${encodeURIComponent(query)}&`;
            if (departmentId) exportUrl += `departmentId=${departmentId}&`;
            if (status) exportUrl += `status=${status}`;
            
            window.open(exportUrl, '_blank');
        }

        function getAuthToken() {
            // Get token from localStorage or wherever it's stored
            return localStorage.getItem('authToken') || '';
        }
    </script>
</jsp:attribute>
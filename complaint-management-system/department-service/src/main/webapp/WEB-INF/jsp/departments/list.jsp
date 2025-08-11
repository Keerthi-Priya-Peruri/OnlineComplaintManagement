<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<div class="d-flex justify-content-between flex-wrap flex-md-nowrap align-items-center pt-3 pb-2 mb-3 border-bottom">
    <h1 class="h2">
        <i class="fas fa-building"></i>
        Departments
    </h1>
    <div class="btn-toolbar mb-2 mb-md-0">
        <a href="/departments/new" class="btn btn-primary">
            <i class="fas fa-plus"></i> New Department
        </a>
    </div>
</div>

<!-- Search and Filter Bar -->
<div class="card mb-4">
    <div class="card-body">
        <form id="searchForm" method="GET" action="/departments">
            <div class="row">
                <div class="col-md-4">
                    <div class="input-group">
                        <span class="input-group-text">
                            <i class="fas fa-search"></i>
                        </span>
                        <input type="text" class="form-control" id="searchQuery" name="query" 
                               placeholder="Search departments..." value="${param.query}">
                    </div>
                </div>
                <div class="col-md-3">
                    <select class="form-select" id="categoryFilter" name="category">
                        <option value="">All Categories</option>
                        <c:forEach var="category" items="${categories}">
                            <option value="${category}" ${param.category == category ? 'selected' : ''}>
                                ${category}
                            </option>
                        </c:forEach>
                    </select>
                </div>
                <div class="col-md-3">
                    <select class="form-select" id="statusFilter" name="status">
                        <option value="">All Status</option>
                        <option value="active" ${param.status == 'active' ? 'selected' : ''}>Active</option>
                        <option value="inactive" ${param.status == 'inactive' ? 'selected' : ''}>Inactive</option>
                    </select>
                </div>
                <div class="col-md-2">
                    <button type="submit" class="btn btn-primary w-100">
                        <i class="fas fa-filter"></i> Filter
                    </button>
                </div>
            </div>
        </form>
    </div>
</div>

<!-- Statistics Summary -->
<div class="row mb-4">
    <div class="col-md-3">
        <div class="card text-center">
            <div class="card-body">
                <h5 class="card-title text-primary">${totalDepartments}</h5>
                <p class="card-text">Total Departments</p>
            </div>
        </div>
    </div>
    <div class="col-md-3">
        <div class="card text-center">
            <div class="card-body">
                <h5 class="card-title text-success">${activeDepartments}</h5>
                <p class="card-text">Active Departments</p>
            </div>
        </div>
    </div>
    <div class="col-md-3">
        <div class="card text-center">
            <div class="card-body">
                <h5 class="card-title text-info">${totalStaff}</h5>
                <p class="card-text">Total Staff</p>
            </div>
        </div>
    </div>
    <div class="col-md-3">
        <div class="card text-center">
            <div class="card-body">
                <h5 class="card-title text-warning">${categories.size()}</h5>
                <p class="card-text">Categories</p>
            </div>
        </div>
    </div>
</div>

<!-- Departments Table -->
<div class="card">
    <div class="card-header d-flex justify-content-between align-items-center">
        <h5 class="mb-0">
            <i class="fas fa-list"></i> Department List
            <span class="badge bg-secondary ms-2">${departments.size()}</span>
        </h5>
        <div class="btn-group" role="group">
            <button type="button" class="btn btn-sm btn-outline-secondary" onclick="exportDepartments()">
                <i class="fas fa-download"></i> Export
            </button>
            <button type="button" class="btn btn-sm btn-outline-secondary" onclick="printDepartments()">
                <i class="fas fa-print"></i> Print
            </button>
        </div>
    </div>
    <div class="card-body">
        <c:if test="${not empty departments}">
            <div class="table-responsive">
                <table class="table table-hover" id="departmentsTable">
                    <thead>
                        <tr>
                            <th>
                                <input type="checkbox" id="selectAll" class="form-check-input">
                            </th>
                            <th>Name</th>
                            <th>Category</th>
                            <th>Staff Count</th>
                            <th>Contact</th>
                            <th>Status</th>
                            <th>Created</th>
                            <th>Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="dept" items="${departments}" varStatus="status">
                            <tr>
                                <td>
                                    <input type="checkbox" class="form-check-input department-checkbox" 
                                           value="${dept.id}">
                                </td>
                                <td>
                                    <div class="d-flex align-items-center">
                                        <div class="avatar-sm me-3">
                                            <i class="fas fa-building fa-2x text-primary"></i>
                                        </div>
                                        <div>
                                            <h6 class="mb-0">${dept.name}</h6>
                                            <small class="text-muted">${dept.description}</small>
                                        </div>
                                    </div>
                                </td>
                                <td>
                                    <span class="badge bg-primary">${dept.category}</span>
                                </td>
                                <td>
                                    <span class="badge bg-info">${dept.staffMembers.size()}</span>
                                </td>
                                <td>
                                    <div>
                                        <div><i class="fas fa-phone me-1"></i>${dept.contactNumber}</div>
                                        <div><i class="fas fa-envelope me-1"></i>${dept.email}</div>
                                    </div>
                                </td>
                                <td>
                                    <c:choose>
                                        <c:when test="${dept.active}">
                                            <span class="badge bg-success">Active</span>
                                        </c:when>
                                        <c:otherwise>
                                            <span class="badge bg-secondary">Inactive</span>
                                        </c:otherwise>
                                    </c:choose>
                                </td>
                                <td>
                                    <small class="text-muted">
                                        <fmt:formatDate value="${dept.createdAt}" pattern="MMM dd, yyyy"/>
                                    </small>
                                </td>
                                <td>
                                    <div class="btn-group" role="group">
                                        <a href="/departments/${dept.id}" class="btn btn-sm btn-outline-primary" 
                                           data-bs-toggle="tooltip" title="View Details">
                                            <i class="fas fa-eye"></i>
                                        </a>
                                        <a href="/departments/${dept.id}/edit" class="btn btn-sm btn-outline-secondary"
                                           data-bs-toggle="tooltip" title="Edit Department">
                                            <i class="fas fa-edit"></i>
                                        </a>
                                        <a href="/departments/${dept.id}/staff" class="btn btn-sm btn-outline-info"
                                           data-bs-toggle="tooltip" title="Manage Staff">
                                            <i class="fas fa-users"></i>
                                        </a>
                                        <c:if test="${sessionScope.userRole == 'ADMIN'}">
                                            <button type="button" class="btn btn-sm btn-outline-danger"
                                                    onclick="deleteDepartment(${dept.id}, '${dept.name}')"
                                                    data-bs-toggle="tooltip" title="Delete Department">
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
            
            <!-- Bulk Actions -->
            <div class="mt-3" id="bulkActions" style="display: none;">
                <hr>
                <div class="d-flex justify-content-between align-items-center">
                    <span class="text-muted">
                        <span id="selectedCount">0</span> departments selected
                    </span>
                    <div class="btn-group">
                        <button type="button" class="btn btn-sm btn-outline-primary" onclick="bulkActivate()">
                            <i class="fas fa-check"></i> Activate
                        </button>
                        <button type="button" class="btn btn-sm btn-outline-secondary" onclick="bulkDeactivate()">
                            <i class="fas fa-pause"></i> Deactivate
                        </button>
                        <c:if test="${sessionScope.userRole == 'ADMIN'}">
                            <button type="button" class="btn btn-sm btn-outline-danger" onclick="bulkDelete()">
                                <i class="fas fa-trash"></i> Delete
                            </button>
                        </c:if>
                    </div>
                </div>
            </div>
        </c:if>
        
        <c:if test="${empty departments}">
            <div class="text-center py-5">
                <i class="fas fa-building fa-3x text-muted mb-3"></i>
                <h5 class="text-muted">No departments found</h5>
                <p class="text-muted">Try adjusting your search criteria or create a new department.</p>
                <a href="/departments/new" class="btn btn-primary">
                    <i class="fas fa-plus"></i> Create First Department
                </a>
            </div>
        </c:if>
    </div>
</div>

<!-- Pagination -->
<c:if test="${totalPages > 1}">
    <nav aria-label="Department pagination" class="mt-4">
        <ul class="pagination justify-content-center">
            <li class="page-item ${currentPage == 1 ? 'disabled' : ''}">
                <a class="page-link" href="?page=${currentPage - 1}&query=${param.query}&category=${param.category}&status=${param.status}">
                    <i class="fas fa-chevron-left"></i> Previous
                </a>
            </li>
            
            <c:forEach var="pageNum" begin="1" end="${totalPages}">
                <li class="page-item ${pageNum == currentPage ? 'active' : ''}">
                    <a class="page-link" href="?page=${pageNum}&query=${param.query}&category=${param.category}&status=${param.status}">
                        ${pageNum}
                    </a>
                </li>
            </c:forEach>
            
            <li class="page-item ${currentPage == totalPages ? 'disabled' : ''}">
                <a class="page-link" href="?page=${currentPage + 1}&query=${param.query}&category=${param.category}&status=${param.status}">
                    Next <i class="fas fa-chevron-right"></i>
                </a>
            </li>
        </ul>
    </nav>
</c:if>

<script>
// Department list specific JavaScript
document.addEventListener('DOMContentLoaded', function() {
    // Initialize select all functionality
    const selectAllCheckbox = document.getElementById('selectAll');
    const departmentCheckboxes = document.querySelectorAll('.department-checkbox');
    const bulkActions = document.getElementById('bulkActions');
    const selectedCount = document.getElementById('selectedCount');
    
    // Select all functionality
    selectAllCheckbox.addEventListener('change', function() {
        departmentCheckboxes.forEach(checkbox => {
            checkbox.checked = this.checked;
        });
        updateBulkActions();
    });
    
    // Individual checkbox functionality
    departmentCheckboxes.forEach(checkbox => {
        checkbox.addEventListener('change', updateBulkActions);
    });
    
    function updateBulkActions() {
        const checkedCount = document.querySelectorAll('.department-checkbox:checked').length;
        selectedCount.textContent = checkedCount;
        
        if (checkedCount > 0) {
            bulkActions.style.display = 'block';
            selectAllCheckbox.indeterminate = checkedCount > 0 && checkedCount < departmentCheckboxes.length;
        } else {
            bulkActions.style.display = 'none';
            selectAllCheckbox.indeterminate = false;
        }
    }
    
    // Auto-submit form on filter change
    document.getElementById('categoryFilter').addEventListener('change', function() {
        document.getElementById('searchForm').submit();
    });
    
    document.getElementById('statusFilter').addEventListener('change', function() {
        document.getElementById('searchForm').submit();
    });
});

// Delete department function
function deleteDepartment(departmentId, departmentName) {
    if (confirmDelete(`Are you sure you want to delete the department "${departmentName}"?`)) {
        fetch(`/api/departments/${departmentId}`, {
            method: 'DELETE',
            headers: {
                'Content-Type': 'application/json',
                'Authorization': 'Bearer ' + getAuthToken()
            }
        })
        .then(response => {
            if (response.ok) {
                showMessage(`Department "${departmentName}" deleted successfully`);
                setTimeout(() => {
                    window.location.reload();
                }, 1500);
            } else {
                response.json().then(data => {
                    showMessage(data.message || 'Failed to delete department', 'danger');
                });
            }
        })
        .catch(error => {
            console.error('Error:', error);
            showMessage('An error occurred while deleting the department', 'danger');
        });
    }
}

// Bulk actions
function bulkActivate() {
    const selectedIds = getSelectedDepartmentIds();
    if (selectedIds.length === 0) return;
    
    if (confirmDelete(`Activate ${selectedIds.length} selected departments?`)) {
        // Implement bulk activate
        showMessage('Bulk activate functionality to be implemented', 'info');
    }
}

function bulkDeactivate() {
    const selectedIds = getSelectedDepartmentIds();
    if (selectedIds.length === 0) return;
    
    if (confirmDelete(`Deactivate ${selectedIds.length} selected departments?`)) {
        // Implement bulk deactivate
        showMessage('Bulk deactivate functionality to be implemented', 'info');
    }
}

function bulkDelete() {
    const selectedIds = getSelectedDepartmentIds();
    if (selectedIds.length === 0) return;
    
    if (confirmDelete(`Delete ${selectedIds.length} selected departments? This action cannot be undone.`)) {
        // Implement bulk delete
        showMessage('Bulk delete functionality to be implemented', 'info');
    }
}

function getSelectedDepartmentIds() {
    const checkboxes = document.querySelectorAll('.department-checkbox:checked');
    return Array.from(checkboxes).map(cb => cb.value);
}

// Export and print functions
function exportDepartments() {
    // Implement export functionality
    showMessage('Export functionality to be implemented', 'info');
}

function printDepartments() {
    window.print();
}

// Get auth token from session/localStorage
function getAuthToken() {
    // This should be implemented based on your authentication mechanism
    return localStorage.getItem('authToken') || sessionStorage.getItem('authToken') || '';
}
</script>
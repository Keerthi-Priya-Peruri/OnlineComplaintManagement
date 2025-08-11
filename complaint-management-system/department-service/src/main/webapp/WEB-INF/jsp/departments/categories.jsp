<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Department Categories - Department Management System</title>
    <jsp:include page="../main-layout.jsp" />
</head>
<body>
    <jsp:include page="../main-layout.jsp" />
    
    <div class="container-fluid">
        <div class="row">
            <!-- Sidebar -->
            <nav class="col-md-3 col-lg-2 d-md-block bg-light sidebar">
                <div class="position-sticky pt-3">
                    <ul class="nav flex-column">
                        <li class="nav-item">
                            <a class="nav-link" href="/admin/dashboard">
                                <i class="fas fa-tachometer-alt"></i> Dashboard
                            </a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link" href="/departments">
                                <i class="fas fa-building"></i> Departments
                            </a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link active" href="/departments/categories">
                                <i class="fas fa-tags"></i> Categories
                            </a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link" href="/staff">
                                <i class="fas fa-users"></i> Staff
                            </a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link" href="/admin/reports">
                                <i class="fas fa-chart-bar"></i> Reports
                            </a>
                        </li>
                    </ul>
                </div>
            </nav>

            <!-- Main content -->
            <main class="col-md-9 ms-sm-auto col-lg-10 px-md-4">
                <div class="d-flex justify-content-between flex-wrap flex-md-nowrap align-items-center pt-3 pb-2 mb-3 border-bottom">
                    <h1 class="h2">
                        <i class="fas fa-tags text-primary"></i> Department Categories
                    </h1>
                    <div class="btn-toolbar mb-2 mb-md-0">
                        <div class="btn-group me-2">
                            <button type="button" class="btn btn-sm btn-outline-secondary" onclick="exportCategories()">
                                <i class="fas fa-download"></i> Export
                            </button>
                            <button type="button" class="btn btn-sm btn-outline-secondary" onclick="printCategories()">
                                <i class="fas fa-print"></i> Print
                            </button>
                        </div>
                    </div>
                </div>

                <!-- Statistics Cards -->
                <div class="row mb-4">
                    <div class="col-xl-3 col-md-6 mb-4">
                        <div class="card border-left-primary shadow h-100 py-2">
                            <div class="card-body">
                                <div class="row no-gutters align-items-center">
                                    <div class="col mr-2">
                                        <div class="text-xs font-weight-bold text-primary text-uppercase mb-1">
                                            Total Categories
                                        </div>
                                        <div class="h5 mb-0 font-weight-bold text-gray-800" id="totalCategories">0</div>
                                    </div>
                                    <div class="col-auto">
                                        <i class="fas fa-tags fa-2x text-gray-300"></i>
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
                                            Active Categories
                                        </div>
                                        <div class="h5 mb-0 font-weight-bold text-gray-800" id="activeCategories">0</div>
                                    </div>
                                    <div class="col-auto">
                                        <i class="fas fa-check-circle fa-2x text-gray-300"></i>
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
                                            Total Departments
                                        </div>
                                        <div class="h5 mb-0 font-weight-bold text-gray-800" id="totalDepartments">0</div>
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
                                            Total Staff
                                        </div>
                                        <div class="h5 mb-0 font-weight-bold text-gray-800" id="totalStaff">0</div>
                                    </div>
                                    <div class="col-auto">
                                        <i class="fas fa-users fa-2x text-gray-300"></i>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Search and Filter -->
                <div class="card mb-4">
                    <div class="card-header">
                        <h5 class="mb-0">
                            <i class="fas fa-search"></i> Search & Filter
                        </h5>
                    </div>
                    <div class="card-body">
                        <form id="searchForm" class="row g-3">
                            <div class="col-md-4">
                                <label for="searchQuery" class="form-label">Search</label>
                                <input type="text" class="form-control" id="searchQuery" placeholder="Search categories...">
                            </div>
                            <div class="col-md-3">
                                <label for="statusFilter" class="form-label">Status</label>
                                <select class="form-select" id="statusFilter">
                                    <option value="">All Status</option>
                                    <option value="active">Active</option>
                                    <option value="inactive">Inactive</option>
                                </select>
                            </div>
                            <div class="col-md-3">
                                <label for="sortBy" class="form-label">Sort By</label>
                                <select class="form-select" id="sortBy">
                                    <option value="name">Name</option>
                                    <option value="departmentCount">Department Count</option>
                                    <option value="staffCount">Staff Count</option>
                                    <option value="createdDate">Created Date</option>
                                </select>
                            </div>
                            <div class="col-md-2">
                                <label class="form-label">&nbsp;</label>
                                <button type="submit" class="btn btn-primary w-100">
                                    <i class="fas fa-search"></i> Search
                                </button>
                            </div>
                        </form>
                    </div>
                </div>

                <!-- Categories Table -->
                <div class="card">
                    <div class="card-header">
                        <h5 class="mb-0">
                            <i class="fas fa-list"></i> Categories List
                        </h5>
                    </div>
                    <div class="card-body">
                        <div class="table-responsive">
                            <table class="table table-striped table-hover" id="categoriesTable">
                                <thead class="table-dark">
                                    <tr>
                                        <th>
                                            <input type="checkbox" id="selectAll" onchange="toggleSelectAll()">
                                        </th>
                                        <th>Category Name</th>
                                        <th>Description</th>
                                        <th>Departments</th>
                                        <th>Staff Count</th>
                                        <th>Status</th>
                                        <th>Created Date</th>
                                        <th>Actions</th>
                                    </tr>
                                </thead>
                                <tbody id="categoriesTableBody">
                                    <!-- Categories will be loaded here -->
                                </tbody>
                            </table>
                        </div>

                        <!-- Pagination -->
                        <nav aria-label="Categories pagination">
                            <ul class="pagination justify-content-center" id="pagination">
                                <!-- Pagination will be generated here -->
                            </ul>
                        </nav>
                    </div>
                </div>

                <!-- Bulk Actions -->
                <div class="card mt-4" id="bulkActionsCard" style="display: none;">
                    <div class="card-header">
                        <h5 class="mb-0">
                            <i class="fas fa-tasks"></i> Bulk Actions
                        </h5>
                    </div>
                    <div class="card-body">
                        <div class="row align-items-center">
                            <div class="col-md-6">
                                <span id="selectedCount">0</span> categories selected
                            </div>
                            <div class="col-md-6 text-end">
                                <button type="button" class="btn btn-success btn-sm me-2" onclick="bulkActivate()">
                                    <i class="fas fa-check"></i> Activate
                                </button>
                                <button type="button" class="btn btn-warning btn-sm me-2" onclick="bulkDeactivate()">
                                    <i class="fas fa-pause"></i> Deactivate
                                </button>
                                <button type="button" class="btn btn-danger btn-sm" onclick="bulkDelete()">
                                    <i class="fas fa-trash"></i> Delete
                                </button>
                            </div>
                        </div>
                    </div>
                </div>
            </main>
        </div>
    </div>

    <!-- Category Details Modal -->
    <div class="modal fade" id="categoryModal" tabindex="-1" aria-labelledby="categoryModalLabel" aria-hidden="true">
        <div class="modal-dialog modal-lg">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title" id="categoryModalLabel">Category Details</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body" id="categoryModalBody">
                    <!-- Category details will be loaded here -->
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Close</button>
                </div>
            </div>
        </div>
    </div>

    <script>
        let currentPage = 1;
        let totalPages = 1;
        let selectedCategories = new Set();

        // Load categories on page load
        document.addEventListener('DOMContentLoaded', function() {
            loadCategories();
            loadStatistics();
        });

        // Search form submission
        document.getElementById('searchForm').addEventListener('submit', function(e) {
            e.preventDefault();
            currentPage = 1;
            loadCategories();
        });

        // Load categories
        function loadCategories() {
            const searchQuery = document.getElementById('searchQuery').value;
            const statusFilter = document.getElementById('statusFilter').value;
            const sortBy = document.getElementById('sortBy').value;

            const params = new URLSearchParams({
                page: currentPage - 1,
                size: 10,
                search: searchQuery,
                status: statusFilter,
                sort: sortBy
            });

            fetch(`/api/departments/categories?${params}`)
                .then(response => response.json())
                .then(data => {
                    displayCategories(data.content);
                    updatePagination(data.totalPages, data.totalElements);
                    updateStatistics(data.statistics);
                })
                .catch(error => {
                    console.error('Error loading categories:', error);
                    showAlert('Error loading categories', 'danger');
                });
        }

        // Display categories in table
        function displayCategories(categories) {
            const tbody = document.getElementById('categoriesTableBody');
            tbody.innerHTML = '';

            if (categories.length === 0) {
                tbody.innerHTML = `
                    <tr>
                        <td colspan="8" class="text-center text-muted">
                            <i class="fas fa-inbox fa-3x mb-3"></i>
                            <p>No categories found</p>
                        </td>
                    </tr>
                `;
                return;
            }

            categories.forEach(category => {
                const row = document.createElement('tr');
                row.innerHTML = `
                    <td>
                        <input type="checkbox" class="category-checkbox" value="${category.id}" onchange="toggleCategorySelection(${category.id})">
                    </td>
                    <td>
                        <strong>${category.name}</strong>
                    </td>
                    <td>${category.description || 'N/A'}</td>
                    <td>
                        <span class="badge bg-primary">${category.departmentCount}</span>
                    </td>
                    <td>
                        <span class="badge bg-info">${category.staffCount}</span>
                    </td>
                    <td>
                        <span class="badge ${category.active ? 'bg-success' : 'bg-secondary'}">
                            ${category.active ? 'Active' : 'Inactive'}
                        </span>
                    </td>
                    <td>
                        <small class="text-muted">
                            ${new Date(category.createdDate).toLocaleDateString()}
                        </small>
                    </td>
                    <td>
                        <div class="btn-group btn-group-sm" role="group">
                            <button type="button" class="btn btn-outline-primary" onclick="viewCategory(${category.id})" title="View">
                                <i class="fas fa-eye"></i>
                            </button>
                            <button type="button" class="btn btn-outline-success" onclick="viewDepartmentsByCategory('${category.name}')" title="View Departments">
                                <i class="fas fa-building"></i>
                            </button>
                            <button type="button" class="btn btn-outline-info" onclick="viewStaffByCategory('${category.name}')" title="View Staff">
                                <i class="fas fa-users"></i>
                            </button>
                        </div>
                    </td>
                `;
                tbody.appendChild(row);
            });
        }

        // Update pagination
        function updatePagination(totalPages, totalElements) {
            this.totalPages = totalPages;
            const pagination = document.getElementById('pagination');
            pagination.innerHTML = '';

            if (totalPages <= 1) return;

            // Previous button
            const prevLi = document.createElement('li');
            prevLi.className = `page-item ${currentPage === 1 ? 'disabled' : ''}`;
            prevLi.innerHTML = `
                <a class="page-link" href="#" onclick="changePage(${currentPage - 1})" ${currentPage === 1 ? 'tabindex="-1"' : ''}>
                    <i class="fas fa-chevron-left"></i> Previous
                </a>
            `;
            pagination.appendChild(prevLi);

            // Page numbers
            const startPage = Math.max(1, currentPage - 2);
            const endPage = Math.min(totalPages, currentPage + 2);

            for (let i = startPage; i <= endPage; i++) {
                const li = document.createElement('li');
                li.className = `page-item ${i === currentPage ? 'active' : ''}`;
                li.innerHTML = `
                    <a class="page-link" href="#" onclick="changePage(${i})">${i}</a>
                `;
                pagination.appendChild(li);
            }

            // Next button
            const nextLi = document.createElement('li');
            nextLi.className = `page-item ${currentPage === totalPages ? 'disabled' : ''}`;
            nextLi.innerHTML = `
                <a class="page-link" href="#" onclick="changePage(${currentPage + 1})" ${currentPage === totalPages ? 'tabindex="-1"' : ''}>
                    Next <i class="fas fa-chevron-right"></i>
                </a>
            `;
            pagination.appendChild(nextLi);
        }

        // Change page
        function changePage(page) {
            if (page < 1 || page > totalPages) return;
            currentPage = page;
            loadCategories();
        }

        // Load statistics
        function loadStatistics() {
            fetch('/api/departments/statistics')
                .then(response => response.json())
                .then(data => {
                    updateStatistics(data);
                })
                .catch(error => {
                    console.error('Error loading statistics:', error);
                });
        }

        // Update statistics display
        function updateStatistics(stats) {
            document.getElementById('totalCategories').textContent = stats.totalCategories || 0;
            document.getElementById('activeCategories').textContent = stats.activeCategories || 0;
            document.getElementById('totalDepartments').textContent = stats.totalDepartments || 0;
            document.getElementById('totalStaff').textContent = stats.totalStaff || 0;
        }

        // Toggle category selection
        function toggleCategorySelection(categoryId) {
            if (selectedCategories.has(categoryId)) {
                selectedCategories.delete(categoryId);
            } else {
                selectedCategories.add(categoryId);
            }
            updateBulkActions();
        }

        // Toggle select all
        function toggleSelectAll() {
            const selectAll = document.getElementById('selectAll');
            const checkboxes = document.querySelectorAll('.category-checkbox');
            
            checkboxes.forEach(checkbox => {
                checkbox.checked = selectAll.checked;
                if (selectAll.checked) {
                    selectedCategories.add(parseInt(checkbox.value));
                } else {
                    selectedCategories.delete(parseInt(checkbox.value));
                }
            });
            
            updateBulkActions();
        }

        // Update bulk actions visibility
        function updateBulkActions() {
            const bulkActionsCard = document.getElementById('bulkActionsCard');
            const selectedCount = document.getElementById('selectedCount');
            
            if (selectedCategories.size > 0) {
                bulkActionsCard.style.display = 'block';
                selectedCount.textContent = selectedCategories.size;
            } else {
                bulkActionsCard.style.display = 'none';
            }
        }

        // Bulk activate categories
        function bulkActivate() {
            if (selectedCategories.size === 0) return;
            
            if (confirm(`Are you sure you want to activate ${selectedCategories.size} categories?`)) {
                const categoryIds = Array.from(selectedCategories);
                
                fetch('/api/departments/categories/bulk-activate', {
                    method: 'POST',
                    headers: {
                        'Content-Type': 'application/json',
                        'Authorization': `Bearer ${localStorage.getItem('jwtToken')}`
                    },
                    body: JSON.stringify(categoryIds)
                })
                .then(response => {
                    if (response.ok) {
                        showAlert('Categories activated successfully', 'success');
                        selectedCategories.clear();
                        updateBulkActions();
                        loadCategories();
                    } else {
                        throw new Error('Failed to activate categories');
                    }
                })
                .catch(error => {
                    console.error('Error activating categories:', error);
                    showAlert('Error activating categories', 'danger');
                });
            }
        }

        // Bulk deactivate categories
        function bulkDeactivate() {
            if (selectedCategories.size === 0) return;
            
            if (confirm(`Are you sure you want to deactivate ${selectedCategories.size} categories?`)) {
                const categoryIds = Array.from(selectedCategories);
                
                fetch('/api/departments/categories/bulk-deactivate', {
                    method: 'POST',
                    headers: {
                        'Content-Type': 'application/json',
                        'Authorization': `Bearer ${localStorage.getItem('jwtToken')}`
                    },
                    body: JSON.stringify(categoryIds)
                })
                .then(response => {
                    if (response.ok) {
                        showAlert('Categories deactivated successfully', 'success');
                        selectedCategories.clear();
                        updateBulkActions();
                        loadCategories();
                    } else {
                        throw new Error('Failed to deactivate categories');
                    }
                })
                .catch(error => {
                    console.error('Error deactivating categories:', error);
                    showAlert('Error deactivating categories', 'danger');
                });
            }
        }

        // Bulk delete categories
        function bulkDelete() {
            if (selectedCategories.size === 0) return;
            
            if (confirm(`Are you sure you want to delete ${selectedCategories.size} categories? This action cannot be undone.`)) {
                const categoryIds = Array.from(selectedCategories);
                
                fetch('/api/departments/categories/bulk-delete', {
                    method: 'DELETE',
                    headers: {
                        'Content-Type': 'application/json',
                        'Authorization': `Bearer ${localStorage.getItem('jwtToken')}`
                    },
                    body: JSON.stringify(categoryIds)
                })
                .then(response => {
                    if (response.ok) {
                        showAlert('Categories deleted successfully', 'success');
                        selectedCategories.clear();
                        updateBulkActions();
                        loadCategories();
                    } else {
                        throw new Error('Failed to delete categories');
                    }
                })
                .catch(error => {
                    console.error('Error deleting categories:', error);
                    showAlert('Error deleting categories', 'danger');
                });
            }
        }

        // View category details
        function viewCategory(categoryId) {
            fetch(`/api/departments/categories/${categoryId}`)
                .then(response => response.json())
                .then(category => {
                    const modalBody = document.getElementById('categoryModalBody');
                    modalBody.innerHTML = `
                        <div class="row">
                            <div class="col-md-6">
                                <h6>Category Information</h6>
                                <p><strong>Name:</strong> ${category.name}</p>
                                <p><strong>Description:</strong> ${category.description || 'N/A'}</p>
                                <p><strong>Status:</strong> 
                                    <span class="badge ${category.active ? 'bg-success' : 'bg-secondary'}">
                                        ${category.active ? 'Active' : 'Inactive'}
                                    </span>
                                </p>
                                <p><strong>Created:</strong> ${new Date(category.createdDate).toLocaleDateString()}</p>
                            </div>
                            <div class="col-md-6">
                                <h6>Statistics</h6>
                                <p><strong>Departments:</strong> ${category.departmentCount}</p>
                                <p><strong>Staff:</strong> ${category.staffCount}</p>
                            </div>
                        </div>
                    `;
                    
                    document.getElementById('categoryModalLabel').textContent = `Category: ${category.name}`;
                    new bootstrap.Modal(document.getElementById('categoryModal')).show();
                })
                .catch(error => {
                    console.error('Error loading category details:', error);
                    showAlert('Error loading category details', 'danger');
                });
        }

        // View departments by category
        function viewDepartmentsByCategory(categoryName) {
            window.location.href = `/departments?category=${encodeURIComponent(categoryName)}`;
        }

        // View staff by category
        function viewStaffByCategory(categoryName) {
            window.location.href = `/staff/by-category?category=${encodeURIComponent(categoryName)}`;
        }

        // Export categories
        function exportCategories() {
            const searchQuery = document.getElementById('searchQuery').value;
            const statusFilter = document.getElementById('statusFilter').value;
            const sortBy = document.getElementById('sortBy').value;

            const params = new URLSearchParams({
                search: searchQuery,
                status: statusFilter,
                sort: sortBy,
                export: 'true'
            });

            window.open(`/api/departments/categories/export?${params}`, '_blank');
        }

        // Print categories
        function printCategories() {
            window.print();
        }

        // Show alert
        function showAlert(message, type) {
            const alertDiv = document.createElement('div');
            alertDiv.className = `alert alert-${type} alert-dismissible fade show`;
            alertDiv.innerHTML = `
                ${message}
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            `;
            
            const container = document.querySelector('.container-fluid');
            container.insertBefore(alertDiv, container.firstChild);
            
            setTimeout(() => {
                if (alertDiv.parentNode) {
                    alertDiv.remove();
                }
            }, 5000);
        }
    </script>
</body>
</html>
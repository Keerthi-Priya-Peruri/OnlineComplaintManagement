<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<jsp:include page="../main-layout.jsp">
    <jsp:param name="title" value="Admin Reports" />
    <jsp:param name="activeNav" value="admin" />
</jsp:include>

<jsp:attribute name="content">
    <div class="container-fluid">
        <div class="row">
            <div class="col-12">
                <div class="d-flex justify-content-between align-items-center mb-4">
                    <div>
                        <h1 class="h3 mb-0">
                            <i class="fas fa-chart-line text-primary me-2"></i>
                            Administrative Reports
                        </h1>
                        <p class="text-muted mb-0">
                            Comprehensive analytics and insights for department and staff management
                        </p>
                    </div>
                    <div>
                        <button type="button" class="btn btn-success me-2" onclick="generateReport()">
                            <i class="fas fa-file-alt me-2"></i>Generate Report
                        </button>
                        <button type="button" class="btn btn-info me-2" onclick="exportAllData()">
                            <i class="fas fa-download me-2"></i>Export All Data
                        </button>
                        <a href="/admin/dashboard" class="btn btn-outline-secondary">
                            <i class="fas fa-arrow-left me-2"></i>Back to Dashboard
                        </a>
                    </div>
                </div>

                <!-- Report Filters -->
                <div class="card shadow-sm mb-4">
                    <div class="card-header bg-light">
                        <h6 class="card-title mb-0">
                            <i class="fas fa-filter me-2"></i>Report Filters
                        </h6>
                    </div>
                    <div class="card-body">
                        <form id="reportFiltersForm" class="row g-3">
                            <div class="col-md-3">
                                <label for="dateRange" class="form-label">Date Range</label>
                                <select class="form-select" id="dateRange" name="dateRange">
                                    <option value="7">Last 7 Days</option>
                                    <option value="30" selected>Last 30 Days</option>
                                    <option value="90">Last 90 Days</option>
                                    <option value="365">Last Year</option>
                                    <option value="custom">Custom Range</option>
                                </select>
                            </div>
                            <div class="col-md-3">
                                <label for="startDate" class="form-label">Start Date</label>
                                <input type="date" class="form-control" id="startDate" name="startDate">
                            </div>
                            <div class="col-md-3">
                                <label for="endDate" class="form-label">End Date</label>
                                <input type="date" class="form-control" id="endDate" name="endDate">
                            </div>
                            <div class="col-md-3">
                                <label for="departmentFilter" class="form-label">Department</label>
                                <select class="form-select" id="departmentFilter" name="departmentId">
                                    <option value="">All Departments</option>
                                    <c:forEach items="${departments}" var="dept">
                                        <option value="${dept.id}">${dept.name}</option>
                                    </c:forEach>
                                </select>
                            </div>
                            <div class="col-md-3">
                                <label for="categoryFilter" class="form-label">Category</label>
                                <select class="form-select" id="categoryFilter" name="category">
                                    <option value="">All Categories</option>
                                    <c:forEach items="${categories}" var="cat">
                                        <option value="${cat}">${cat}</option>
                                    </c:forEach>
                                </select>
                            </div>
                            <div class="col-md-3">
                                <label for="reportType" class="form-label">Report Type</label>
                                <select class="form-select" id="reportType" name="reportType">
                                    <option value="summary">Summary Report</option>
                                    <option value="detailed">Detailed Report</option>
                                    <option value="comparative">Comparative Analysis</option>
                                    <option value="trends">Trend Analysis</option>
                                </select>
                            </div>
                            <div class="col-md-6">
                                <label class="form-label">&nbsp;</label>
                                <div class="d-grid">
                                    <button type="submit" class="btn btn-primary">
                                        <i class="fas fa-search me-2"></i>Apply Filters
                                    </button>
                                </div>
                            </div>
                        </form>
                    </div>
                </div>

                <!-- Key Metrics Dashboard -->
                <div class="row mb-4">
                    <div class="col-md-3 mb-3">
                        <div class="card bg-primary text-white">
                            <div class="card-body">
                                <div class="d-flex justify-content-between">
                                    <div>
                                        <h4 class="mb-0">${totalDepartments}</h4>
                                        <small>Total Departments</small>
                                    </div>
                                    <div class="align-self-center">
                                        <i class="fas fa-building fa-2x opacity-75"></i>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-3 mb-3">
                        <div class="card bg-success text-white">
                            <div class="card-body">
                                <div class="d-flex justify-content-between">
                                    <div>
                                        <h4 class="mb-0">${totalStaff}</h4>
                                        <small>Total Staff</small>
                                    </div>
                                    <div class="align-self-center">
                                        <i class="fas fa-users fa-2x opacity-75"></i>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-3 mb-3">
                        <div class="card bg-info text-white">
                            <div class="card-body">
                                <div class="d-flex justify-content-between">
                                    <div>
                                        <h4 class="mb-0">${activeDepartments}</h4>
                                        <small>Active Departments</small>
                                    </div>
                                    <div class="align-self-center">
                                        <i class="fas fa-check-circle fa-2x opacity-75"></i>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-3 mb-3">
                        <div class="card bg-warning text-dark">
                            <div class="card-body">
                                <div class="d-flex justify-content-between">
                                    <div>
                                        <h4 class="mb-0">${avgStaffPerDept}</h4>
                                        <small>Avg Staff/Dept</small>
                                    </div>
                                    <div class="align-self-center">
                                        <i class="fas fa-chart-pie fa-2x opacity-75"></i>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Charts Section -->
                <div class="row mb-4">
                    <div class="col-lg-8 mb-4">
                        <div class="card shadow-sm">
                            <div class="card-header bg-light">
                                <h6 class="card-title mb-0">
                                    <i class="fas fa-chart-area me-2"></i>Department Growth Trends
                                </h6>
                            </div>
                            <div class="card-body">
                                <div class="chart-container" style="position: relative; height: 400px;">
                                    <canvas id="growthChart"></canvas>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="col-lg-4 mb-4">
                        <div class="card shadow-sm">
                            <div class="card-header bg-light">
                                <h6 class="card-title mb-0">
                                    <i class="fas fa-chart-pie me-2"></i>Category Distribution
                                </h6>
                            </div>
                            <div class="card-body">
                                <div class="chart-container" style="position: relative; height: 400px;">
                                    <canvas id="categoryChart"></canvas>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Detailed Statistics -->
                <div class="row mb-4">
                    <div class="col-lg-6 mb-4">
                        <div class="card shadow-sm">
                            <div class="card-header bg-light">
                                <h6 class="card-title mb-0">
                                    <i class="fas fa-table me-2"></i>Department Performance
                                </h6>
                            </div>
                            <div class="card-body">
                                <div class="table-responsive">
                                    <table class="table table-sm">
                                        <thead>
                                            <tr>
                                                <th>Department</th>
                                                <th>Staff Count</th>
                                                <th>Status</th>
                                                <th>Performance</th>
                                            </tr>
                                        </thead>
                                        <tbody>
                                            <c:forEach items="${departmentPerformance}" var="dept" varStatus="status">
                                                <c:if test="${status.index < 5}">
                                                    <tr>
                                                        <td>
                                                            <a href="/departments/view/${dept.id}" class="text-decoration-none">
                                                                ${dept.name}
                                                            </a>
                                                        </td>
                                                        <td>
                                                            <span class="badge bg-primary">${dept.staffCount}</span>
                                                        </td>
                                                        <td>
                                                            <span class="badge ${dept.isActive ? 'bg-success' : 'bg-danger'}">
                                                                ${dept.isActive ? 'Active' : 'Inactive'}
                                                            </span>
                                                        </td>
                                                        <td>
                                                            <div class="progress" style="height: 6px;">
                                                                <div class="progress-bar bg-${dept.performanceColor}" 
                                                                     style="width: ${dept.performanceScore}%"></div>
                                                            </div>
                                                            <small class="text-muted">${dept.performanceScore}%</small>
                                                        </td>
                                                    </tr>
                                                </c:if>
                                            </c:forEach>
                                        </tbody>
                                    </table>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="col-lg-6 mb-4">
                        <div class="card shadow-sm">
                            <div class="card-header bg-light">
                                <h6 class="card-title mb-0">
                                    <i class="fas fa-clock me-2"></i>Recent Activity
                                </h6>
                            </div>
                            <div class="card-body">
                                <div class="timeline">
                                    <c:forEach items="${recentActivity}" var="activity" varStatus="status">
                                        <c:if test="${status.index < 5}">
                                            <div class="timeline-item d-flex mb-3">
                                                <div class="timeline-marker bg-${activity.type == 'CREATE' ? 'success' : activity.type == 'UPDATE' ? 'info' : 'warning'} rounded-circle me-3"></div>
                                                <div class="timeline-content">
                                                    <div class="fw-bold">${activity.description}</div>
                                                    <small class="text-muted">
                                                        <fmt:formatDate value="${activity.timestamp}" pattern="MMM dd, yyyy 'at' HH:mm" />
                                                    </small>
                                                </div>
                                            </div>
                                        </c:if>
                                    </c:forEach>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Export Options -->
                <div class="card shadow-sm mb-4">
                    <div class="card-header bg-light">
                        <h6 class="card-title mb-0">
                            <i class="fas fa-download me-2"></i>Export Options
                        </h6>
                    </div>
                    <div class="card-body">
                        <div class="row">
                            <div class="col-md-3 mb-3">
                                <div class="d-grid">
                                    <button type="button" class="btn btn-outline-primary" onclick="exportReport('pdf')">
                                        <i class="fas fa-file-pdf me-2"></i>Export as PDF
                                    </button>
                                </div>
                            </div>
                            <div class="col-md-3 mb-3">
                                <div class="d-grid">
                                    <button type="button" class="btn btn-outline-success" onclick="exportReport('excel')">
                                        <i class="fas fa-file-excel me-2"></i>Export as Excel
                                    </button>
                                </div>
                            </div>
                            <div class="col-md-3 mb-3">
                                <div class="d-grid">
                                    <button type="button" class="btn btn-outline-info" onclick="exportReport('csv')">
                                        <i class="fas fa-file-csv me-2"></i>Export as CSV
                                    </button>
                                </div>
                            </div>
                            <div class="col-md-3 mb-3">
                                <div class="d-grid">
                                    <button type="button" class="btn btn-outline-secondary" onclick="printReport()">
                                        <i class="fas fa-print me-2"></i>Print Report
                                    </button>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Report History -->
                <div class="card shadow-sm">
                    <div class="card-header bg-light">
                        <h6 class="card-title mb-0">
                            <i class="fas fa-history me-2"></i>Report History
                        </h6>
                    </div>
                    <div class="card-body">
                        <div class="table-responsive">
                            <table class="table table-hover">
                                <thead>
                                    <tr>
                                        <th>Report Name</th>
                                        <th>Generated By</th>
                                        <th>Date Generated</th>
                                        <th>Status</th>
                                        <th>Actions</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:forEach items="${reportHistory}" var="report">
                                        <tr>
                                            <td>${report.name}</td>
                                            <td>${report.generatedBy}</td>
                                            <td>
                                                <fmt:formatDate value="${report.generatedAt}" pattern="MMM dd, yyyy 'at' HH:mm" />
                                            </td>
                                            <td>
                                                <span class="badge bg-${report.status == 'COMPLETED' ? 'success' : report.status == 'PROCESSING' ? 'warning' : 'danger'}">
                                                    ${report.status}
                                                </span>
                                            </td>
                                            <td>
                                                <div class="btn-group btn-group-sm" role="group">
                                                    <c:if test="${report.status == 'COMPLETED'}">
                                                        <a href="/api/reports/${report.id}/download" class="btn btn-outline-primary btn-sm">
                                                            <i class="fas fa-download"></i>
                                                        </a>
                                                    </c:if>
                                                    <button type="button" class="btn btn-outline-info btn-sm" onclick="viewReportDetails(${report.id})">
                                                        <i class="fas fa-eye"></i>
                                                    </button>
                                                    <button type="button" class="btn btn-outline-danger btn-sm" onclick="deleteReport(${report.id})">
                                                        <i class="fas fa-trash"></i>
                                                    </button>
                                                </div>
                                            </td>
                                        </tr>
                                    </c:forEach>
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</jsp:attribute>

<jsp:attribute name="scripts">
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
    <script>
        $(document).ready(function() {
            // Initialize charts
            initializeCharts();
            
            // Handle form submission
            $('#reportFiltersForm').submit(function(e) {
                e.preventDefault();
                applyFilters();
            });

            // Handle date range change
            $('#dateRange').change(function() {
                if ($(this).val() === 'custom') {
                    $('#startDate, #endDate').prop('disabled', false);
                } else {
                    $('#startDate, #endDate').prop('disabled', true);
                }
            });
        });

        function initializeCharts() {
            // Growth Trends Chart
            const growthCtx = document.getElementById('growthChart').getContext('2d');
            new Chart(growthCtx, {
                type: 'line',
                data: {
                    labels: ${growthChartLabels},
                    datasets: [{
                        label: 'Departments',
                        data: ${growthChartData},
                        borderColor: 'rgba(54, 162, 235, 1)',
                        backgroundColor: 'rgba(54, 162, 235, 0.1)',
                        tension: 0.4
                    }]
                },
                options: {
                    responsive: true,
                    maintainAspectRatio: false,
                    scales: {
                        y: {
                            beginAtZero: true
                        }
                    }
                }
            });

            // Category Distribution Chart
            const categoryCtx = document.getElementById('categoryChart').getContext('2d');
            new Chart(categoryCtx, {
                type: 'doughnut',
                data: {
                    labels: ${categoryChartLabels},
                    datasets: [{
                        data: ${categoryChartData},
                        backgroundColor: [
                            'rgba(255, 99, 132, 0.8)',
                            'rgba(54, 162, 235, 0.8)',
                            'rgba(255, 205, 86, 0.8)',
                            'rgba(75, 192, 192, 0.8)',
                            'rgba(153, 102, 255, 0.8)'
                        ]
                    }]
                },
                options: {
                    responsive: true,
                    maintainAspectRatio: false
                }
            });
        }

        function applyFilters() {
            const formData = new FormData($('#reportFiltersForm')[0]);
            const filters = Object.fromEntries(formData.entries());

            // Show loading state
            showMessage('Applying filters...', 'info');

            // Reload page with new filters
            const queryString = new URLSearchParams(filters).toString();
            window.location.href = `/admin/reports?${queryString}`;
        }

        function generateReport() {
            const formData = new FormData($('#reportFiltersForm')[0]);
            const filters = Object.fromEntries(formData.entries());

            showMessage('Generating report...', 'info');

            fetch('/api/reports/generate', {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/json',
                    'Authorization': 'Bearer ' + getAuthToken()
                },
                body: JSON.stringify(filters)
            })
            .then(response => {
                if (response.ok) {
                    showMessage('Report generation started successfully', 'success');
                    setTimeout(() => location.reload(), 2000);
                } else {
                    showMessage('Failed to generate report', 'error');
                }
            })
            .catch(error => {
                console.error('Error:', error);
                showMessage('An error occurred while generating report', 'error');
            });
        }

        function exportAllData() {
            if (confirm('This will export all department and staff data. Continue?')) {
                showMessage('Exporting data...', 'info');
                window.open('/api/reports/export-all', '_blank');
            }
        }

        function exportReport(format) {
            const formData = new FormData($('#reportFiltersForm')[0]);
            const filters = Object.fromEntries(formData.entries());
            
            let exportUrl = `/api/reports/export?format=${format}`;
            const queryString = new URLSearchParams(filters).toString();
            if (queryString) {
                exportUrl += `&${queryString}`;
            }
            
            window.open(exportUrl, '_blank');
        }

        function printReport() {
            window.print();
        }

        function viewReportDetails(reportId) {
            // Implementation for viewing report details
            showMessage('Report details functionality coming soon', 'info');
        }

        function deleteReport(reportId) {
            if (confirm('Are you sure you want to delete this report?')) {
                fetch(`/api/reports/${reportId}`, {
                    method: 'DELETE',
                    headers: {
                        'Authorization': 'Bearer ' + getAuthToken()
                    }
                })
                .then(response => {
                    if (response.ok) {
                        showMessage('Report deleted successfully', 'success');
                        setTimeout(() => location.reload(), 1500);
                    } else {
                        showMessage('Failed to delete report', 'error');
                    }
                })
                .catch(error => {
                    console.error('Error:', error);
                    showMessage('An error occurred while deleting report', 'error');
                });
            }
        }

        function getAuthToken() {
            return localStorage.getItem('authToken') || '';
        }
    </script>
    <style>
        .timeline-marker {
            width: 12px;
            height: 12px;
            flex-shrink: 0;
        }
        .timeline-item {
            position: relative;
        }
        .timeline-item:not(:last-child)::after {
            content: '';
            position: absolute;
            left: 6px;
            top: 24px;
            bottom: -12px;
            width: 1px;
            background-color: #dee2e6;
        }
    </style>
</jsp:attribute>
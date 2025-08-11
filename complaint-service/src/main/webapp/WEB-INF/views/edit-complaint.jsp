<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Edit Complaint - ${complaint.title}</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
    <style>
        .edit-header {
            background: linear-gradient(135deg, #ff6b6b 0%, #ee5a24 100%);
            color: white;
            padding: 2rem 0;
            margin-bottom: 2rem;
        }
        .form-card {
            border: none;
            border-radius: 15px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.1);
            transition: transform 0.3s ease;
        }
        .form-card:hover {
            transform: translateY(-2px);
        }
        .form-section {
            background: #f8f9fa;
            border-radius: 10px;
            padding: 1.5rem;
            margin-bottom: 1.5rem;
        }
        .form-control:focus {
            border-color: #ff6b6b;
            box-shadow: 0 0 0 0.2rem rgba(255, 107, 107, 0.25);
        }
        .btn-custom {
            border-radius: 25px;
            padding: 0.75rem 2rem;
            font-weight: 600;
            transition: all 0.3s ease;
        }
        .btn-custom:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(0,0,0,0.2);
        }
        .status-preview {
            border-radius: 10px;
            padding: 1rem;
            margin-bottom: 1rem;
            border-left: 4px solid;
        }
        .priority-indicator {
            width: 20px;
            height: 20px;
            border-radius: 50%;
            display: inline-block;
            margin-right: 0.5rem;
        }
        .field-required::after {
            content: " *";
            color: #dc3545;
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

    <!-- Edit Header -->
    <div class="edit-header">
        <div class="container">
            <div class="row align-items-center">
                <div class="col-md-8">
                    <h1 class="mb-2">
                        <i class="fas fa-edit me-2"></i>Edit Complaint
                    </h1>
                    <p class="mb-0 opacity-75">
                        <i class="fas fa-exclamation-triangle me-1"></i>${complaint.title}
                        <span class="mx-2">•</span>
                        <i class="fas fa-calendar me-1"></i>
                        <fmt:formatDate value="${complaint.createdAt}" pattern="MMM dd, yyyy"/>
                    </p>
                </div>
                <div class="col-md-4 text-md-end">
                    <a href="/complaints/${complaint.id}" class="btn btn-outline-light">
                        <i class="fas fa-eye me-1"></i>View Complaint
                    </a>
                </div>
            </div>
        </div>
    </div>

    <div class="container">
        <div class="row">
            <div class="col-lg-8">
                <!-- Edit Form -->
                <div class="card form-card">
                    <div class="card-body">
                        <h5 class="card-title mb-4">
                            <i class="fas fa-edit me-2 text-primary"></i>Complaint Details
                        </h5>
                        
                        <form action="/complaints/${complaint.id}/edit" method="post" id="editComplaintForm">
                            <!-- Basic Information -->
                            <div class="form-section">
                                <h6 class="mb-3">
                                    <i class="fas fa-info-circle me-2 text-info"></i>Basic Information
                                </h6>
                                
                                <div class="row">
                                    <div class="col-md-6 mb-3">
                                        <label for="title" class="form-label field-required">Title</label>
                                        <input type="text" class="form-control" id="title" name="title" 
                                               value="${complaint.title}" required maxlength="100">
                                        <div class="invalid-feedback">Please provide a title for the complaint.</div>
                                    </div>
                                    
                                    <div class="col-md-6 mb-3">
                                        <label for="category" class="form-label field-required">Category</label>
                                        <select class="form-select" id="category" name="category" required>
                                            <option value="">Select Category</option>
                                            <option value="WATER" ${complaint.category == 'WATER' ? 'selected' : ''}>Water Works</option>
                                            <option value="SANITATION" ${complaint.category == 'SANITATION' ? 'selected' : ''}>Sanitation</option>
                                            <option value="ROADS" ${complaint.category == 'ROADS' ? 'selected' : ''}>Roads & Infrastructure</option>
                                            <option value="ELECTRICITY" ${complaint.category == 'ELECTRICITY' ? 'selected' : ''}>Electricity</option>
                                            <option value="WASTE" ${complaint.category == 'WASTE' ? 'selected' : ''}>Waste Management</option>
                                            <option value="PARKS" ${complaint.category == 'PARKS' ? 'selected' : ''}>Parks & Recreation</option>
                                            <option value="TRAFFIC" ${complaint.category == 'TRAFFIC' ? 'selected' : ''}>Traffic & Safety</option>
                                            <option value="OTHER" ${complaint.category == 'OTHER' ? 'selected' : ''}>Other</option>
                                        </select>
                                        <div class="invalid-feedback">Please select a category.</div>
                                    </div>
                                </div>
                                
                                <div class="mb-3">
                                    <label for="description" class="form-label field-required">Description</label>
                                    <textarea class="form-control" id="description" name="description" rows="4" 
                                              required maxlength="500">${complaint.description}</textarea>
                                    <div class="invalid-feedback">Please provide a description of the complaint.</div>
                                    <div class="form-text">Maximum 500 characters</div>
                                </div>
                                
                                <div class="row">
                                    <div class="col-md-6 mb-3">
                                        <label for="location" class="form-label field-required">Location</label>
                                        <input type="text" class="form-control" id="location" name="location" 
                                               value="${complaint.location}" required maxlength="200">
                                        <div class="invalid-feedback">Please provide the location of the issue.</div>
                                    </div>
                                    
                                    <div class="col-md-6 mb-3">
                                        <label for="priority" class="form-label field-required">Priority</label>
                                        <select class="form-select" id="priority" name="priority" required>
                                            <option value="">Select Priority</option>
                                            <option value="LOW" ${complaint.priority == 'LOW' ? 'selected' : ''}>Low</option>
                                            <option value="MEDIUM" ${complaint.priority == 'MEDIUM' ? 'selected' : ''}>Medium</option>
                                            <option value="HIGH" ${complaint.priority == 'HIGH' ? 'selected' : ''}>High</option>
                                            <option value="URGENT" ${complaint.priority == 'URGENT' ? 'selected' : ''}>Urgent</option>
                                        </select>
                                        <div class="invalid-feedback">Please select a priority level.</div>
                                    </div>
                                </div>
                            </div>

                            <!-- Staff/Admin Only Fields -->
                            <c:if test="${userRoles.contains('STAFF') || userRoles.contains('ADMIN')}">
                                <div class="form-section">
                                    <h6 class="mb-3">
                                        <i class="fas fa-tools me-2 text-warning"></i>Staff Management
                                    </h6>
                                    
                                    <div class="row">
                                        <div class="col-md-6 mb-3">
                                            <label for="status" class="form-label">Status</label>
                                            <select class="form-select" id="status" name="status">
                                                <option value="NEW" ${complaint.status == 'NEW' ? 'selected' : ''}>New</option>
                                                <option value="IN_PROGRESS" ${complaint.status == 'IN_PROGRESS' ? 'selected' : ''}>In Progress</option>
                                                <option value="RESOLVED" ${complaint.status == 'RESOLVED' ? 'selected' : ''}>Resolved</option>
                                                <option value="CLOSED" ${complaint.status == 'CLOSED' ? 'selected' : ''}>Closed</option>
                                                <option value="REJECTED" ${complaint.status == 'REJECTED' ? 'selected' : ''}>Rejected</option>
                                            </select>
                                        </div>
                                        
                                        <div class="col-md-6 mb-3">
                                            <label for="departmentId" class="form-label">Department</label>
                                            <select class="form-select" id="departmentId" name="departmentId">
                                                <option value="">Select Department</option>
                                                <option value="1" ${complaint.departmentId == 1 ? 'selected' : ''}>Water Works</option>
                                                <option value="2" ${complaint.departmentId == 2 ? 'selected' : ''}>Sanitation</option>
                                                <option value="3" ${complaint.departmentId == 3 ? 'selected' : ''}>Roads & Infrastructure</option>
                                                <option value="4" ${complaint.departmentId == 4 ? 'selected' : ''}>Electricity</option>
                                                <option value="5" ${complaint.departmentId == 5 ? 'selected' : ''}>Waste Management</option>
                                            </select>
                                        </div>
                                    </div>
                                    
                                    <div class="mb-3">
                                        <label for="assignedStaffId" class="form-label">Assign Staff</label>
                                        <select class="form-select" id="assignedStaffId" name="assignedStaffId">
                                            <option value="">Select Staff Member</option>
                                            <option value="1" ${complaint.assignedStaffId == 1 ? 'selected' : ''}>John Smith - Water Works</option>
                                            <option value="2" ${complaint.assignedStaffId == 2 ? 'selected' : ''}>Jane Doe - Sanitation</option>
                                            <option value="3" ${complaint.assignedStaffId == 3 ? 'selected' : ''}>Mike Johnson - Roads</option>
                                        </select>
                                    </div>
                                    
                                    <div class="mb-3">
                                        <label for="resolutionNotes" class="form-label">Resolution Notes</label>
                                        <textarea class="form-control" id="resolutionNotes" name="resolutionNotes" rows="3" 
                                                  maxlength="1000">${complaint.resolutionNotes}</textarea>
                                        <div class="form-text">Maximum 1000 characters</div>
                                    </div>
                                </div>
                            </c:if>

                            <!-- Form Actions -->
                            <div class="d-flex justify-content-between align-items-center">
                                <a href="/complaints/${complaint.id}" class="btn btn-secondary btn-custom">
                                    <i class="fas fa-times me-1"></i>Cancel
                                </a>
                                <button type="submit" class="btn btn-primary btn-custom">
                                    <i class="fas fa-save me-1"></i>Save Changes
                                </button>
                            </div>
                        </form>
                    </div>
                </div>
            </div>

            <!-- Sidebar -->
            <div class="col-lg-4">
                <!-- Current Status Preview -->
                <div class="card form-card mb-3">
                    <div class="card-body">
                        <h6 class="card-title">
                            <i class="fas fa-eye me-2 text-info"></i>Current Status
                        </h6>
                        <div class="status-preview bg-light border-start border-${complaint.status == 'NEW' ? 'primary' : complaint.status == 'IN_PROGRESS' ? 'warning' : complaint.status == 'RESOLVED' ? 'success' : complaint.status == 'CLOSED' ? 'secondary' : 'danger'}">
                            <div class="d-flex align-items-center mb-2">
                                <span class="priority-indicator bg-${complaint.priority == 'LOW' ? 'success' : complaint.priority == 'MEDIUM' ? 'warning' : complaint.priority == 'HIGH' ? 'danger' : 'dark'}"></span>
                                <strong>${complaint.priority} Priority</strong>
                            </div>
                            <p class="mb-1"><strong>Status:</strong> ${complaint.status}</p>
                            <p class="mb-1"><strong>Category:</strong> ${complaint.category}</p>
                            <p class="mb-0"><strong>Location:</strong> ${complaint.location}</p>
                        </div>
                    </div>
                </div>

                <!-- Edit Guidelines -->
                <div class="card form-card mb-3">
                    <div class="card-body">
                        <h6 class="card-title">
                            <i class="fas fa-lightbulb me-2 text-warning"></i>Edit Guidelines
                        </h6>
                        <ul class="list-unstyled mb-0 small">
                            <li class="mb-2">
                                <i class="fas fa-check-circle me-2 text-success"></i>
                                <strong>Citizens:</strong> Can edit title, description, location, and priority
                            </li>
                            <li class="mb-2">
                                <i class="fas fa-check-circle me-2 text-success"></i>
                                <strong>Staff:</strong> Can update status, assign departments, and add notes
                            </li>
                            <li class="mb-2">
                                <i class="fas fa-check-circle me-2 text-success"></i>
                                <strong>Admins:</strong> Have full editing capabilities
                            </li>
                            <li>
                                <i class="fas fa-info-circle me-2 text-info"></i>
                                All changes are logged and tracked
                            </li>
                        </ul>
                    </div>
                </div>

                <!-- Quick Actions -->
                <div class="card form-card">
                    <div class="card-body">
                        <h6 class="card-title">
                            <i class="fas fa-bolt me-2 text-primary"></i>Quick Actions
                        </h6>
                        <div class="d-grid gap-2">
                            <a href="/complaints/${complaint.id}" class="btn btn-outline-info btn-sm">
                                <i class="fas fa-eye me-1"></i>View Complaint
                            </a>
                            <a href="/complaints/my" class="btn btn-outline-secondary btn-sm">
                                <i class="fas fa-list me-1"></i>My Complaints
                            </a>
                            <c:if test="${userRoles.contains('STAFF') || userRoles.contains('ADMIN')}">
                                <button class="btn btn-outline-success btn-sm" onclick="markResolved()">
                                    <i class="fas fa-check me-1"></i>Mark Resolved
                                </button>
                            </c:if>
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
        // Form validation
        document.getElementById('editComplaintForm').addEventListener('submit', function(event) {
            if (!this.checkValidity()) {
                event.preventDefault();
                event.stopPropagation();
            }
            this.classList.add('was-validated');
        });

        // Auto-save draft functionality
        let autoSaveTimer;
        const formFields = document.querySelectorAll('#editComplaintForm input, #editComplaintForm textarea, #editComplaintForm select');
        
        formFields.forEach(field => {
            field.addEventListener('input', function() {
                clearTimeout(autoSaveTimer);
                autoSaveTimer = setTimeout(() => {
                    saveDraft();
                }, 2000);
            });
        });

        function saveDraft() {
            const formData = new FormData(document.getElementById('editComplaintForm'));
            const draft = {};
            
            for (let [key, value] of formData.entries()) {
                draft[key] = value;
            }
            
            localStorage.setItem('complaintDraft_${complaint.id}', JSON.stringify(draft));
            console.log('Draft saved automatically');
        }

        // Load draft on page load
        window.addEventListener('load', function() {
            const savedDraft = localStorage.getItem('complaintDraft_${complaint.id}');
            if (savedDraft) {
                const draft = JSON.parse(savedDraft);
                Object.keys(draft).forEach(key => {
                    const field = document.querySelector(`[name="${key}"]`);
                    if (field) {
                        field.value = draft[key];
                    }
                });
            }
        });

        function markResolved() {
            if (confirm('Are you sure you want to mark this complaint as resolved?')) {
                document.getElementById('status').value = 'RESOLVED';
                document.getElementById('editComplaintForm').submit();
            }
        }

        // Priority change indicator
        document.getElementById('priority').addEventListener('change', function() {
            const priority = this.value;
            const priorityIndicator = document.querySelector('.priority-indicator');
            
            if (priority) {
                priorityIndicator.className = `priority-indicator bg-${priority === 'LOW' ? 'success' : priority === 'MEDIUM' ? 'warning' : priority === 'HIGH' ? 'danger' : 'dark'}`;
            }
        });

        // Status change indicator
        document.getElementById('status').addEventListener('change', function() {
            const status = this.value;
            const statusPreview = document.querySelector('.status-preview');
            
            if (status) {
                const borderClass = `border-start border-${status === 'NEW' ? 'primary' : status === 'IN_PROGRESS' ? 'warning' : status === 'RESOLVED' ? 'success' : status === 'CLOSED' ? 'secondary' : 'danger'}`;
                statusPreview.className = `status-preview bg-light ${borderClass}`;
            }
        });
    </script>
</body>
</html>
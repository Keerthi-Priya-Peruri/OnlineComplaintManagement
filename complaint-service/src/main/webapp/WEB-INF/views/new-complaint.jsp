<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Submit New Complaint - Municipal Complaint System</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <style>
        .form-section {
            background: linear-gradient(135deg, #f5f7fa 0%, #c3cfe2 100%);
            min-height: 100vh;
            padding: 40px 0;
        }
        .form-card {
            border: none;
            border-radius: 15px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
        }
        .form-header {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            border-radius: 15px 15px 0 0;
            padding: 30px;
        }
        .form-body {
            padding: 40px;
        }
        .form-control:focus {
            border-color: #667eea;
            box-shadow: 0 0 0 0.2rem rgba(102, 126, 234, 0.25);
        }
        .btn-submit {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            border: none;
            padding: 12px 30px;
            font-weight: 600;
        }
        .btn-submit:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.2);
        }
        .category-icon {
            font-size: 1.2rem;
            margin-right: 8px;
        }
    </style>
</head>
<body>
    <!-- Navigation -->
    <nav class="navbar navbar-expand-lg navbar-dark bg-dark">
        <div class="container">
            <a class="navbar-brand" href="/">
                <i class="fas fa-city me-2"></i>Municipal Complaints
            </a>
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav me-auto">
                    <li class="nav-item">
                        <a class="nav-link" href="/"><i class="fas fa-home me-1"></i>Home</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link active" href="/complaints/new"><i class="fas fa-plus me-1"></i>New Complaint</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="/complaints/my"><i class="fas fa-list me-1"></i>My Complaints</a>
                    </li>
                </ul>
            </div>
        </div>
    </nav>

    <!-- Form Section -->
    <section class="form-section">
        <div class="container">
            <div class="row justify-content-center">
                <div class="col-lg-8">
                    <div class="card form-card">
                        <div class="form-header text-center">
                            <h2 class="mb-2">
                                <i class="fas fa-exclamation-triangle me-3"></i>
                                Submit New Complaint
                            </h2>
                            <p class="mb-0">Help improve your community by reporting municipal issues</p>
                        </div>
                        
                        <div class="form-body">
                            <c:if test="${not empty error}">
                                <div class="alert alert-danger alert-dismissible fade show" role="alert">
                                    <i class="fas fa-exclamation-circle me-2"></i>${error}
                                    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                                </div>
                            </c:if>
                            
                            <form:form modelAttribute="complaintDto" method="post" action="/complaints/new">
                                <div class="row">
                                    <div class="col-md-6 mb-3">
                                        <label for="title" class="form-label">
                                            <i class="fas fa-heading me-2"></i>Complaint Title *
                                        </label>
                                        <input type="text" class="form-control" id="title" name="title" 
                                               value="${complaintDto.title}" required 
                                               placeholder="Brief description of the issue">
                                        <c:if test="${not empty complaintDto.title}">
                                            <div class="invalid-feedback d-block">
                                                Please provide a complaint title.
                                            </div>
                                        </c:if>
                                    </div>
                                    
                                    <div class="col-md-6 mb-3">
                                        <label for="category" class="form-label">
                                            <i class="fas fa-tags me-2"></i>Category *
                                        </label>
                                        <select class="form-select" id="category" name="category" required>
                                            <option value="">Select Category</option>
                                            <option value="WATER" ${complaintDto.category == 'WATER' ? 'selected' : ''}>
                                                <i class="fas fa-tint category-icon"></i>Water Works
                                            </option>
                                            <option value="SANITATION" ${complaintDto.category == 'SANITATION' ? 'selected' : ''}>
                                                <i class="fas fa-trash category-icon"></i>Sanitation
                                            </option>
                                            <option value="ROADS" ${complaintDto.category == 'ROADS' ? 'selected' : ''}>
                                                <i class="fas fa-road category-icon"></i>Roads & Transportation
                                            </option>
                                            <option value="ELECTRICITY" ${complaintDto.category == 'ELECTRICITY' ? 'selected' : ''}>
                                                <i class="fas fa-bolt category-icon"></i>Electricity
                                            </option>
                                            <option value="STREETLIGHTS" ${complaintDto.category == 'STREETLIGHTS' ? 'selected' : ''}>
                                                <i class="fas fa-lightbulb category-icon"></i>Street Lights
                                            </option>
                                            <option value="GARBAGE" ${complaintDto.category == 'GARBAGE' ? 'selected' : ''}>
                                                <i class="fas fa-recycle category-icon"></i>Garbage Collection
                                            </option>
                                            <option value="PARKS" ${complaintDto.category == 'PARKS' ? 'selected' : ''}>
                                                <i class="fas fa-tree category-icon"></i>Parks & Recreation
                                            </option>
                                            <option value="OTHER" ${complaintDto.category == 'OTHER' ? 'selected' : ''}>
                                                <i class="fas fa-ellipsis-h category-icon"></i>Other
                                            </option>
                                        </select>
                                    </div>
                                </div>
                                
                                <div class="mb-3">
                                    <label for="description" class="form-label">
                                        <i class="fas fa-align-left me-2"></i>Detailed Description *
                                    </label>
                                    <textarea class="form-control" id="description" name="description" rows="4" 
                                              required placeholder="Provide detailed information about the issue, including when you noticed it and any relevant details">${complaintDto.description}</textarea>
                                </div>
                                
                                <div class="row">
                                    <div class="col-md-6 mb-3">
                                        <label for="location" class="form-label">
                                            <i class="fas fa-map-marker-alt me-2"></i>Location *
                                        </label>
                                        <input type="text" class="form-control" id="location" name="location" 
                                               value="${complaintDto.location}" required 
                                               placeholder="Street address or landmark">
                                    </div>
                                    
                                    <div class="col-md-6 mb-3">
                                        <label for="priority" class="form-label">
                                            <i class="fas fa-exclamation me-2"></i>Priority Level *
                                        </label>
                                        <select class="form-select" id="priority" name="priority" required>
                                            <option value="">Select Priority</option>
                                            <option value="LOW" ${complaintDto.priority == 'LOW' ? 'selected' : ''}>
                                                <i class="fas fa-arrow-down text-success"></i>Low
                                            </option>
                                            <option value="MEDIUM" ${complaintDto.priority == 'MEDIUM' ? 'selected' : ''}>
                                                <i class="fas fa-minus text-warning"></i>Medium
                                            </option>
                                            <option value="HIGH" ${complaintDto.priority == 'HIGH' ? 'selected' : ''}>
                                                <i class="fas fa-arrow-up text-danger"></i>High
                                            </option>
                                            <option value="URGENT" ${complaintDto.priority == 'URGENT' ? 'selected' : ''}>
                                                <i class="fas fa-exclamation-triangle text-danger"></i>Urgent
                                            </option>
                                        </select>
                                    </div>
                                </div>
                                
                                <div class="alert alert-info">
                                    <i class="fas fa-info-circle me-2"></i>
                                    <strong>Note:</strong> Your complaint will be automatically assigned to the appropriate department based on the category you select. You will receive updates on the progress via email and SMS.
                                </div>
                                
                                <div class="d-grid gap-2 d-md-flex justify-content-md-end">
                                    <a href="/" class="btn btn-outline-secondary me-md-2">
                                        <i class="fas fa-times me-2"></i>Cancel
                                    </a>
                                    <button type="submit" class="btn btn-submit text-white">
                                        <i class="fas fa-paper-plane me-2"></i>Submit Complaint
                                    </button>
                                </div>
                            </form:form>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Footer -->
    <footer class="bg-dark text-light py-4">
        <div class="container text-center">
            <p>&copy; 2024 Municipal Complaint Management System. All rights reserved.</p>
        </div>
    </footer>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        // Form validation
        document.querySelector('form').addEventListener('submit', function(e) {
            const title = document.getElementById('title').value.trim();
            const category = document.getElementById('category').value;
            const description = document.getElementById('description').value.trim();
            const location = document.getElementById('location').value.trim();
            const priority = document.getElementById('priority').value;
            
            if (!title || !category || !description || !location || !priority) {
                e.preventDefault();
                alert('Please fill in all required fields.');
                return false;
            }
        });
    </script>
</body>
</html>
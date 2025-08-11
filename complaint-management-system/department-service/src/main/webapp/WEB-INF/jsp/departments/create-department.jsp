<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>

<jsp:include page="../main-layout.jsp">
    <jsp:param name="title" value="Create Department" />
    <jsp:param name="activeNav" value="departments" />
</jsp:include>

<jsp:attribute name="content">
    <div class="container-fluid">
        <div class="row">
            <div class="col-12">
                <div class="d-flex justify-content-between align-items-center mb-4">
                    <h1 class="h3 mb-0">
                        <i class="fas fa-plus-circle text-primary me-2"></i>
                        Create New Department
                    </h1>
                    <a href="/departments" class="btn btn-outline-secondary">
                        <i class="fas fa-arrow-left me-2"></i>Back to Departments
                    </a>
                </div>

                <div class="row">
                    <div class="col-lg-8">
                        <div class="card shadow-sm">
                            <div class="card-header bg-primary text-white">
                                <h5 class="card-title mb-0">
                                    <i class="fas fa-building me-2"></i>Department Information
                                </h5>
                            </div>
                            <div class="card-body">
                                <form:form action="/departments/create" method="post" modelAttribute="department" id="createDepartmentForm">
                                    <div class="row">
                                        <div class="col-md-6 mb-3">
                                            <label for="name" class="form-label">
                                                Department Name <span class="text-danger">*</span>
                                            </label>
                                            <form:input path="name" type="text" class="form-control" id="name" 
                                                        placeholder="Enter department name" required="true" />
                                            <form:errors path="name" cssClass="text-danger small" />
                                            <div class="form-text">Unique name for the department</div>
                                        </div>
                                        
                                        <div class="col-md-6 mb-3">
                                            <label for="category" class="form-label">
                                                Category <span class="text-danger">*</span>
                                            </label>
                                            <form:select path="category" class="form-select" id="category" required="true">
                                                <option value="">Select category</option>
                                                <option value="Administrative">Administrative</option>
                                                <option value="Public Safety">Public Safety</option>
                                                <option value="Infrastructure">Infrastructure</option>
                                                <option value="Health & Environment">Health & Environment</option>
                                                <option value="Education">Education</option>
                                                <option value="Transportation">Transportation</option>
                                                <option value="Finance">Finance</option>
                                                <option value="Planning & Development">Planning & Development</option>
                                                <option value="Other">Other</option>
                                            </form:select>
                                            <form:errors path="category" cssClass="text-danger small" />
                                        </div>
                                    </div>

                                    <div class="mb-3">
                                        <label for="description" class="form-label">
                                            Description <span class="text-danger">*</span>
                                        </label>
                                        <form:textarea path="description" class="form-control" id="description" rows="4"
                                                      placeholder="Describe the department's responsibilities and functions" required="true" />
                                        <form:errors path="description" cssClass="text-danger small" />
                                        <div class="form-text">Provide a clear description of what this department does</div>
                                    </div>

                                    <div class="row">
                                        <div class="col-md-6 mb-3">
                                            <label for="email" class="form-label">
                                                Contact Email <span class="text-danger">*</span>
                                            </label>
                                            <form:input path="email" type="email" class="form-control" id="email" 
                                                        placeholder="department@municipality.gov" required="true" />
                                            <form:errors path="email" cssClass="text-danger small" />
                                        </div>
                                        
                                        <div class="col-md-6 mb-3">
                                            <label for="phoneNumber" class="form-label">
                                                Contact Phone
                                            </label>
                                            <form:input path="phoneNumber" type="tel" class="form-control" id="phoneNumber" 
                                                        placeholder="+1 (555) 123-4567" />
                                            <form:errors path="phoneNumber" cssClass="text-danger small" />
                                        </div>
                                    </div>

                                    <div class="mb-3">
                                        <label for="address" class="form-label">
                                            Office Address
                                        </label>
                                        <form:textarea path="address" class="form-control" id="address" rows="2"
                                                      placeholder="Enter the department's office address" />
                                        <form:errors path="address" cssClass="text-danger small" />
                                    </div>

                                    <div class="row">
                                        <div class="col-md-6 mb-3">
                                            <label for="operatingHours" class="form-label">
                                                Operating Hours
                                            </label>
                                            <form:input path="operatingHours" type="text" class="form-control" id="operatingHours" 
                                                        placeholder="e.g., Mon-Fri 8:00 AM - 5:00 PM" />
                                            <form:errors path="operatingHours" cssClass="text-danger small" />
                                        </div>
                                        
                                        <div class="col-md-6 mb-3">
                                            <label for="website" class="form-label">
                                                Website URL
                                            </label>
                                            <form:input path="website" type="url" class="form-control" id="website" 
                                                        placeholder="https://department.municipality.gov" />
                                            <form:errors path="website" cssClass="text-danger small" />
                                        </div>
                                    </div>

                                    <div class="d-flex justify-content-between">
                                        <button type="button" class="btn btn-outline-secondary" onclick="saveDraft()">
                                            <i class="fas fa-save me-2"></i>Save Draft
                                        </button>
                                        <div>
                                            <a href="/departments" class="btn btn-outline-secondary me-2">Cancel</a>
                                            <button type="submit" class="btn btn-primary">
                                                <i class="fas fa-plus-circle me-2"></i>Create Department
                                            </button>
                                        </div>
                                    </div>
                                </form:form>
                            </div>
                        </div>
                    </div>

                    <div class="col-lg-4">
                        <div class="card shadow-sm">
                            <div class="card-header bg-info text-white">
                                <h6 class="card-title mb-0">
                                    <i class="fas fa-info-circle me-2"></i>Guidelines
                                </h6>
                            </div>
                            <div class="card-body">
                                <ul class="list-unstyled mb-0">
                                    <li class="mb-2">
                                        <i class="fas fa-check-circle text-success me-2"></i>
                                        <strong>Department Name:</strong> Must be unique across all departments
                                    </li>
                                    <li class="mb-2">
                                        <i class="fas fa-check-circle text-success me-2"></i>
                                        <strong>Category:</strong> Choose the most appropriate category for better organization
                                    </li>
                                    <li class="mb-2">
                                        <i class="fas fa-check-circle text-success me-2"></i>
                                        <strong>Description:</strong> Be clear and concise about responsibilities
                                    </li>
                                    <li class="mb-2">
                                        <i class="fas fa-check-circle text-success me-2"></i>
                                        <strong>Contact Info:</strong> Provide accurate contact details for citizens
                                    </li>
                                    <li class="mb-2">
                                        <i class="fas fa-check-circle text-success me-2"></i>
                                        <strong>Address:</strong> Include complete office location details
                                    </li>
                                </ul>
                            </div>
                        </div>

                        <div class="card shadow-sm mt-3">
                            <div class="card-header bg-warning text-dark">
                                <h6 class="card-title mb-0">
                                    <i class="fas fa-exclamation-triangle me-2"></i>Important Notes
                                </h6>
                            </div>
                            <div class="card-body">
                                <div class="alert alert-warning mb-0">
                                    <small>
                                        <i class="fas fa-lightbulb me-2"></i>
                                        <strong>Tip:</strong> You can add staff members to this department after creation.
                                    </small>
                                </div>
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
            // Initialize form validation
            $('#createDepartmentForm').validate({
                rules: {
                    name: {
                        required: true,
                        minlength: 3,
                        maxlength: 100
                    },
                    category: {
                        required: true
                    },
                    description: {
                        required: true,
                        minlength: 10,
                        maxlength: 500
                    },
                    email: {
                        required: true,
                        email: true
                    },
                    phoneNumber: {
                        phoneUS: true
                    },
                    website: {
                        url: true
                    }
                },
                messages: {
                    name: {
                        required: "Department name is required",
                        minlength: "Department name must be at least 3 characters long",
                        maxlength: "Department name cannot exceed 100 characters"
                    },
                    category: {
                        required: "Please select a category"
                    },
                    description: {
                        required: "Description is required",
                        minlength: "Description must be at least 10 characters long",
                        maxlength: "Description cannot exceed 500 characters"
                    },
                    email: {
                        required: "Contact email is required",
                        email: "Please enter a valid email address"
                    }
                },
                errorElement: 'span',
                errorClass: 'text-danger',
                highlight: function(element) {
                    $(element).addClass('is-invalid');
                },
                unhighlight: function(element) {
                    $(element).removeClass('is-invalid');
                }
            });

            // Auto-save draft functionality
            let draftTimer;
            $('input, textarea, select').on('input change', function() {
                clearTimeout(draftTimer);
                draftTimer = setTimeout(saveDraft, 2000);
            });
        });

        function saveDraft() {
            const formData = new FormData(document.getElementById('createDepartmentForm'));
            const draftData = {};
            
            for (let [key, value] of formData.entries()) {
                if (value.trim() !== '') {
                    draftData[key] = value;
                }
            }

            localStorage.setItem('departmentDraft', JSON.stringify(draftData));
            
            // Show draft saved notification
            showMessage('Draft saved automatically', 'info');
        }

        function loadDraft() {
            const draftData = localStorage.getItem('departmentDraft');
            if (draftData) {
                const data = JSON.parse(draftData);
                Object.keys(data).forEach(key => {
                    const element = document.getElementById(key);
                    if (element) {
                        element.value = data[key];
                    }
                });
                showMessage('Draft loaded successfully', 'success');
            }
        }

        // Load draft on page load if exists
        $(document).ready(function() {
            if (localStorage.getItem('departmentDraft')) {
                if (confirm('A saved draft was found. Would you like to load it?')) {
                    loadDraft();
                }
            }
        });

        // Clear draft after successful submission
        $('#createDepartmentForm').on('submit', function() {
            localStorage.removeItem('departmentDraft');
        });
    </script>
</jsp:attribute>
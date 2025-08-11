<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>

<jsp:include page="../main-layout.jsp">
    <jsp:param name="title" value="Create Staff Member" />
    <jsp:param name="activeNav" value="staff" />
</jsp:include>

<jsp:attribute name="content">
    <div class="container-fluid">
        <div class="row">
            <div class="col-12">
                <div class="d-flex justify-content-between align-items-center mb-4">
                    <h1 class="h3 mb-0">
                        <i class="fas fa-user-plus text-primary me-2"></i>
                        Create New Staff Member
                    </h1>
                    <a href="/staff" class="btn btn-outline-secondary">
                        <i class="fas fa-arrow-left me-2"></i>Back to Staff
                    </a>
                </div>

                <div class="row">
                    <div class="col-lg-8">
                        <div class="card shadow-sm">
                            <div class="card-header bg-primary text-white">
                                <h5 class="card-title mb-0">
                                    <i class="fas fa-user me-2"></i>Staff Information
                                </h5>
                            </div>
                            <div class="card-body">
                                <form:form action="/staff/create" method="post" modelAttribute="staff" id="createStaffForm">
                                    <div class="row">
                                        <div class="col-md-6 mb-3">
                                            <label for="username" class="form-label">
                                                Username <span class="text-danger">*</span>
                                            </label>
                                            <form:input path="username" type="text" class="form-control" id="username" 
                                                        placeholder="Enter unique username" required="true" />
                                            <form:errors path="username" cssClass="text-danger small" />
                                            <div class="form-text">Unique username for system access</div>
                                        </div>
                                        
                                        <div class="col-md-6 mb-3">
                                            <label for="fullName" class="form-label">
                                                Full Name <span class="text-danger">*</span>
                                            </label>
                                            <form:input path="fullName" type="text" class="form-control" id="fullName" 
                                                        placeholder="Enter full name" required="true" />
                                            <form:errors path="fullName" cssClass="text-danger small" />
                                        </div>
                                    </div>

                                    <div class="row">
                                        <div class="col-md-6 mb-3">
                                            <label for="email" class="form-label">
                                                Email Address <span class="text-danger">*</span>
                                            </label>
                                            <form:input path="email" type="email" class="form-control" id="email" 
                                                        placeholder="staff@municipality.gov" required="true" />
                                            <form:errors path="email" cssClass="text-danger small" />
                                        </div>
                                        
                                        <div class="col-md-6 mb-3">
                                            <label for="phoneNumber" class="form-label">
                                                Phone Number
                                            </label>
                                            <form:input path="phoneNumber" type="tel" class="form-control" id="phoneNumber" 
                                                        placeholder="+1 (555) 123-4567" />
                                            <form:errors path="phoneNumber" cssClass="text-danger small" />
                                        </div>
                                    </div>

                                    <div class="mb-3">
                                        <label for="address" class="form-label">
                                            Address
                                        </label>
                                        <form:textarea path="address" class="form-control" id="address" rows="2"
                                                      placeholder="Enter residential address" />
                                        <form:errors path="address" cssClass="text-danger small" />
                                    </div>

                                    <div class="row">
                                        <div class="col-md-6 mb-3">
                                            <label for="departmentId" class="form-label">
                                                Department <span class="text-danger">*</span>
                                            </label>
                                            <form:select path="departmentId" class="form-select" id="departmentId" required="true">
                                                <option value="">Select department</option>
                                                <c:forEach items="${departments}" var="dept">
                                                    <option value="${dept.id}" ${staff.departmentId == dept.id ? 'selected' : ''}>
                                                        ${dept.name} (${dept.category})
                                                    </option>
                                                </c:forEach>
                                            </form:select>
                                            <form:errors path="departmentId" cssClass="text-danger small" />
                                            <div class="form-text">Assign staff to appropriate department</div>
                                        </div>
                                        
                                        <div class="col-md-6 mb-3">
                                            <label for="isActive" class="form-label">
                                                Status
                                            </label>
                                            <div class="form-check form-switch mt-2">
                                                <form:checkbox path="isActive" class="form-check-input" id="isActive" checked="true" />
                                                <label class="form-check-label" for="isActive">
                                                    Staff member is active
                                                </label>
                                            </div>
                                            <div class="form-text">Active staff can access the system</div>
                                        </div>
                                    </div>

                                    <div class="row">
                                        <div class="col-md-6 mb-3">
                                            <label for="password" class="form-label">
                                                Initial Password <span class="text-danger">*</span>
                                            </label>
                                            <div class="input-group">
                                                <form:password path="password" class="form-control" id="password" 
                                                              placeholder="Enter initial password" required="true" />
                                                <button class="btn btn-outline-secondary" type="button" onclick="generatePassword()">
                                                    <i class="fas fa-dice"></i>
                                                </button>
                                            </div>
                                            <form:errors path="password" cssClass="text-danger small" />
                                            <div class="form-text">Staff will be prompted to change on first login</div>
                                        </div>
                                        
                                        <div class="col-md-6 mb-3">
                                            <label for="confirmPassword" class="form-label">
                                                Confirm Password <span class="text-danger">*</span>
                                            </label>
                                            <input type="password" class="form-control" id="confirmPassword" 
                                                   placeholder="Confirm password" required="true" />
                                            <div class="invalid-feedback">Passwords do not match</div>
                                        </div>
                                    </div>

                                    <div class="d-flex justify-content-between">
                                        <button type="button" class="btn btn-outline-secondary" onclick="saveDraft()">
                                            <i class="fas fa-save me-2"></i>Save Draft
                                        </button>
                                        <div>
                                            <a href="/staff" class="btn btn-outline-secondary me-2">Cancel</a>
                                            <button type="submit" class="btn btn-primary">
                                                <i class="fas fa-user-plus me-2"></i>Create Staff Member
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
                                        <strong>Username:</strong> Must be unique and alphanumeric
                                    </li>
                                    <li class="mb-2">
                                        <i class="fas fa-check-circle text-success me-2"></i>
                                        <strong>Email:</strong> Use official municipality email format
                                    </li>
                                    <li class="mb-2">
                                        <i class="fas fa-check-circle text-success me-2"></i>
                                        <strong>Department:</strong> Assign to appropriate functional area
                                    </li>
                                    <li class="mb-2">
                                        <i class="fas fa-check-circle text-success me-2"></i>
                                        <strong>Password:</strong> Minimum 8 characters, include complexity
                                    </li>
                                    <li class="mb-2">
                                        <i class="fas fa-check-circle text-success me-2"></i>
                                        <strong>Contact:</strong> Provide accurate contact information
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
                                        <strong>Security:</strong> Staff will receive login credentials via email.
                                    </small>
                                </div>
                                <div class="alert alert-info mb-0 mt-2">
                                    <small>
                                        <i class="fas fa-info-circle me-2"></i>
                                        <strong>Access:</strong> Staff can be assigned roles after creation.
                                    </small>
                                </div>
                            </div>
                        </div>

                        <div class="card shadow-sm mt-3">
                            <div class="card-header bg-success text-white">
                                <h6 class="card-title mb-0">
                                    <i class="fas fa-building me-2"></i>Available Departments
                                </h6>
                            </div>
                            <div class="card-body">
                                <div class="list-group list-group-flush">
                                    <c:forEach items="${departments}" var="dept">
                                        <div class="list-group-item d-flex justify-content-between align-items-center border-0 px-0">
                                            <div>
                                                <strong>${dept.name}</strong>
                                                <br>
                                                <small class="text-muted">${dept.category}</small>
                                            </div>
                                            <span class="badge bg-primary rounded-pill">${dept.staffMembers.size()}</span>
                                        </div>
                                    </c:forEach>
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
            $('#createStaffForm').validate({
                rules: {
                    username: {
                        required: true,
                        minlength: 3,
                        maxlength: 50,
                        pattern: /^[a-zA-Z0-9_]+$/
                    },
                    fullName: {
                        required: true,
                        minlength: 2,
                        maxlength: 100
                    },
                    email: {
                        required: true,
                        email: true
                    },
                    phoneNumber: {
                        phoneUS: true
                    },
                    departmentId: {
                        required: true
                    },
                    password: {
                        required: true,
                        minlength: 8
                    },
                    confirmPassword: {
                        required: true,
                        equalTo: "#password"
                    }
                },
                messages: {
                    username: {
                        required: "Username is required",
                        minlength: "Username must be at least 3 characters long",
                        maxlength: "Username cannot exceed 50 characters",
                        pattern: "Username can only contain letters, numbers, and underscores"
                    },
                    fullName: {
                        required: "Full name is required",
                        minlength: "Full name must be at least 2 characters long",
                        maxlength: "Full name cannot exceed 100 characters"
                    },
                    email: {
                        required: "Email address is required",
                        email: "Please enter a valid email address"
                    },
                    departmentId: {
                        required: "Please select a department"
                    },
                    password: {
                        required: "Password is required",
                        minlength: "Password must be at least 8 characters long"
                    },
                    confirmPassword: {
                        required: "Please confirm your password",
                        equalTo: "Passwords do not match"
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

            // Password confirmation validation
            $('#confirmPassword').on('input', function() {
                const password = $('#password').val();
                const confirmPassword = $(this).val();
                
                if (password !== confirmPassword) {
                    $(this).addClass('is-invalid');
                } else {
                    $(this).removeClass('is-invalid');
                }
            });

            // Auto-save draft functionality
            let draftTimer;
            $('input, textarea, select').on('input change', function() {
                clearTimeout(draftTimer);
                draftTimer = setTimeout(saveDraft, 2000);
            });
        });

        function generatePassword() {
            const chars = 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789!@#$%^&*';
            let password = '';
            
            // Ensure at least one of each required character type
            password += 'ABCDEFGHIJKLMNOPQRSTUVWXYZ'[Math.floor(Math.random() * 26)];
            password += 'abcdefghijklmnopqrstuvwxyz'[Math.floor(Math.random() * 26)];
            password += '0123456789'[Math.floor(Math.random() * 10)];
            password += '!@#$%^&*'[Math.floor(Math.random() * 8)];
            
            // Fill the rest randomly
            for (let i = 4; i < 12; i++) {
                password += chars[Math.floor(Math.random() * chars.length)];
            }
            
            // Shuffle the password
            password = password.split('').sort(() => Math.random() - 0.5).join('');
            
            $('#password').val(password);
            $('#confirmPassword').val(password);
            
            // Trigger validation
            $('#password').trigger('input');
            $('#confirmPassword').trigger('input');
            
            showMessage('Password generated successfully', 'success');
        }

        function saveDraft() {
            const formData = new FormData(document.getElementById('createStaffForm'));
            const draftData = {};
            
            for (let [key, value] of formData.entries()) {
                if (value.trim() !== '') {
                    draftData[key] = value;
                }
            }

            localStorage.setItem('staffDraft', JSON.stringify(draftData));
            
            // Show draft saved notification
            showMessage('Draft saved automatically', 'info');
        }

        function loadDraft() {
            const draftData = localStorage.getItem('staffDraft');
            if (draftData) {
                const data = JSON.parse(draftData);
                Object.keys(data).forEach(key => {
                    const element = document.getElementById(key);
                    if (element) {
                        if (element.type === 'checkbox') {
                            element.checked = data[key] === 'true';
                        } else {
                            element.value = data[key];
                        }
                    }
                });
                showMessage('Draft loaded successfully', 'success');
            }
        }

        // Load draft on page load if exists
        $(document).ready(function() {
            if (localStorage.getItem('staffDraft')) {
                if (confirm('A saved draft was found. Would you like to load it?')) {
                    loadDraft();
                }
            }
        });

        // Clear draft after successful submission
        $('#createStaffForm').on('submit', function() {
            localStorage.removeItem('staffDraft');
        });
    </script>
</jsp:attribute>
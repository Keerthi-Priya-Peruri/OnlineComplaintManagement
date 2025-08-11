<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>

<jsp:include page="../main-layout.jsp">
    <jsp:param name="title" value="Edit Staff Member" />
    <jsp:param name="activeNav" value="staff" />
</jsp:include>

<jsp:attribute name="content">
    <div class="container-fluid">
        <div class="row">
            <div class="col-12">
                <div class="d-flex justify-content-between align-items-center mb-4">
                    <h1 class="h3 mb-0">
                        <i class="fas fa-user-edit text-primary me-2"></i>
                        Edit Staff Member
                    </h1>
                    <div>
                        <a href="/staff/view/${staff.id}" class="btn btn-outline-info me-2">
                            <i class="fas fa-eye me-2"></i>View Details
                        </a>
                        <a href="/staff" class="btn btn-outline-secondary">
                            <i class="fas fa-arrow-left me-2"></i>Back to Staff
                        </a>
                    </div>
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
                                <form:form action="/staff/edit/${staff.id}" method="post" modelAttribute="staff" id="editStaffForm">
                                    <form:hidden path="id" />
                                    <form:hidden path="createdAt" />
                                    <form:hidden path="createdBy" />
                                    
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
                                                <form:checkbox path="isActive" class="form-check-input" id="isActive" />
                                                <label class="form-check-label" for="isActive">
                                                    Staff member is active
                                                </label>
                                            </div>
                                            <div class="form-text">Active staff can access the system</div>
                                        </div>
                                    </div>

                                    <div class="row">
                                        <div class="col-md-6 mb-3">
                                            <label for="newPassword" class="form-label">
                                                New Password
                                            </label>
                                            <div class="input-group">
                                                <input type="password" class="form-control" id="newPassword" 
                                                       placeholder="Leave blank to keep current password" />
                                                <button class="btn btn-outline-secondary" type="button" onclick="generatePassword()">
                                                    <i class="fas fa-dice"></i>
                                                </button>
                                            </div>
                                            <div class="form-text">Only fill if you want to change the password</div>
                                        </div>
                                        
                                        <div class="col-md-6 mb-3">
                                            <label for="confirmNewPassword" class="form-label">
                                                Confirm New Password
                                            </label>
                                            <input type="password" class="form-control" id="confirmNewPassword" 
                                                   placeholder="Confirm new password" />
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
                                                <i class="fas fa-save me-2"></i>Update Staff Member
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
                                    <i class="fas fa-info-circle me-2"></i>Current Information
                                </h6>
                            </div>
                            <div class="card-body">
                                <div class="row mb-3">
                                    <div class="col-6">
                                        <small class="text-muted">Username</small>
                                        <div class="fw-bold">${staff.username}</div>
                                    </div>
                                    <div class="col-6">
                                        <small class="text-muted">Status</small>
                                        <div>
                                            <span class="badge ${staff.isActive ? 'bg-success' : 'bg-danger'}">
                                                ${staff.isActive ? 'Active' : 'Inactive'}
                                            </span>
                                        </div>
                                    </div>
                                </div>
                                
                                <div class="row mb-3">
                                    <div class="col-6">
                                        <small class="text-muted">Created</small>
                                        <div class="fw-bold">${staff.createdAt}</div>
                                    </div>
                                    <div class="col-6">
                                        <small class="text-muted">Last Updated</small>
                                        <div class="fw-bold">${staff.updatedAt}</div>
                                    </div>
                                </div>
                                
                                <div class="mb-3">
                                    <small class="text-muted">Current Department</small>
                                    <div class="fw-bold">${staff.department.name}</div>
                                    <small class="text-muted">${staff.department.category}</small>
                                </div>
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
                                        <strong>Password:</strong> Only change if staff member requests it.
                                    </small>
                                </div>
                                <div class="alert alert-info mb-0 mt-2">
                                    <small>
                                        <i class="fas fa-info-circle me-2"></i>
                                        <strong>Department:</strong> Changing department may affect access permissions.
                                    </small>
                                </div>
                                <div class="alert alert-success mb-0 mt-2">
                                    <small>
                                        <i class="fas fa-check-circle me-2"></i>
                                        <strong>Status:</strong> Deactivating staff will revoke system access.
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
            $('#editStaffForm').validate({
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
                    newPassword: {
                        minlength: 8
                    },
                    confirmNewPassword: {
                        equalTo: "#newPassword"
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
                    newPassword: {
                        minlength: "Password must be at least 8 characters long"
                    },
                    confirmNewPassword: {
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
            $('#confirmNewPassword').on('input', function() {
                const newPassword = $('#newPassword').val();
                const confirmPassword = $(this).val();
                
                if (newPassword && confirmPassword && newPassword !== confirmPassword) {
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

            // Load draft on page load if exists
            if (localStorage.getItem('staffEditDraft')) {
                if (confirm('A saved draft was found. Would you like to load it?')) {
                    loadDraft();
                }
            }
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
            
            $('#newPassword').val(password);
            $('#confirmNewPassword').val(password);
            
            // Trigger validation
            $('#newPassword').trigger('input');
            $('#confirmNewPassword').trigger('input');
            
            showMessage('Password generated successfully', 'success');
        }

        function saveDraft() {
            const formData = new FormData(document.getElementById('editStaffForm'));
            const draftData = {};
            
            for (let [key, value] of formData.entries()) {
                if (value.trim() !== '') {
                    draftData[key] = value;
                }
            }

            // Add password fields if they have values
            const newPassword = $('#newPassword').val();
            const confirmPassword = $('#confirmNewPassword').val();
            if (newPassword) draftData.newPassword = newPassword;
            if (confirmPassword) draftData.confirmNewPassword = confirmPassword;

            localStorage.setItem('staffEditDraft', JSON.stringify(draftData));
            
            // Show draft saved notification
            showMessage('Draft saved automatically', 'info');
        }

        function loadDraft() {
            const draftData = localStorage.getItem('staffEditDraft');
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

        // Clear draft after successful submission
        $('#editStaffForm').on('submit', function() {
            localStorage.removeItem('staffEditDraft');
        });
    </script>
</jsp:attribute>
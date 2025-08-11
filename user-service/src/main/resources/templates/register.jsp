<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Register - Complaint Management System</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <style>
        body {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            padding: 20px 0;
        }
        .register-container {
            background: white;
            border-radius: 20px;
            box-shadow: 0 15px 35px rgba(0, 0, 0, 0.1);
            overflow: hidden;
            max-width: 600px;
            margin: 0 auto;
        }
        .register-header {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 30px;
            text-align: center;
        }
        .register-header h2 {
            margin: 0;
            font-weight: 300;
        }
        .register-body {
            padding: 40px;
        }
        .form-control {
            border-radius: 10px;
            border: 2px solid #e9ecef;
            padding: 12px 15px;
            transition: all 0.3s ease;
        }
        .form-control:focus {
            border-color: #667eea;
            box-shadow: 0 0 0 0.2rem rgba(102, 126, 234, 0.25);
        }
        .btn-register {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            border: none;
            border-radius: 10px;
            padding: 12px;
            font-weight: 600;
            width: 100%;
            transition: all 0.3s ease;
        }
        .btn-register:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(102, 126, 234, 0.4);
        }
        .login-link {
            text-align: center;
            margin-top: 20px;
        }
        .alert {
            border-radius: 10px;
            border: none;
        }
        .form-row {
            display: flex;
            gap: 15px;
        }
        .form-row .mb-3 {
            flex: 1;
        }
        @media (max-width: 768px) {
            .form-row {
                flex-direction: column;
                gap: 0;
            }
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="register-container">
            <div class="register-header">
                <h2><i class="fas fa-city me-2"></i>Municipality CMS</h2>
                <p class="mb-0">Create your account</p>
            </div>
            
            <div class="register-body">
                <c:if test="${not empty error}">
                    <div class="alert alert-danger alert-dismissible fade show" role="alert">
                        <i class="fas fa-exclamation-triangle me-2"></i>${error}
                        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                    </div>
                </c:if>
                
                <form:form action="/api/auth/register" method="post" modelAttribute="userRegistrationDto">
                    <div class="form-row">
                        <div class="mb-3">
                            <label for="username" class="form-label">
                                <i class="fas fa-user me-2"></i>Username
                            </label>
                            <form:input path="username" type="text" class="form-control" id="username" 
                                        placeholder="Enter username" required="true" />
                            <form:errors path="username" cssClass="text-danger small" />
                        </div>
                        
                        <div class="mb-3">
                            <label for="email" class="form-label">
                                <i class="fas fa-envelope me-2"></i>Email
                            </label>
                            <form:input path="email" type="email" class="form-control" id="email" 
                                        placeholder="Enter email" required="true" />
                            <form:errors path="email" cssClass="text-danger small" />
                        </div>
                    </div>
                    
                    <div class="form-row">
                        <div class="mb-3">
                            <label for="fullName" class="form-label">
                                <i class="fas fa-id-card me-2"></i>Full Name
                            </label>
                            <form:input path="fullName" type="text" class="form-control" id="fullName" 
                                        placeholder="Enter full name" required="true" />
                            <form:errors path="fullName" cssClass="text-danger small" />
                        </div>
                        
                        <div class="mb-3">
                            <label for="phoneNumber" class="form-label">
                                <i class="fas fa-phone me-2"></i>Phone Number
                            </label>
                            <form:input path="phoneNumber" type="tel" class="form-control" id="phoneNumber" 
                                        placeholder="Enter phone number" required="true" />
                            <form:errors path="phoneNumber" cssClass="text-danger small" />
                        </div>
                    </div>
                    
                    <div class="mb-3">
                        <label for="address" class="form-label">
                            <i class="fas fa-map-marker-alt me-2"></i>Address
                        </label>
                        <form:textarea path="address" class="form-control" id="address" rows="3" 
                                      placeholder="Enter your address" required="true" />
                        <form:errors path="address" cssClass="text-danger small" />
                    </div>
                    
                    <div class="mb-3">
                        <label for="password" class="form-label">
                            <i class="fas fa-lock me-2"></i>Password
                        </label>
                        <form:input path="password" type="password" class="form-control" id="password" 
                                    placeholder="Enter password" required="true" />
                        <form:errors path="password" cssClass="text-danger small" />
                    </div>
                    
                    <button type="submit" class="btn btn-primary btn-register">
                        <i class="fas fa-user-plus me-2"></i>Register
                    </button>
                </form:form>
                
                <div class="login-link">
                    <p class="mb-0">Already have an account? 
                        <a href="/api/auth/login" class="text-decoration-none">Login here</a>
                    </p>
                </div>
            </div>
        </div>
    </div>
    
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
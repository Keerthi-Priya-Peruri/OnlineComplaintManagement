<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login - Department Management System</title>
    
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Font Awesome -->
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    
    <style>
        body {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            display: flex;
            align-items: center;
        }
        .login-container {
            background: white;
            border-radius: 20px;
            box-shadow: 0 25px 50px rgba(0,0,0,0.15);
            overflow: hidden;
        }
        .login-header {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 3rem 2rem;
            text-align: center;
        }
        .login-icon {
            font-size: 4rem;
            margin-bottom: 1rem;
            opacity: 0.9;
        }
        .login-body {
            padding: 3rem 2rem;
        }
        .form-floating {
            margin-bottom: 1.5rem;
        }
        .form-control:focus {
            border-color: #667eea;
            box-shadow: 0 0 0 0.2rem rgba(102, 126, 234, 0.25);
        }
        .btn-login {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            border: none;
            border-radius: 25px;
            padding: 0.75rem 2rem;
            font-weight: 600;
            font-size: 1.1rem;
            transition: all 0.3s ease;
        }
        .btn-login:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 25px rgba(102, 126, 234, 0.3);
        }
        .alert {
            border-radius: 15px;
            border: none;
        }
        .password-toggle {
            position: absolute;
            right: 15px;
            top: 50%;
            transform: translateY(-50%);
            cursor: pointer;
            color: #6c757d;
        }
        .password-toggle:hover {
            color: #495057;
        }
        .form-check-input:checked {
            background-color: #667eea;
            border-color: #667eea;
        }
        .forgot-password {
            color: #667eea;
            text-decoration: none;
        }
        .forgot-password:hover {
            color: #5a6fd8;
            text-decoration: underline;
        }
        .divider {
            text-align: center;
            margin: 2rem 0;
            position: relative;
        }
        .divider::before {
            content: '';
            position: absolute;
            top: 50%;
            left: 0;
            right: 0;
            height: 1px;
            background: #dee2e6;
        }
        .divider span {
            background: white;
            padding: 0 1rem;
            color: #6c757d;
            font-size: 0.9rem;
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="row justify-content-center">
            <div class="col-lg-5 col-xl-4">
                <div class="login-container">
                    <div class="login-header">
                        <div class="login-icon">
                            <i class="fas fa-building"></i>
                        </div>
                        <h1 class="h3 mb-2">Welcome Back</h1>
                        <p class="mb-0 opacity-75">Sign in to your account</p>
                    </div>
                    
                    <div class="login-body">
                        <!-- Error/Success Messages -->
                        <c:if test="${not empty error}">
                            <div class="alert alert-danger alert-dismissible fade show" role="alert">
                                <i class="fas fa-exclamation-circle me-2"></i>
                                ${error}
                                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                            </div>
                        </c:if>
                        
                        <c:if test="${not empty success}">
                            <div class="alert alert-success alert-dismissible fade show" role="alert">
                                <i class="fas fa-check-circle me-2"></i>
                                ${success}
                                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                            </div>
                        </c:if>
                        
                        <c:if test="${not empty info}">
                            <div class="alert alert-info alert-dismissible fade show" role="alert">
                                <i class="fas fa-info-circle me-2"></i>
                                ${info}
                                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                            </div>
                        </c:if>
                        
                        <!-- Login Form -->
                        <form id="loginForm" method="post" action="/login">
                            <div class="form-floating">
                                <input type="text" class="form-control" id="username" name="username" 
                                       placeholder="Username" required autocomplete="username">
                                <label for="username">
                                    <i class="fas fa-user me-2"></i>Username
                                </label>
                            </div>
                            
                            <div class="form-floating position-relative">
                                <input type="password" class="form-control" id="password" name="password" 
                                       placeholder="Password" required autocomplete="current-password">
                                <label for="password">
                                    <i class="fas fa-lock me-2"></i>Password
                                </label>
                                <i class="fas fa-eye password-toggle" onclick="togglePassword()"></i>
                            </div>
                            
                            <div class="d-flex justify-content-between align-items-center mb-3">
                                <div class="form-check">
                                    <input class="form-check-input" type="checkbox" id="rememberMe" name="rememberMe">
                                    <label class="form-check-label" for="rememberMe">
                                        Remember me
                                    </label>
                                </div>
                                <a href="/forgot-password" class="forgot-password">
                                    Forgot password?
                                </a>
                            </div>
                            
                            <div class="d-grid mb-3">
                                <button type="submit" class="btn btn-login text-white" id="loginBtn">
                                    <span class="btn-text">
                                        <i class="fas fa-sign-in-alt me-2"></i>Sign In
                                    </span>
                                    <span class="btn-loading d-none">
                                        <span class="spinner-border spinner-border-sm me-2"></span>
                                        Signing in...
                                    </span>
                                </button>
                            </div>
                            
                            <div class="divider">
                                <span>or continue with</span>
                            </div>
                            
                            <div class="row g-2">
                                <div class="col-6">
                                    <button type="button" class="btn btn-outline-secondary w-100" onclick="demoLogin('admin')">
                                        <i class="fab fa-google me-2"></i>Admin Demo
                                    </button>
                                </div>
                                <div class="col-6">
                                    <button type="button" class="btn btn-outline-secondary w-100" onclick="demoLogin('user')">
                                        <i class="fab fa-microsoft me-2"></i>User Demo
                                    </button>
                                </div>
                            </div>
                        </form>
                        
                        <!-- Additional Information -->
                        <div class="text-center mt-4">
                            <p class="text-muted mb-2">
                                <i class="fas fa-shield-alt me-2"></i>
                                Secure login with JWT authentication
                            </p>
                            <p class="text-muted small">
                                <i class="fas fa-info-circle me-2"></i>
                                Need help? Contact 
                                <a href="mailto:support@company.com" class="text-decoration-none">support@company.com</a>
                            </p>
                        </div>
                    </div>
                </div>
                
                <!-- System Information -->
                <div class="card mt-4 border-0 shadow-sm">
                    <div class="card-body text-center">
                        <h6 class="card-title text-muted mb-2">
                            <i class="fas fa-cog me-2"></i>System Status
                        </h6>
                        <div class="d-flex justify-content-center gap-3">
                            <span class="badge bg-success">
                                <i class="fas fa-circle me-1"></i>Online
                            </span>
                            <span class="badge bg-info">
                                <i class="fas fa-users me-1"></i>${onlineUsers} Active
                            </span>
                            <span class="badge bg-primary">
                                <i class="fas fa-clock me-1"></i>24/7 Available
                            </span>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
    
    <!-- Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    
    <script>
        $(document).ready(function() {
            // Handle form submission
            $('#loginForm').submit(function(e) {
                e.preventDefault();
                performLogin();
            });
            
            // Auto-focus username field
            $('#username').focus();
            
            // Handle Enter key
            $(document).keypress(function(e) {
                if (e.which == 13) { // Enter key
                    performLogin();
                }
            });
        });
        
        function performLogin() {
            const username = $('#username').val().trim();
            const password = $('#password').val();
            const rememberMe = $('#rememberMe').is(':checked');
            
            // Basic validation
            if (!username) {
                showMessage('Please enter your username', 'error');
                $('#username').focus();
                return;
            }
            
            if (!password) {
                showMessage('Please enter your password', 'error');
                $('#password').focus();
                return;
            }
            
            // Show loading state
            setLoadingState(true);
            
            // Perform login
            fetch('/api/auth/login', {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/json'
                },
                body: JSON.stringify({
                    username: username,
                    password: password,
                    rememberMe: rememberMe
                })
            })
            .then(response => {
                if (response.ok) {
                    return response.json();
                } else {
                    throw new Error('Login failed');
                }
            })
            .then(data => {
                // Store token
                if (data.token) {
                    localStorage.setItem('authToken', data.token);
                    if (rememberMe) {
                        localStorage.setItem('rememberMe', 'true');
                    }
                }
                
                // Store user info
                if (data.user) {
                    localStorage.setItem('userRole', data.user.role);
                    localStorage.setItem('userId', data.user.id);
                    localStorage.setItem('userName', data.user.fullName);
                }
                
                showMessage('Login successful! Redirecting...', 'success');
                
                // Redirect based on role
                setTimeout(() => {
                    if (data.user && data.user.role === 'ADMIN') {
                        window.location.href = '/admin/dashboard';
                    } else {
                        window.location.href = '/';
                    }
                }, 1500);
            })
            .catch(error => {
                console.error('Login error:', error);
                showMessage('Invalid username or password. Please try again.', 'error');
                setLoadingState(false);
            });
        }
        
        function setLoadingState(loading) {
            if (loading) {
                $('.btn-text').addClass('d-none');
                $('.btn-loading').removeClass('d-none');
                $('#loginBtn').prop('disabled', true);
            } else {
                $('.btn-text').removeClass('d-none');
                $('.btn-loading').addClass('d-none');
                $('#loginBtn').prop('disabled', false);
            }
        }
        
        function togglePassword() {
            const passwordField = $('#password');
            const toggleIcon = $('.password-toggle');
            
            if (passwordField.attr('type') === 'password') {
                passwordField.attr('type', 'text');
                toggleIcon.removeClass('fa-eye').addClass('fa-eye-slash');
            } else {
                passwordField.attr('type', 'password');
                toggleIcon.removeClass('fa-eye-slash').addClass('fa-eye');
            }
        }
        
        function demoLogin(type) {
            let username, password;
            
            if (type === 'admin') {
                username = 'admin';
                password = 'admin123';
            } else {
                username = 'user';
                password = 'user123';
            }
            
            $('#username').val(username);
            $('#password').val(password);
            $('#rememberMe').prop('checked', true);
            
            performLogin();
        }
        
        function showMessage(message, type) {
            // Remove existing alerts
            $('.alert').remove();
            
            // Create new alert
            const alertClass = type === 'error' ? 'alert-danger' : 
                             type === 'success' ? 'alert-success' : 'alert-info';
            const iconClass = type === 'error' ? 'fa-exclamation-circle' : 
                            type === 'success' ? 'fa-check-circle' : 'fa-info-circle';
            
            const alertHtml = `
                <div class="alert ${alertClass} alert-dismissible fade show" role="alert">
                    <i class="fas ${iconClass} me-2"></i>
                    ${message}
                    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                </div>
            `;
            
            $('.login-body').prepend(alertHtml);
            
            // Auto-dismiss after 5 seconds
            setTimeout(() => {
                $('.alert').fadeOut();
            }, 5000);
        }
        
        // Check if user is already logged in
        if (localStorage.getItem('authToken')) {
            const userRole = localStorage.getItem('userRole');
            if (userRole === 'ADMIN') {
                window.location.href = '/admin/dashboard';
            } else {
                window.location.href = '/';
            }
        }
    </script>
</body>
</html>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Welcome - Department Management System</title>
    
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Font Awesome -->
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    
    <style>
        .hero-section {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 4rem 0;
            position: relative;
            overflow: hidden;
        }
        .hero-section::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            bottom: 0;
            background: url('data:image/svg+xml,<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 100 100"><defs><pattern id="grain" width="100" height="100" patternUnits="userSpaceOnUse"><circle cx="50" cy="50" r="1" fill="white" opacity="0.1"/></pattern></defs><rect width="100" height="100" fill="url(%23grain)"/></svg>');
            opacity: 0.3;
        }
        .hero-content {
            position: relative;
            z-index: 1;
        }
        .feature-card {
            border: none;
            border-radius: 15px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.1);
            transition: transform 0.3s ease, box-shadow 0.3s ease;
            height: 100%;
        }
        .feature-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 20px 40px rgba(0,0,0,0.15);
        }
        .feature-icon {
            width: 80px;
            height: 80px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 2rem;
            margin: 0 auto 1.5rem;
        }
        .stats-card {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            border-radius: 15px;
            padding: 2rem;
            text-align: center;
            margin-bottom: 2rem;
        }
        .quick-action {
            background: white;
            border-radius: 15px;
            padding: 2rem;
            text-align: center;
            box-shadow: 0 10px 30px rgba(0,0,0,0.1);
            transition: transform 0.3s ease;
        }
        .quick-action:hover {
            transform: translateY(-5px);
        }
        .navbar-brand {
            font-weight: 700;
            font-size: 1.5rem;
        }
        .btn-custom {
            border-radius: 25px;
            padding: 0.75rem 2rem;
            font-weight: 600;
            transition: all 0.3s ease;
        }
        .btn-custom:hover {
            transform: translateY(-2px);
        }
        .footer {
            background: #2c3e50;
            color: white;
            padding: 3rem 0 1rem;
        }
        .social-links a {
            color: white;
            font-size: 1.5rem;
            margin: 0 0.5rem;
            transition: color 0.3s ease;
        }
        .social-links a:hover {
            color: #667eea;
        }
    </style>
</head>
<body>
    <!-- Navigation -->
    <nav class="navbar navbar-expand-lg navbar-dark bg-dark">
        <div class="container">
            <a class="navbar-brand" href="/">
                <i class="fas fa-building me-2"></i>DMS
            </a>
            
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                <span class="navbar-toggler-icon"></span>
            </button>
            
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav me-auto">
                    <li class="nav-item">
                        <a class="nav-link" href="/departments">
                            <i class="fas fa-building me-1"></i>Departments
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="/staff">
                            <i class="fas fa-users me-1"></i>Staff
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="/departments/categories">
                            <i class="fas fa-layer-group me-1"></i>Categories
                        </a>
                    </li>
                </ul>
                
                <ul class="navbar-nav">
                    <c:choose>
                        <c:when test="${not empty sessionScope.userId}">
                            <li class="nav-item dropdown">
                                <a class="nav-link dropdown-toggle" href="#" id="userDropdown" role="button" 
                                   data-bs-toggle="dropdown">
                                    <i class="fas fa-user me-1"></i>${sessionScope.userName}
                                </a>
                                <ul class="dropdown-menu">
                                    <c:if test="${sessionScope.userRole == 'ADMIN'}">
                                        <li><a class="dropdown-item" href="/admin/dashboard">
                                            <i class="fas fa-tachometer-alt me-2"></i>Admin Dashboard
                                        </a></li>
                                        <li><a class="dropdown-item" href="/admin/reports">
                                            <i class="fas fa-chart-line me-2"></i>Reports
                                        </a></li>
                                        <li><hr class="dropdown-divider"></li>
                                    </c:if>
                                    <li><a class="dropdown-item" href="/profile">
                                        <i class="fas fa-user-edit me-2"></i>Profile
                                    </a></li>
                                    <li><a class="dropdown-item" href="/logout">
                                        <i class="fas fa-sign-out-alt me-2"></i>Logout
                                    </a></li>
                                </ul>
                            </li>
                        </c:when>
                        <c:otherwise>
                            <li class="nav-item">
                                <a class="nav-link" href="/login">
                                    <i class="fas fa-sign-in-alt me-1"></i>Login
                                </a>
                            </li>
                        </c:otherwise>
                    </c:choose>
                </ul>
            </div>
        </div>
    </nav>

    <!-- Hero Section -->
    <section class="hero-section">
        <div class="container">
            <div class="row align-items-center hero-content">
                <div class="col-lg-6">
                    <h1 class="display-4 fw-bold mb-4">
                        Welcome to Department Management System
                    </h1>
                    <p class="lead mb-4">
                        Streamline your organization's department and staff management with our comprehensive, 
                        user-friendly platform designed for efficiency and productivity.
                    </p>
                    <div class="d-flex gap-3">
                        <c:choose>
                            <c:when test="${not empty sessionScope.userId}">
                                <a href="/departments" class="btn btn-light btn-custom">
                                    <i class="fas fa-building me-2"></i>View Departments
                                </a>
                                <a href="/staff" class="btn btn-outline-light btn-custom">
                                    <i class="fas fa-users me-2"></i>Manage Staff
                                </a>
                            </c:when>
                            <c:otherwise>
                                <a href="/login" class="btn btn-light btn-custom">
                                    <i class="fas fa-sign-in-alt me-2"></i>Get Started
                                </a>
                                <a href="#features" class="btn btn-outline-light btn-custom">
                                    <i class="fas fa-info-circle me-2"></i>Learn More
                                </a>
                            </c:otherwise>
                        </c:choose>
                    </div>
                </div>
                <div class="col-lg-6 text-center">
                    <i class="fas fa-building fa-8x opacity-75"></i>
                </div>
            </div>
        </div>
    </section>

    <!-- Statistics Section -->
    <section class="py-5 bg-light">
        <div class="container">
            <div class="row">
                <div class="col-md-3">
                    <div class="stats-card">
                        <div class="h2 mb-2">${totalDepartments}</div>
                        <div class="text-white-50">Total Departments</div>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="stats-card">
                        <div class="h2 mb-2">${totalStaff}</div>
                        <div class="text-white-50">Total Staff</div>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="stats-card">
                        <div class="h2 mb-2">${activeDepartments}</div>
                        <div class="text-white-50">Active Departments</div>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="stats-card">
                        <div class="h2 mb-2">${categories}</div>
                        <div class="text-white-50">Categories</div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Features Section -->
    <section id="features" class="py-5">
        <div class="container">
            <div class="text-center mb-5">
                <h2 class="h1 mb-3">Why Choose Our System?</h2>
                <p class="lead text-muted">
                    Discover the features that make our Department Management System the perfect choice for your organization
                </p>
            </div>
            
            <div class="row g-4">
                <div class="col-lg-4">
                    <div class="card feature-card h-100">
                        <div class="card-body text-center">
                            <div class="feature-icon bg-primary text-white">
                                <i class="fas fa-users"></i>
                            </div>
                            <h5 class="card-title">Staff Management</h5>
                            <p class="card-text">
                                Efficiently manage your workforce with comprehensive staff profiles, 
                                department assignments, and role-based access control.
                            </p>
                        </div>
                    </div>
                </div>
                
                <div class="col-lg-4">
                    <div class="card feature-card h-100">
                        <div class="card-body text-center">
                            <div class="feature-icon bg-success text-white">
                                <i class="fas fa-building"></i>
                            </div>
                            <h5 class="card-title">Department Organization</h5>
                            <p class="card-text">
                                Organize your company structure with hierarchical departments, 
                                categories, and clear reporting relationships.
                            </p>
                        </div>
                    </div>
                </div>
                
                <div class="col-lg-4">
                    <div class="card feature-card h-100">
                        <div class="card-body text-center">
                            <div class="feature-icon bg-info text-white">
                                <i class="fas fa-chart-line"></i>
                            </div>
                            <h5 class="card-title">Analytics & Reports</h5>
                            <p class="card-text">
                                Get insights into your organization with detailed analytics, 
                                performance metrics, and customizable reports.
                            </p>
                        </div>
                    </div>
                </div>
                
                <div class="col-lg-4">
                    <div class="card feature-card h-100">
                        <div class="card-body text-center">
                            <div class="feature-icon bg-warning text-white">
                                <i class="fas fa-shield-alt"></i>
                            </div>
                            <h5 class="card-title">Security & Access Control</h5>
                            <p class="card-text">
                                Robust security with JWT authentication, role-based permissions, 
                                and secure data transmission.
                            </p>
                        </div>
                    </div>
                </div>
                
                <div class="col-lg-4">
                    <div class="card feature-card h-100">
                        <div class="card-body text-center">
                            <div class="feature-icon bg-danger text-white">
                                <i class="fas fa-mobile-alt"></i>
                            </div>
                            <h5 class="card-title">Responsive Design</h5>
                            <p class="card-text">
                                Access your system from any device with our responsive, 
                                mobile-friendly web interface.
                            </p>
                        </div>
                    </div>
                </div>
                
                <div class="col-lg-4">
                    <div class="card feature-card h-100">
                        <div class="card-body text-center">
                            <div class="feature-icon bg-secondary text-white">
                                <i class="fas fa-cogs"></i>
                            </div>
                            <h5 class="card-title">Easy Integration</h5>
                            <p class="card-text">
                                RESTful API design makes it easy to integrate with other 
                                systems and third-party applications.
                            </p>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Quick Actions Section -->
    <section class="py-5 bg-light">
        <div class="container">
            <div class="text-center mb-5">
                <h2 class="h1 mb-3">Quick Actions</h2>
                <p class="lead text-muted">
                    Get started quickly with these common tasks
                </p>
            </div>
            
            <div class="row g-4">
                <div class="col-md-6 col-lg-3">
                    <div class="quick-action">
                        <i class="fas fa-building fa-3x text-primary mb-3"></i>
                        <h5>View Departments</h5>
                        <p class="text-muted">Browse all departments and their details</p>
                        <a href="/departments" class="btn btn-primary btn-custom">
                            <i class="fas fa-arrow-right me-2"></i>Go to Departments
                        </a>
                    </div>
                </div>
                
                <div class="col-md-6 col-lg-3">
                    <div class="quick-action">
                        <i class="fas fa-users fa-3x text-success mb-3"></i>
                        <h5>Manage Staff</h5>
                        <p class="text-muted">View and manage staff members</p>
                        <a href="/staff" class="btn btn-success btn-custom">
                            <i class="fas fa-arrow-right me-2"></i>Go to Staff
                        </a>
                    </div>
                </div>
                
                <div class="col-md-6 col-lg-3">
                    <div class="quick-action">
                        <i class="fas fa-layer-group fa-3x text-info mb-3"></i>
                        <h5>Categories</h5>
                        <p class="text-muted">Explore department categories</p>
                        <a href="/departments/categories" class="btn btn-info btn-custom">
                            <i class="fas fa-arrow-right me-2"></i>View Categories
                        </a>
                    </div>
                </div>
                
                <div class="col-md-6 col-lg-3">
                    <div class="quick-action">
                        <i class="fas fa-chart-line fa-3x text-warning mb-3"></i>
                        <h5>Reports</h5>
                        <p class="text-muted">Access analytics and reports</p>
                        <c:choose>
                            <c:when test="${sessionScope.userRole == 'ADMIN'}">
                                <a href="/admin/reports" class="btn btn-warning btn-custom">
                                    <i class="fas fa-arrow-right me-2"></i>View Reports
                                </a>
                            </c:when>
                            <c:otherwise>
                                <a href="/login" class="btn btn-warning btn-custom">
                                    <i class="fas fa-lock me-2"></i>Login Required
                                </a>
                            </c:otherwise>
                        </c:choose>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Footer -->
    <footer class="footer">
        <div class="container">
            <div class="row">
                <div class="col-lg-4 mb-4">
                    <h5><i class="fas fa-building me-2"></i>Department Management System</h5>
                    <p class="text-muted">
                        Streamline your organization's department and staff management with our comprehensive, 
                        user-friendly platform.
                    </p>
                    <div class="social-links">
                        <a href="#"><i class="fab fa-facebook"></i></a>
                        <a href="#"><i class="fab fa-twitter"></i></a>
                        <a href="#"><i class="fab fa-linkedin"></i></a>
                        <a href="#"><i class="fab fa-github"></i></a>
                    </div>
                </div>
                
                <div class="col-lg-2 col-md-6 mb-4">
                    <h6>Quick Links</h6>
                    <ul class="list-unstyled">
                        <li><a href="/departments" class="text-muted text-decoration-none">Departments</a></li>
                        <li><a href="/staff" class="text-muted text-decoration-none">Staff</a></li>
                        <li><a href="/departments/categories" class="text-muted text-decoration-none">Categories</a></li>
                        <li><a href="/about" class="text-muted text-decoration-none">About</a></li>
                    </ul>
                </div>
                
                <div class="col-lg-2 col-md-6 mb-4">
                    <h6>Support</h6>
                    <ul class="list-unstyled">
                        <li><a href="/help" class="text-muted text-decoration-none">Help Center</a></li>
                        <li><a href="/contact" class="text-muted text-decoration-none">Contact Us</a></li>
                        <li><a href="/faq" class="text-muted text-decoration-none">FAQ</a></li>
                        <li><a href="/support" class="text-muted text-decoration-none">Support</a></li>
                    </ul>
                </div>
                
                <div class="col-lg-4 mb-4">
                    <h6>Contact Information</h6>
                    <ul class="list-unstyled text-muted">
                        <li><i class="fas fa-map-marker-alt me-2"></i>123 Business St, City, Country</li>
                        <li><i class="fas fa-phone me-2"></i>+1 (555) 123-4567</li>
                        <li><i class="fas fa-envelope me-2"></i>info@company.com</li>
                        <li><i class="fas fa-clock me-2"></i>Mon-Fri: 9:00 AM - 6:00 PM</li>
                    </ul>
                </div>
            </div>
            
            <hr class="my-4">
            
            <div class="row align-items-center">
                <div class="col-md-6">
                    <p class="mb-0 text-muted">
                        &copy; 2024 Department Management System. All rights reserved.
                    </p>
                </div>
                <div class="col-md-6 text-md-end">
                    <ul class="list-inline mb-0">
                        <li class="list-inline-item">
                            <a href="/privacy" class="text-muted text-decoration-none">Privacy Policy</a>
                        </li>
                        <li class="list-inline-item">
                            <a href="/terms" class="text-muted text-decoration-none">Terms of Service</a>
                        </li>
                    </ul>
                </div>
            </div>
        </div>
    </footer>

    <!-- Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    
    <script>
        $(document).ready(function() {
            // Smooth scrolling for anchor links
            $('a[href^="#"]').on('click', function(e) {
                e.preventDefault();
                const target = $(this.getAttribute('href'));
                if (target.length) {
                    $('html, body').stop().animate({
                        scrollTop: target.offset().top - 70
                    }, 1000);
                }
            });
            
            // Add active class to current nav item
            const currentPath = window.location.pathname;
            $('.navbar-nav .nav-link').each(function() {
                if ($(this).attr('href') === currentPath) {
                    $(this).addClass('active');
                }
            });
        });
        
        // Animate stats on scroll
        function animateStats() {
            $('.stats-card .h2').each(function() {
                const $this = $(this);
                const countTo = parseInt($this.text());
                
                $({ countNum: 0 }).animate({
                    countNum: countTo
                }, {
                    duration: 2000,
                    easing: 'swing',
                    step: function() {
                        $this.text(Math.floor(this.countNum));
                    },
                    complete: function() {
                        $this.text(this.countNum);
                    }
                });
            });
        }
        
        // Trigger animation when stats section is visible
        const observer = new IntersectionObserver((entries) => {
            entries.forEach(entry => {
                if (entry.isIntersecting) {
                    animateStats();
                    observer.unobserve(entry.target);
                }
            });
        });
        
        observer.observe(document.querySelector('.stats-card'));
    </script>
</body>
</html>